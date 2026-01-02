 
sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    "use strict";
 
    return {
 
        /**
         * Action handler for Page Map button
         */
        northwind: function (oContext, aSelectedContexts) {
 
            // Open Northwind Orders in new tab
            window.open(
                "https://services.odata.org/northwind/northwind.svc/Orders/?$format=json",
                "_blank"
            );
 
        }
    };
});
 
 