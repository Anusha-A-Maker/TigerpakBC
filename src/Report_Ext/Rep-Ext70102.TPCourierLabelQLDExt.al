namespace TigerpakBC.TigerpakBC;
using Microsoft.Sales.Customer;

reportextension 70102 "TPCourierLabel QLD Ext" extends "TPCourierLabel QLD"
{
    dataset
    {
        add("Sales Invoice Header")
        {
            column("XmasTradingHours"; Customer."Xmas Trading Hours")
            {

            }

            column(ReceiveTime; RecTime)
            {

            }

        }
        modify("Sales Invoice Header")
        {
            trigger OnAfterAfterGetRecord()
            begin

                if Customer.get("Sales Invoice Header"."Sell-to Customer No.") then begin

                    XmasTradingHours := Customer."Xmas Trading Hours";
                    RecTime := Customer."Receive Times";
                end;
            end;
        }

    }
    var
        XmasTradingHours: Text[100];
        Customer: Record Customer;
        RecTime: Text[100];
}
