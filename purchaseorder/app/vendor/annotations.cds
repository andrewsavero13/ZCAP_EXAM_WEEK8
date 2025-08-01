using MainService as service from '../../srv/services';
annotate service.Vendor with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Supplier}',
                Value : Supplier,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Supplierdescription}',
                Value : SupplierDescription,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Countryregion}',
                Value : CountryRegion,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : '{i18n>GeneralInformation}',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Supplier}',
            Value : Supplier,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Supplierdescription}',
            Value : SupplierDescription,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Countryregion}',
            Value : CountryRegion,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.CreateVendor',
            Label : 'CreateVendor',
        },
    ],
    UI.SelectionFields : [
        CountryRegion,
    ],
);

annotate service.Vendor with {
    CountryRegion @Common.Label : 'CountryRegion'
};

