using Toybox.ActivityMonitor;
using Toybox.Application;
using Toybox.Graphics;
using Toybox.System;
using Toybox.Time;
using Toybox.UserProfile;
using Toybox.WatchUi;

class AMTactical2XView extends WatchUi.WatchFace {

    function initialize() {
        WatchFace.initialize();
    }

    function onUpdate(dc) {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        // Tactical frame and separators
        dc.setPenWidth(2);
        dc.drawCircle(cx, cy, (w / 2) - 4);
        dc.drawLine(12, (h * 0.70).toNumber(), w - 12, (h * 0.70).toNumber());

        // Clock
        var clock = System.getClockTime();
        var timeText = clock.hour.format("%02d") + ":" + clock.min.format("%02d");
        dc.drawText(cx, (h * 0.39).toNumber(), Graphics.FONT_NUMBER_HOT,
                    timeText, Graphics.TEXT_JUSTIFY_CENTER);

        // Steps (supported activity-monitor summary)
        var info = ActivityMonitor.getInfo();
        var stepsText = "--";
        if (info != null && info.steps != null) {
            stepsText = info.steps.toString();
        }
        dc.drawText((w * 0.28).toNumber(), (h * 0.18).toNumber(),
                    Graphics.FONT_MEDIUM, stepsText, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText((w * 0.28).toNumber(), (h * 0.25).toNumber(),
                    Graphics.FONT_TINY, "STEPS", Graphics.TEXT_JUSTIFY_CENTER);

        // Heart-rate subdial: show the latest value available to the watch face.
        var hrText = "--";
        var hrIterator = ActivityMonitor.getHeartRateHistory(1, true);
        if (hrIterator != null) {
            var latestHr = hrIterator.next();
            if (latestHr != null && latestHr.heartRate != null) {
                hrText = latestHr.heartRate.toString();
            }
        }
        var hx = (w * 0.76).toNumber();
        var hy = (h * 0.25).toNumber();
        dc.drawCircle(hx, hy, (w * 0.14).toNumber());
        dc.drawText(hx, (hy - 12).toNumber(), Graphics.FONT_SMALL,
                    hrText, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(hx, (hy + 10).toNumber(), Graphics.FONT_TINY,
                    "BPM", Graphics.TEXT_JUSTIFY_CENTER);

        // Battery
        var battery = System.getSystemStats().battery;
        var batteryText = battery.toString() + "%";
        dc.drawText((w * 0.76).toNumber(), (h * 0.57).toNumber(),
                    Graphics.FONT_SMALL, batteryText, Graphics.TEXT_JUSTIFY_CENTER);

        // VO2 Max footer: profile value, or placeholder if not populated.
        var vo2Text = "--";
        var profile = UserProfile.getProfile();
        if (profile != null && profile.vo2maxRunning != null) {
            vo2Text = profile.vo2maxRunning.toString();
        }
        dc.drawText(cx, (h * 0.82).toNumber(), Graphics.FONT_MEDIUM,
                    "VO2 MAX  " + vo2Text, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(cx, (h * 0.90).toNumber(), Graphics.FONT_TINY,
                    "ml/kg/min", Graphics.TEXT_JUSTIFY_CENTER);
    }
}
