table 60002 "EmployeeLedgerEntryTable"
{
    Caption = 'Employee Ledger Entry Table /Ankit';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }

        field(2; "Employee No."; Code[10])
        {
            Caption = 'Employee No.';
            TableRelation = "EmployeeMasterTable"."Employee No.";
        }

        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }

        field(4; "Salary Month"; Integer)
        {
            Caption = 'Salary Month';
            MinValue = 1;
            MaxValue = 12;
        }

        field(5; "Gross Salary"; Decimal)
        {
            Caption = 'Gross Salary';
            Editable = false;
        }

        field(6; Deductions; Decimal)
        {
            Caption = 'Deductions';
            Editable = false;
        }

        field(7; "Net Salary"; Decimal)
        {
            Caption = 'Net Salary';
            Editable = false;
        }

        field(8; Posted; Boolean)
        {
            Caption = 'Posted';
        }

        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(10; "First Name"; Text[50])
        {
            Caption = 'First Name';
            Editable = false;
        }

        field(11; "Last Name"; Text[50])
        {
            Caption = 'Last Name';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Employee; "Employee No.", "Posting Date")
        {
        }
    }
}