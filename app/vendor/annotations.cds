using MainService as service from '../../srv/services';
annotate service.Vendor with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : Supplier,
            Label : 'Supplier',
        },
        {
            $Type : 'UI.DataField',
            Value : SupplierDescription,
            Label : 'SupplierDescription',
        },
        {
            $Type : 'UI.DataField',
            Value : CountryRegion,
            Label : 'CountryRegion',
        },
    ],
    UI.SelectionFields : [
        CountryRegion,
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Info',
            ID : 'GeneralInfo',
            Target : '@UI.FieldGroup#GeneralInfo',
        },
    ],
    UI.FieldGroup #GeneralInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : 'Supplier',
            },
            {
                $Type : 'UI.DataField',
                Value : SupplierDescription,
                Label : 'SupplierDescription',
            },
            {
                $Type : 'UI.DataField',
                Value : CountryRegion,
            },
        ],
    },
);

annotate service.Vendor with {
    CountryRegion @(
        Common.Label : 'Country / Region',
        Common.Text : Supplier,
    )
};

