namespace ALProject.ALProject;

using Microsoft.Sales.History;

tableextension 70115 "Sales Invoice Line Ext" extends "Sales Invoice Line"
{
    fields
    {
        field(70100; "TP Unit Cost_New"; Decimal)
        {
            Caption = 'TP Unit Cost_New';
            DataClassification = ToBeClassified;
        }
        field(70101; "External Document No."; Code[50])  // #290 Posted Sales Invoice Lines - External Document No. field update from Sales Invoice Header
        {
            Caption = 'External Document No.';
            DataClassification = ToBeClassified;


        }
        field(70102; "Item Category Group"; Text[100])
        {
            Caption = 'Item Category Group';
            DataClassification = ToBeClassified;
            TableRelation = "Item Category Group List".Name;
        }
        field(70103; "Blocked_Item"; Boolean)
        {
            Caption = 'Blocked Item';
            DataClassification = ToBeClassified;
        }
        field(70104; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            DataClassification = ToBeClassified;
        }


    }
    keys
    {
        key(Key12; "Item Category Group")
        {
        }
    }
}
