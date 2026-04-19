page 60013 "EmployeeMasterListPage"
{
    Caption = 'Employee Master List Page /Ankit';
    PageType = List;
    SourceTable = "EmployeeMasterTable";
    CardPageId = "EmployeeMasterCardPage";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                }
                field(Designation; Rec.Designation)
                {
                    ApplicationArea = All;
                }
                field("Basic Salary"; Rec."Basic Salary")
                {
                    ApplicationArea = All;
                }
                field("Net Salary"; Rec."Net Salary")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateNewEmployee)
            {
                Caption = 'New Employee';
                Image = New;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Page.RunModal(Page::"EmployeeMasterCardPage");
                end;
            }

            action(OpenLedger)
            {
                Caption = 'Employee Ledger';
                Image = Ledger;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Page.Run(Page::"EmployeeLedgerEntryPageList");
                end;
            }
        }
    }
}