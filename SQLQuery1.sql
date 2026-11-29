-- CREATING DATABASE
create database invoice_data
select * from invoice_payment_transactions_practice
-- Duplicate Invoice IDs
select Invoice_ID,count(*) as Duplicate_Invoice_ID from invoice_payment_transactions_practice
group by Invoice_ID
having count(*)>1
-- Missing Vendor Names
select * from invoice_payment_transactions_practice
where Vendor_Name is null
-- Invalid Invoice Dates
select * from invoice_payment_transactions_practice
where TRY_CONVERT(DATE,Invoice_Date,23) is null
-- Incorrect Payment Amount
select * from invoice_payment_transactions_practice
where Payment_Amount<0
-- Inconsistent Payment Status
select * from invoice_payment_transactions_practice
where (Payment_Status = 'Paid' and Payment_Amount<>Invoice_Amount)
or (Payment_Status = 'Pending' and Payment_Amount<>0)
or (Payment_Status = 'Partially Paid' and Payment_Amount>=Invoice_Amount)
or (Payment_Status = 'Overdue' and Due_Date>Payment_Date)
-- Negative Invoice Amounts
select * from invoice_payment_transactions_practice
where Payment_Amount<0
-- Missing Expense Categories
select * from invoice_payment_transactions_practice
where Expense_Category is null
-- Data Cleaning
--Invoice Date
update invoice_payment_transactions_practice
set Invoice_Date=NULL
where TRY_CONVERT(DATE,Invoice_Date,23) is null
-- Payment Status
update invoice_payment_transactions_practice
set Payment_Status = 
case when Payment_Amount=Invoice_Amount then 'Paid'
     when Payment_Amount=0 then 'Pending'
     when Payment_Amount<Invoice_Amount and Due_Date>Payment_Date then 'Partially Paid'
     when Due_Date<Payment_Date then 'Overdue'
     else 'Invalid Status'
     end


