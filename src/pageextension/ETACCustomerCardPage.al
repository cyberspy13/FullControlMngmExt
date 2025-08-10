pageextension 50200 ETACCustomerCardPage extends "Customer Card"
{
    trigger OnOpenPage()
    begin
        Lrec_ETACSelectedCustomersTable.SetRange("User ID", UserId());
        if Lrec_ETACSelectedCustomersTable.FindSet() then begin
            repeat
                if Lrec_ETACSelectedCustomersTable."Select All" then begin
                    Lcdu_ETACPermissionCodeUnit.SwitchToSelectAllViewEdit(UserId(), Rec);
                    if Lrec_ETACSelectedCustomersTable."Edit Record" then
                        CurrPage.Editable(false);
                end;
            until Lrec_ETACSelectedCustomersTable.Next() = 0;
        end else
            Lrec_ETACSelectedCustomersTable.Reset();
        Lrec_ETACSelectedCustomersTable.SetRange("User ID", UserId());
        Lrec_ETACSelectedCustomersTable.SetRange("Source No.", Rec."No.");

        if Lrec_ETACSelectedCustomersTable.FindFirst() then
            if Lrec_ETACSelectedCustomersTable."View Record" then
                Error('Current user cannot open the Customer Card page. Please review Control Management Page');

        if Lrec_ETACSelectedCustomersTable."Edit Record" then
            CurrPage.Editable(false);


    end;

    var
        Lrec_ETACSelectedCustomersTable: Record ETAC_CustVendControlMngmTable;
        Lcdu_ETACPermissionCodeUnit: Codeunit ETACPermissionCodeUnit;
}
