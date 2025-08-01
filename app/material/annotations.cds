using MainService as service from '../../srv/services';
annotate service.Material with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>Materialdescription}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.createMaterial',
            Label : 'Create Material',
        },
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
                Value : MaterialNumber,
                Label : 'MaterialNumber',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : 'MaterialDescription',
            },
            {
                $Type : 'UI.DataField',
                Value : Language,
                Label : 'Language',
            },
        ],
    },
    UI.SelectionFields : [
        Language,
    ],
);

annotate service.Material with {
    Language @Common.Label : '{i18n>Language}'
};

