page 60012 "EmployeeMasterCardPage"
{
    Caption = 'Employee Master Card Page /Ankit';
    PageType = Card;
    SourceTable = "EmployeeMasterTable";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("Employee No."; Rec."Employee No.") { }
                field("First Name"; Rec."First Name") { }
                field("Last Name"; Rec."Last Name") { }
                field(Department; Rec.Department) { }
                field(Designation; Rec.Designation) { }
            }

            group(Salary)
            {
                Caption = 'Salary Details';

                field("Basic Salary"; Rec."Basic Salary") { }
                field(HRA; Rec.HRA) { }
                field("Other Allowance"; Rec."Other Allowance") { }
                field("Travelling Allowance"; Rec."Travelling Allowance") { }
                field(Incentive; Rec.Incentive) { }
                field("PF Amount"; Rec."PF Amount") { }

                field("Gross Salary"; Rec."Gross Salary")
                {
                    Editable = false;
                }
                field(Deductions; Rec.Deductions)
                {
                    Editable = false;
                }
                field("Net Salary"; Rec."Net Salary")
                {
                    Editable = false;
                    Style = Strong;
                }
            }

            group("Bank & Tax")
            {
                Caption = 'Bank & Tax Details';

                field("Bank Account No."; Rec."Bank Account No.") { }
                field("IFSC Code"; Rec."IFSC Code") { }
                field("PAN No."; Rec."PAN No.") { }
                field("Aadhar No."; Rec."Aadhar No.") { }
            }

            group("Address Details")
            {
                Caption = 'Address Details';

                field(Address; Rec.Address) { }
                field("Address 2"; Rec."Address 2") { }
                field(City; Rec.City) { }
                field(State; Rec.State) { }
                field("Post Code"; Rec."Post Code") { }
                field("Country/Region Code"; Rec."Country/Region Code") { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PostSalary)
            {
                Caption = 'Post Salary';
                Image = Post;
                ApplicationArea = All;

                trigger OnAction()
                var
                    EmpLedger: Record "EmployeeLedgerEntryTable";
                begin
                    // Validation
                    if Rec."Employee No." = '' then
                        Error('Employee No. is required.');

                    // Insert Ledger Entry
                    EmpLedger.Init();
                    EmpLedger."Employee No." := Rec."Employee No.";
                    EmpLedger."First Name" := Rec."First Name";
                    EmpLedger."Last Name" := Rec."Last Name";
                    EmpLedger."Gross Salary" := Rec."Gross Salary";
                    EmpLedger.Deductions := Rec.Deductions;
                    EmpLedger."Net Salary" := Rec."Net Salary";
                    EmpLedger."Salary Month" := Date2DMY(Today, 2);
                    EmpLedger."Posting Date" := Today;
                    EmpLedger."Document No." := Rec."Employee No.";
                    EmpLedger.Posted := true;

                    EmpLedger.Insert(true);

                    Message('Salary posted successfully for Employee %1', Rec."Employee No.");
                end;
            }
        }
    }
}