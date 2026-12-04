USE [FinanceP3]
GO

/****** Object:  View [dbo].[VPayments]    Script Date: 04-12-2026 19:57:07 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE  VIEW [dbo].[VPayments] as with Prank as (
SELECT *,CASE UPPER (LTRIM(TRIM(PAYMENTMODE)))
WHEN 'CASH'   THEN 'Cash'
              WHEN 'CHEQUE' THEN 'Cheque'
              WHEN 'NEFT'   THEN 'NEFT'
              WHEN 'RTGS'   THEN 'RTGS'
              WHEN 'UPI'    THEN 'UPI'
END as PayMode,
Row_number () over (Partition by PaymentID order by PaymentID) AS PayRank from  ap_payments)
SELECT PaymentID,InvoiceID,PaymentDate,PaidAmount,PayMode
FROM Prank WHERE PayRank=1
GO

