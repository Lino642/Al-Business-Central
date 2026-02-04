table 50100 "Scheda SIM"
{
    DataClassification = CustomerContent;
    Caption = 'Sim Card', comment = 'ITA=Scheda Telefonica';
    Permissions = tabledata 18 = rimd;
    //LookupPageId = proprietà per indicare quale id desideriamo utilizzare
    //ObsolateState = per dichiarare che una tabella è obsoleta


    fields
    {

        field(1; "ID Sim Card"; Integer)
        {
            AutoIncrement = true;
            Caption = 'ID Sim Card', comment = 'ITA="Identificativo Sim Card"';
            DataClassification = CustomerContent;

        }
        field(2; "isActive"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'is Active', Comment = 'ITA="Attiva"';
            InitValue = true;

        }
        field(3; "Activation cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Activationcost', Comment = 'ITA="Costo di attivazione"';
        }
        field(4; "Activation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Activation Date', Comment = 'ITA="Data di attivazione"';
        }
        field(5; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Costumer No.', Comment = 'ITA="Numero cliente"';
            TableRelation = Customer."No."; //Relazione con la tabella cliente
            trigger OnValidate()
            var
                CustomerRec: Record Customer;
            begin
                if Rec."Customer No." <> '' then begin
                    CustomerRec.Get(Rec."Customer No.");
                    Rec."Customer Name" := CustomerRec.Name;
                end

            end;


        }
        field(6; "Customer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Costumer Name', Comment = 'ITA="Nome cliente"';
            TableRelation = Customer."Name" where("No." = field("Customer No.")); //Relazione con la tabella cliente
        }
        field(7; "Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date', comment = 'ITA="Data Scadenza"';

        }
        field(8; "Sim Type"; Enum "Sim Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Sim Type', comment = 'ITA="Tipo di Sim"';

        }
    }
    keys
    {
        key(PK; "ID Sim Card")
        {
            Clustered = true;

        }
    }
    trigger OnInsert()
    begin
        Rec."Activation date" := Today;

    end;

    trigger OnModify()
    var
        ErrorMessage: Label 'The Due Date cannot be before the Activation Date ', Comment = 'ITA="La data di scadenza non può essere precedente alla Data di Attivazione"';


    begin

        if Rec."Due Date" < Rec."Activation Date" then begin
            Error(ErrorMessage);
        end;

    end;

    trigger OnDelete()
    var
        ConfirmMessage: Label 'Are you sure you want to delete this SIM card record', comment = 'ITA="Sei sicuro di voler eliminare questo record nella scheda Sim"';
        DeleteError: Label 'Operation canceled', Comment = 'ITA="Cancellazione annullata"';

    begin
        if not Confirm(ConfirmMessage, false) then
            Error(DeleteError)
        else
            Message(DeleteMsg);

    end;

    var
        DeleteMsg: Label 'Operation completed', comment = 'ITA="Operazione completata"';
}