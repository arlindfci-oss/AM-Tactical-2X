using Toybox.Application;
using Toybox.WatchUi;

class AMTactical2XApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [ new AMTactical2XView() ];
    }
}
