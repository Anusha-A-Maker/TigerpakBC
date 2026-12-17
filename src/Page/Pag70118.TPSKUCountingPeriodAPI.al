page 70118 "TP SKU Counting Period API"
{
    // PATCH physInvtCountingPeriodCode to set the Netstock classification
    // (AH, AM, AL, BH, BM, BL, CH, CM, CL) on a Stockkeeping Unit.
    //
    // The code is exposed through a page variable, not bound to the table field,
    // so BC never validates it as user input (which is what raises the confirm and
    // the "Client callbacks are not supported" error). The variable's OnValidate
    // hands the value to codeunit 70102, which validates it in code with the
    // dialog suppressed.
    //
    // Endpoint:
    // /api/tigerpak/inventory/v1.0/companies({companyId})/skuCountingPeriods({skuSystemId})

    PageType = API;  //Phys Invt Counting Period Code in SKU auto select to Yes in API - Tommy
    APIPublisher = 'tigerpak';
    APIGroup = 'inventory';
    APIVersion = 'v1.0';
    EntityName = 'skuCountingPeriod';
    EntitySetName = 'skuCountingPeriods';
    EntityCaption = 'SKU Counting Period';
    EntitySetCaption = 'SKU Counting Periods';
    SourceTable = "Stockkeeping Unit";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    Extensible = false;

    layout
    {
        area(Content)
        {
            repeater(Records)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                    Editable = false;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    Editable = false;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    Editable = false;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    Editable = false;
                }
                field(physInvtCountingPeriodCode; CountingPeriodCode)
                {
                    Caption = 'Phys Invt Counting Period Code';

                    trigger OnValidate()
                    begin
                        SKUCountingPeriodMgt.SetCountingPeriodCode(Rec, CountingPeriodCode);
                    end;
                }
                field(nextCountingStartDate; Rec."Next Counting Start Date")
                {
                    Caption = 'Next Counting Start Date';
                    Editable = false;
                }
                field(nextCountingEndDate; Rec."Next Counting End Date")
                {
                    Caption = 'Next Counting End Date';
                    Editable = false;
                }
                field(lastCountingPeriodUpdate; Rec."Last Counting Period Update")
                {
                    Caption = 'Last Counting Period Update';
                    Editable = false;
                }
                field(lastModifiedDateTime; Rec.SystemModifiedAt)
                {
                    Caption = 'Last Modified Date Time';
                    Editable = false;
                }
            }
        }
    }

    var
        SKUCountingPeriodMgt: Codeunit "TP SKU Counting Period Mgt.";
        CountingPeriodCode: Code[10];

    trigger OnAfterGetRecord()
    begin
        CountingPeriodCode := Rec."Phys Invt Counting Period Code";
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // The codeunit has already saved the SKU and refreshed Rec.
        // Returning false stops the page from writing a second, stale copy.
        exit(false);
    end;
}
