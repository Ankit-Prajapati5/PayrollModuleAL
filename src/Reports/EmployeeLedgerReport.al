report 60025 "EmployeeLedgerReport"
{
    Caption = 'Employee Ledger Report /Ankit';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    DefaultLayout = RDLC;
    RDLCLayout = 'EmployeeLedgerReport.rdlc';

    dataset
    {
        dataitem(EmployeeLedger; "EmployeeLedgerEntryTable")
        {
            RequestFilterFields = "Employee No.", "Posting Date";

            column(EntryNo; "Entry No.") { }
            column(DocumentNo; "Document No.") { }
            column(EmployeeNo; "Employee No.") { }

            column(FirstName; "First Name") { }
            column(LastName; "Last Name") { }

            column(SalaryMonth; "Salary Month") { }
            column(PostingDate; "Posting Date") { }

            column(GrossSalary; "Gross Salary") { }
            column(Deductions; Deductions) { }
            column(NetSalary; "Net Salary") { }

            column(Posted; Posted) { }
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    Caption = 'Filters';

                    field(EmployeeNoFilter; EmployeeLedger."Employee No.")
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }
}