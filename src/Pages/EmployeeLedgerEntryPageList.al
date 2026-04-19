page 60011 "EmployeeLedgerEntryPageList"
{
    Caption = 'Employee Ledger Entry Page List /Ankit';
    PageType = List;
    SourceTable = "EmployeeLedgerEntryTable";
    ApplicationArea = All;
    UsageCategory = Lists;

    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { }
                field("Document No."; Rec."Document No.") { }
                field("Employee No."; Rec."Employee No.") { }
                field("First Name"; Rec."First Name") { }
                field("Last Name"; Rec."Last Name") { }
                field("Salary Month"; Rec."Salary Month") { }
                field("Posting Date"; Rec."Posting Date") { }

                field("Gross Salary"; Rec."Gross Salary") { }
                field(Deductions; Rec.Deductions) { }

                field("Net Salary"; Rec."Net Salary")
                {
                    Style = Strong;
                }

                field(Posted; Rec.Posted) { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DeleteSelected)
            {
                Caption = 'Delete Selected';
                Image = Delete;
                ApplicationArea = All;

                trigger OnAction()
                var
                    SelRec: Record "EmployeeLedgerEntryTable";
                begin
                    CurrPage.SetSelectionFilter(SelRec);

                    if SelRec.IsEmpty() then
                        Error('Please select at least one record.');

                    if Confirm('Are you sure you want to delete selected entries?', false) then begin
                        SelRec.DeleteAll();
                        Message('Selected records deleted successfully.');
                    end;
                end;
            }
        }
    }
}