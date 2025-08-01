sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'orderitems/test/integration/FirstJourney',
		'orderitems/test/integration/pages/OrderItemList',
		'orderitems/test/integration/pages/OrderItemObjectPage'
    ],
    function(JourneyRunner, opaJourney, OrderItemList, OrderItemObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('orderitems') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheOrderItemList: OrderItemList,
					onTheOrderItemObjectPage: OrderItemObjectPage
                }
            },
            opaJourney.run
        );
    }
);