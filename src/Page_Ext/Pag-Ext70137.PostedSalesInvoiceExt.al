namespace ALProject.ALProject;

using Microsoft.Sales.History;

pageextension 70137 "Posted Sales Invoice Ext" extends "Posted Sales Invoice"
{

    layout
    {
        addafter("Packed By")
        {
            field("WHSE Shipment Created By"; Rec."WHSE Shipment Created By")
            {
                ApplicationArea = All;
                Caption = 'WHSE Shipment Created By';
                ToolTip = 'Specifies the user that created the warehouse shipment for the posted sales invoice.';
            }
        }
        addafter("Work Description")
        {
            field("Claude Description"; ClaudeDescription)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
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
    }

    // actions
    // {
    //     addafter("Update Document")
    //     {
    //         action("Increase No. of Printed")
    //         {
    //             ApplicationArea = All;
    //             Caption = 'Increase No. of Printed';
    //             Image = Print;
    //             ToolTip = 'Increase the number of printed copies for the posted sales invoice.';

    //             trigger OnAction()

    //             var
    //                 eventSub: Codeunit EventSubscribers1;

    //             begin
    //                 eventSub.UpdateAllPrintedINV(Rec."No.");
    //             end;
    //         }

    //     }
    // }

    var
        ClaudeDescription: Text;


}


