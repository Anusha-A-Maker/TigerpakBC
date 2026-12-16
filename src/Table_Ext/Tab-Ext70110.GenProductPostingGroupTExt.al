namespace ALProject.ALProject;

using Microsoft.Finance.GeneralLedger.Setup;

tableextension 70110 "Gen. Product Posting GroupTExt" extends "Gen. Product Posting Group"
{
    fields
    {
        field(70100; "Item Category Group"; Text[100])
        {
            Caption = 'Item Category Group';
            DataClassification = ToBeClassified;
            TableRelation = "Item Category Group List".Name;

        }
    }




}