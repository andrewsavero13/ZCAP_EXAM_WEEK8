using MainService as service from '../../srv/services';
annotate service.Order with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Ordernumber}',
                Value : OrderNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Documenttype}',
                Value : DocumentType,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Companycode}',
                Value : CompanyCode,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Supplier}',
                Value : Supplier,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Purchasingorganization}',
                Value : PurchasingOrganization,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Purchasinggroup}',
                Value : PurchasingGroup,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Createddate}',
                Value : CreatedDate,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Createdby}',
                Value : CreatedBy,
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
            Label : '{i18n>Orderitems}',
            ID : 'i18nOrderitems',
            Target : 'OrderItem/@UI.LineItem#i18nOrderitems',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Ordernumber}',
            Value : OrderNumber,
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
            Action : 'MainService.SendToSAPGUI',
            Label : 'SendToSAPGUI',
        },
    ],
    UI.SelectionFields : [
        OrderNumber,
        CreatedDate,
        Sent,
    ],
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://customer-order-entry',
        TypeName : '',
        TypeNamePlural : '',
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

annotate service.OrderItem with @(
    UI.LineItem #i18nOrderitems : [
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : 'OrderItemNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : 'MaterialDescription',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : 'MaterialNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : NetPrice,
            Label : 'NetPrice',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : 'Plant',
        },
        {
            $Type : 'UI.DataField',
            Value : Quantity,
            Label : 'Quantity',
        },
        {
            $Type : 'UI.DataField',
            Value : Unit,
            Label : 'Unit',
        },
    ],
    UI.PresentationVariant #vh_OrderItem_Unit : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : Unit,
                Descending : false,
            },
        ],
    },
);

annotate service.Order with {
    Supplier @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Vendor',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Supplier,
                    ValueListProperty : 'Supplier',
                },
            ],
            PresentationVariantQualifier : 'vh_Order_Supplier',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.Vendor with @(
    UI.PresentationVariant #vh_Order_Supplier : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : Supplier,
                Descending : false,
            },
        ],
    }
);

annotate service.Vendor with {
    Supplier @Common.Text : SupplierDescription
};

annotate service.OrderItem with {
    MaterialNumber @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Material',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : MaterialNumber,
                    ValueListProperty : 'MaterialNumber',
                },
            ],
            Label : '{i18n>MaterialNumber}',
            PresentationVariantQualifier : 'vh_OrderItem_MaterialNumber',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.Material with @(
    UI.PresentationVariant #vh_OrderItem_MaterialNumber : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : MaterialNumber,
                Descending : false,
            },
        ],
    }
);

annotate service.Material with {
    MaterialNumber @Common.Text : MaterialDescription
};

annotate service.OrderItem with {
    Quantity @Measures.Unit : Unit
};

annotate service.OrderItem with {
    Unit @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'OrderItem',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Unit,
                    ValueListProperty : 'Unit',
                },
            ],
            Label : 'Unit',
            PresentationVariantQualifier : 'vh_OrderItem_Unit',
        },
        Common.ValueListWithFixedValues : true,
)};

