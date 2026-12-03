codeunit 50121 "Customer Event Subscriber"
{
    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterCustomerInsert(var Rec: Record Customer; RunTrigger: Boolean)
    begin
        Message('A new customer has been added. Customer No %1', Rec."No.");
    end;
}