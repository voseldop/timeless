using Toybox.WatchUi as Ui;
using Toybox.Application as App;
using Toybox.Graphics as Gfx;
using Toybox.System as Sys;
using Toybox.Time as Time;

class HeartRate extends Ui.Drawable {

    var fgColor = Gfx.COLOR_WHITE;
    var durationObj = null;

    function initialize() {
        var dictionary = {
            :identifier => "HeartRate"
        };

        Drawable.initialize(dictionary);
        fgColor = App.getApp().getProperty("ForegroundColor");
        if (fgColor == null) {
           fgColor = Gfx.COLOR_WHITE;
        }
    }

    function getIterator() {
      try {
        // Check device for SensorHistory compatibility
        if ((Toybox has :SensorHistory) && (Toybox.SensorHistory has :getHeartRateHistory)) {
            return Toybox.SensorHistory.getHeartRateHistory({:period => 1});
        }
      }
      catch( ex ) {
        System.println(ex.getErrorMessage());
    }
      return null;
  }

    function draw(dc) {

        if (Sys.getDeviceSettings() has :requiresBurnInProtection && Sys.getDeviceSettings().requiresBurnInProtection && timelessView.isLowPower()) {
           return;
         }
        // Set the background color then call to clear the screen
        var sensorIter = getIterator();

        // Print out the next entry in the iterator
        if (sensorIter != null) {
            var min = sensorIter.getMin();
            var max = sensorIter.getMax();

            if (min != null && max != null) {
              var symbols = App.loadResource(Rez.Fonts.id_symbol);

              dc.setColor(fgColor, Gfx.COLOR_TRANSPARENT);

              var text = "";
              text = Lang.format("♥$1$", [min]);
              dc.drawText(dc.getWidth()/2, dc.getHeight()/2 + Gfx.getFontHeight(Gfx.FONT_SYSTEM_NUMBER_HOT) / 2 + Gfx.getFontHeight(Gfx.FONT_TINY), symbols, text, Gfx.TEXT_JUSTIFY_CENTER);
              symbols = null;
            }
        }
    }

}