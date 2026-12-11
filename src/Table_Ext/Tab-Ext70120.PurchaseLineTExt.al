namespace ALProject.ALProject;

using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item;

tableextension 70120 "Purchase Line TExt" extends "Purchase Line"
{
    fields
    {
        field(70100; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            DataClassification = ToBeClassified;
        }

        field(70111; "Item Category Group"; Text[100])
        {
            Caption = 'Item Category Group';
            DataClassification = ToBeClassified;
            TableRelation = "Item Category Group List".Name;

        }
    }


    trigger OnInsert()
    var
        Item: Record Item;
    begin
        if Rec."No." <> '' then begin

            if Rec.Type = Rec.Type::Item then
                Rec."Item Category Group" := Item."Item Category Group";
        end;
    end;
}
