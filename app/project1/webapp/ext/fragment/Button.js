// sap.ui.define([
//     "sap/m/MessageToast"
// ], function(MessageToast) {
//     'use strict';

//     return {
//         /**
//          * Generated event handler.
//          *
//          * @param oEvent the event object provided by the event provider.
//          */
//         onPress: function(oEvent) {
//             MessageToast.show("Custom handler invoked.");
//         }
//     };
// });


sap.ui.define([], function () {
  "use strict";

  return {
    onPress: function () {
      const oExtApi = this.getExtensionAPI();

      const aSelected = oExtApi.getSelectedContexts ? oExtApi.getSelectedContexts() : [];
      if (!aSelected || aSelected.length !== 1) return;

      const oCtx = aSelected[0];

      oExtApi.routing.navigateToContext(oCtx);
    }
  };
});
