namespace TigerpakBC.TigerpakBC;

using Microsoft.Inventory.Journal;

pageextension 70170 "Item Journal Ext" extends "Item Journal"
{
    layout
    {
        addbefore("Item Description")   // Show total Amount of the batch in the footer beside Item Description
        {
            group("Total Amount Grp")
            {
                Caption = 'Total Amount';
                field(TotalAmount; TotalAmount)
                {
                    ApplicationArea = All;
                    Caption = 'Total Amount';
                    Editable = false;
                    AutoFormatType = 1;
                    ToolTip = 'Specifies the total of the Amount field for all lines in the current journal batch.';
                }
            }
        }
    }

    var
        TotalAmount: Decimal;

    trigger OnAfterGetCurrRecord()
    begin
        CalcTotalAmount();
    end;

    local procedure CalcTotalAmount()
    var
        ItemJnlLine: Record "Item Journal Line";
    begin
        ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
        ItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        if (Rec."Journal Template Name" = '') and (Rec."Journal Batch Name" = '') then begin
            ItemJnlLine.SetFilter("Journal Template Name", Rec.GetFilter("Journal Template Name"));
            ItemJnlLine.SetFilter("Journal Batch Name", Rec.GetFilter("Journal Batch Name"));
        end;
        ItemJnlLine.CalcSums(Amount);
        TotalAmount := ItemJnlLine.Amount;
    end;
}
