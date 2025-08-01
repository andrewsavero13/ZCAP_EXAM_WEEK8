using MainService as service from '../../srv/services';
annotate service.OrderItem with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Ordernumberordernumber}',
                Value : OrderNumber_OrderNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Orderitemnumber}',
                Value : OrderItemNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Materialnumber}',
                Value : MaterialNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Materialdescription}',
                Value : MaterialDescription,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Quantity}',
                Value : Quantity,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Unit}',
                Value : Unit,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Netprice}',
                Value : NetPrice,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Plant}',
                Value : Plant,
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
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Material}',
            ID : 'i18nMaterial',
            Target : '@UI.FieldGroup#i18nMaterial',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Ordernumberordernumber}',
            Value : OrderNumber_OrderNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Orderitemnumber}',
            Value : OrderItemNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Materialnumber}',
            Value : MaterialNumber,
        },
    ],
    UI.SelectionFields : [
        OrderNumber_OrderNumber,
    ],
    UI.UpdateHidden : true,
    UI.DeleteHidden : true,
    UI.FieldGroup #i18nMaterial : {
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
        ],
    },
);

annotate service.OrderItem with {
    OrderNumber @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Order',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : OrderNumber_OrderNumber,
                    ValueListProperty : 'OrderNumber',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'DocumentType',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'CompanyCode',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'Supplier',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'PurchasingOrganization',
                },
            ],
        },
        Common.Label : 'OrderNumber_OrderNumber',
    )
};

