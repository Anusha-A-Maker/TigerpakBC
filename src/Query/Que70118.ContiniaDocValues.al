namespace Tigerpak;

query 70118 "Continia Doc Values"
{
    Caption = 'Continia Document Values';

    elements
    {
        dataitem(Document; "CDC Document")
        {
            DataItemTableFilter = Status = const(Open);

            column(documentNo; "No.")
            {
            }
            dataitem(DocumentValue; "CDC Document Value")
            {
                DataItemLink = "Document No." = Document."No.";
                DataItemTableFilter = Type = const(Header), "Is Value" = const(true);

                column(code; Code)
                {
                }
                column(documentValueType; Type)
                {
                }
                column(valueText; "Value (Text)")
                {
                }
                column(valueDecimal; "Value (Decimal)")
                {
                }
                column(valueDate; "Value (Date)")
                {
                }
                column(valueLookup; "Value (Lookup)")
                {
                }
                column(valueBoolean; "Value (Boolean)")
                {
                }
            }
        }
    }
}
