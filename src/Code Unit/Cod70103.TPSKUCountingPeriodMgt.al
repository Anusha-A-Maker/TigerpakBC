codeunit 70103 "TP SKU Counting Period Mgt."
{
    // Sets "Phys Invt Counting Period Code" on a Stockkeeping Unit without the
    // standard "If you change the Phys Invt Counting Period Code, the Next Counting
    // Start Date and Next Counting End Date are calculated..." confirmation.
    //
    // The answer is treated as Yes: the standard OnValidate logic still runs, so the
    // period is checked and Next Counting Start/End Date are calculated exactly as
    // they would be on the SKU card. Only the dialog is suppressed, and only for
    // callers of this codeunit (the SKU card keeps asking as before).
    //
    // Why it works: the standard confirm is only raised for user-entered values.
    // Here the field is validated in code on a separate record variable, with
    // SetHideValidationDialog(true), so no client callback is attempted.

    var
        UnknownPeriodErr: Label 'Phys. Invt. Counting Period %1 does not exist. Create it under Phys. Invt. Counting Periods before assigning it to SKUs.', Comment = '%1 = counting period code';

    procedure SetCountingPeriodCode(var StockkeepingUnit: Record "Stockkeeping Unit"; NewCountingPeriodCode: Code[10])
    var
        SKU: Record "Stockkeeping Unit";
    begin
        SKU.GetBySystemId(StockkeepingUnit.SystemId);   //Phys Invt Counting Period Code in SKU auto select to Yes in API - Tommy

        // Nothing to do: avoids needless writes and date recalculation.
        if SKU."Phys Invt Counting Period Code" = NewCountingPeriodCode then begin
            StockkeepingUnit := SKU;
            exit;
        end;

        CheckCountingPeriod(NewCountingPeriodCode);

        SKU.SetHideValidationDialog(true);
        SKU.Validate("Phys Invt Counting Period Code", NewCountingPeriodCode);
        SKU.Modify(true);

        // Hand the refreshed record back so the caller (API page) is not left
        // holding a stale copy.
        StockkeepingUnit.GetBySystemId(SKU.SystemId);
    end;

    procedure SetCountingPeriodCode(ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10]; NewCountingPeriodCode: Code[10])
    var
        SKU: Record "Stockkeeping Unit";
    begin
        // Convenience overload for a job queue or other AL caller.
        SKU.SetRange("Item No.", ItemNo);
        SKU.SetRange("Location Code", LocationCode);
        SKU.SetRange("Variant Code", VariantCode);
        SKU.FindFirst();
        SetCountingPeriodCode(SKU, NewCountingPeriodCode);
    end;

    local procedure CheckCountingPeriod(CountingPeriodCode: Code[10])
    var
        PhysInvtCountingPeriod: Record "Phys. Invt. Counting Period";
    begin
        if CountingPeriodCode = '' then
            exit; // clearing the code is allowed; standard logic blanks the dates

        if not PhysInvtCountingPeriod.Get(CountingPeriodCode) then
            Error(UnknownPeriodErr, CountingPeriodCode);
        PhysInvtCountingPeriod.TestField("Count Frequency per Year");
    end;
}
