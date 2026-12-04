USE [FinanceP3]
GO

/****** Object:  View [dbo].[Vinvoices]    Script Date: 04-12-2026 19:56:32 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE  view [dbo].[Vinvoices] as 
WITH RCTE AS(SELECT 
 InvoiceID,InvoiceNo,VendorID,DeptID,InvoiceDate,DueDate,BaseAmount,GSTAmount,
 LTRIM(RTRIM(ExpenseCategory)) AS CCat,TotalAmount
,ROW_NUMBER() OVER (PARTITION BY InvoiceID order by invoiceid ) as Rrank
from ap_invoices
) select InvoiceID,InvoiceNo,VendorID,DeptID,InvoiceDate,DueDate,BaseAmount,GSTAmount,
case CCat WHEN 'Advertisements' then 'Advertising'
WHEN 'raw material'THEN 'Raw Material'
ELSE CCat END AS ExpCategory,
TotalAmount from RCTE where Rrank=1
GO

