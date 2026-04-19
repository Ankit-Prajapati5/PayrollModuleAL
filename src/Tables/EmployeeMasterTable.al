table 60000 "EmployeeMasterTable"
{
    Caption = 'Employee Master Table /Ankit';
    DataClassification = ToBeClassified;

    fields
    {
        field(60001; "Employee No."; Code[10])
        {
            Caption = 'Employee No.';
        }
        field(60002; "First Name"; Text[50])
        {
            Caption = 'First Name';
        }
        field(60003; "Last Name"; Text[50])
        {
            Caption = 'Last Name';
        }
        field(60004; Department; Text[50])
        {
            Caption = 'Department';
        }
        field(60005; Designation; Text[50])
        {
            Caption = 'Designation';
        }

        // Salary Fields
        field(60006; "Basic Salary"; Decimal)
        {
            trigger OnValidate()
            begin
                CalculateSalary();
            end;
        }
        field(60007; HRA; Decimal)
        {
            trigger OnValidate()
            begin
                CalculateSalary();
            end;
        }
        field(60008; "Other Allowance"; Decimal)
        {
            trigger OnValidate()
            begin
                CalculateSalary();
            end;
        }
        field(60009; "Travelling Allowance"; Decimal)
        {
            trigger OnValidate()
            begin
                CalculateSalary();
            end;
        }
        field(60010; Incentive; Decimal)
        {
            trigger OnValidate()
            begin
                CalculateSalary();
            end;
        }
        field(60011; "PF Amount"; Decimal)
        {
            trigger OnValidate()
            begin
                CalculateSalary();
            end;
        }

        field(60023; "Gross Salary"; Decimal)
        {
            Editable = false;
        }
        field(60024; Deductions; Decimal)
        {
            Editable = false;
        }
        field(60012; "Net Salary"; Decimal)
        {
            Editable = false;
        }

        // Bank & Address
        field(60013; "Bank Account No."; Code[20]) { }
        field(60014; "IFSC Code"; Code[20]) { }
        field(60015; Address; Text[100]) { }
        field(60016; "Address 2"; Text[50]) { }
        field(60017; City; Text[30]) { }
        field(60018; State; Text[20]) { }
        field(60019; "Post Code"; Integer) { }
        field(60020; "Country/Region Code"; Code[20]) { }

        // Identity
        field(60021; "PAN No."; Code[10]) { }
        field(60022; "Aadhar No."; Code[12]) { }
    }

    keys
    {
        key(PK; "Employee No.")
        {
            Clustered = true;
        }
    }

    // Calculation Logic
    local procedure CalculateSalary()
    begin
        CalcGrossSalary();
        CalcDeductions();
        CalcNetSalary();
    end;

    // Gross Salary
    local procedure CalcGrossSalary()
    begin
        Rec."Gross Salary" :=
            Rec."Basic Salary" +
            Rec.HRA +
            Rec."Other Allowance" +
            Rec."Travelling Allowance" +
            Rec.Incentive;
    end;

    // Deductions
    local procedure CalcDeductions()
    begin
        Rec.Deductions := Rec."PF Amount";
    end;

    // Net Salary
    local procedure CalcNetSalary()
    begin
        Rec."Net Salary" := Rec."Gross Salary" - Rec.Deductions;
    end;
}