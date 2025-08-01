using MainService as service from '../../srv/services';
annotate service.Order with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber,
            Label : '{i18n>Ordernumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : DocumentType,
            Label : '{i18n>Documenttype}',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedDate,
            Label : '{i18n>Createddate}',
        },
        {
            $Type : 'UI.DataField',
            Value : Sent,
            Label : '{i18n>Sent}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.sendToSAPGUI',
            Label : 'Send To SAP GUI',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Info',
            ID : 'GeneralInfo',
            Target : '@UI.FieldGroup#GeneralInfo',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'OrderItems',
            ID : 'OrderItems',
            Target : 'OrderItem/@UI.LineItem#OrderItems',
        },
    ],
    UI.FieldGroup #GeneralInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber,
                Label : '{i18n>Ordernumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : DocumentType,
                Label : '{i18n>Documenttype}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingGroup,
                Label : '{i18n>PurchasingGroup}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingOrganization,
                Label : '{i18n>Purchasingorganization}',
            },
            {
                $Type : 'UI.DataField',
                Value : CompanyCode,
                Label : '{i18n>Companycode}',
            },
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : '{i18n>Supplier}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedBy,
                Label : '{i18n>Createdby}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedDate,
                Label : '{i18n>Createddate1}',
            },
        ],
    },
    UI.SelectionFields : [
        OrderNumber,
        CreatedDate,
        Sent,
    ],
);

annotate service.OrderItem with @(
    UI.LineItem #OrderItems : [
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : '{i18n>Orderitemnumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>Materialdescription}',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : '{i18n>Plant}',
        },
        {
            $Type : 'UI.DataField',
            Value : Quantity,
            Label : '{i18n>Quantity}',
        },
        {
            $Type : 'UI.DataField',
            Value : Unit,
            Label : '{i18n>Unit}',
        },
        {
            $Type : 'UI.DataField',
            Value : NetPrice,
            Label : '{i18n>Netprice}',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Info',
            ID : 'GeneralInfro',
            Target : '@UI.FieldGroup#GeneralInfro',
        },
    ],
    UI.FieldGroup #GeneralInfro : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber_OrderNumber,
                Label : '{i18n>Ordernumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : OrderItemNumber,
                Label : '{i18n>Orderitemnumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber,
                Label : '{i18n>Materialnumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : '{i18n>Materialdescription}',
            },
            {
                $Type : 'UI.DataField',
                Value : Plant,
                Label : '{i18n>Plant}',
            },
            {
                $Type : 'UI.DataField',
                Value : Quantity,
                Label : '{i18n>Quantity}',
            },
            {
                $Type : 'UI.DataField',
                Value : Unit,
                Label : '{i18n>Unit}',
            },
            {
                $Type : 'UI.DataField',
                Value : NetPrice,
                Label : '{i18n>Netprice}',
            },
        ],
    },
);

annotate service.Order with {
    OrderNumber @Common.Label : '{i18n>Ordernumber}'
};

annotate service.Order with {
    CreatedDate @Common.Label : '{i18n>Createddate}'
};

annotate service.Order with {
    Sent @Common.Label : '{i18n>Sent}'
};

