using MainService as service from '../../srv/services';
annotate service.OrderItem with @(
    UI.LineItem : [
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
    ],
    UI.UpdateHidden : true,
    UI.DeleteHidden : true,
    UI.SelectionFields : [
        OrderNumber_OrderNumber,
    ],
);

annotate service.OrderItem with {
    OrderNumber @Common.Label : 'Order Number'
};

