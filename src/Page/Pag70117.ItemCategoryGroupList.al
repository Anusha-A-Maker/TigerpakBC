namespace TigerpakBC.TigerpakBC;

page 70117 "Item Category Group List"
{
    ApplicationArea = All;
    Caption = 'Item Category Group List';
    PageType = List;
    SourceTable = "Item Category Group List";
    SourceTableView = sorting("Name") order(ascending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Name"; rec."Name")
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                }
                field("Description"; rec."Description")
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
            }
        }
    }
}
