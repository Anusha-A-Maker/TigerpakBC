table 70110 "Item Category Group List"
{
    Caption = 'Item Category Group List';
    DataClassification = ToBeClassified;
    LookupPageId = "Item Category Group List";

    fields
    {
        field(1; "Name"; Text[100])
        {
            Caption = 'Name';
        }
        field(2; "Description"; Text[250])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(PK; "Name")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Name", "Description")
        {
        }
    }
}
