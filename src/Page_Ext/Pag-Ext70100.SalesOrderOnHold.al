pageextension 70100 SalesOrder_OnHold extends "Sales Order"
{
    layout
    {
        addafter("Back Order Called")
        {
            field(OnHold; Rec.OnHold)
            {
                ApplicationArea = all;
            }
        }
        addafter("Sell-to Customer Name")
        {
            field("Alt Address"; Rec."Alt Address")
            {
                ApplicationArea = all;
                Caption = 'Alt Address';
                Style = Favorable;
                Editable = false;
                Visible = false;
            }


        }

        addafter("Delivery/Despatch Instructions")
        {
            field("WHSE Shipment Created By"; Rec."WHSE Shipment Created By")
            {
                ApplicationArea = All;
                Caption = 'WHSE Shipment Created By';
                Editable = false;
            }
        }
        addafter("Work Description")
        {
            field("Claude Description"; ClaudeDescription)
            {
                ApplicationArea = All;
                //Importance = Additional;
                MultiLine = true;
                Editable = True;

                trigger OnValidate()
                var
                    ClaudeDescriptionOutStream: OutStream;
                begin
                    Clear(Rec."Claude Description");
                    Rec."Claude Description".CreateOutStream(ClaudeDescriptionOutStream, TextEncoding::UTF8);
                    ClaudeDescriptionOutStream.WriteText(ClaudeDescription);
                    Rec.Modify();
                end;
            }
        }

        modify("Ship-to Address")  //Commented beacause of Shipping state vs Warehouse Location logic is enough and working fine - Tommy

        {
            trigger OnAfterValidate()
            begin
                if rec."Ship-to Address" <> rec."Sell-to Address" then
                    rec."Alt Address" := 'Alternate Address'
                else
                    rec."Alt Address" := '';
            end;
        }


    }

    trigger OnAfterGetRecord()
    begin
        LoadClaudeDescription();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        LoadClaudeDescription();
    end;

    var
        ClaudeDescription: Text;

    local procedure LoadClaudeDescription()
    var
        ClaudeDescriptionInStream: InStream;
        TypeHelper: Codeunit "Type Helper";
    begin
        Clear(ClaudeDescription);
        Rec.CalcFields("Claude Description");
        Rec."Claude Description".CreateInStream(ClaudeDescriptionInStream, TextEncoding::UTF8);
        ClaudeDescription := TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(ClaudeDescriptionInStream, TypeHelper.LFSeparator(), 'Claude Description');
    end;
}

