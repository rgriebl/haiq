// Copyright (C) 2017-2024 Robert Griebl
// SPDX-License-Identifier: GPL-3.0-only

import QtQuick.Controls.Universal
import Ui


Rectangle {
    id: root

    color: "black"

    // move the clock a bit every minute to avoid burn-in
    property real shiftX: 0
    property real shiftY: 0

    Timer {
        interval: 60 * 1000
        repeat: true
        running: root.visible
        onTriggered: {
            root.shiftX = (Math.random() - 0.5) * root.width * 0.1
            root.shiftY = (Math.random() - 0.5) * root.height * 0.1
        }
    }

    DigitalClock {
        width: root.width * 0.8
        height: root.height * 0.4
        x: (root.width - width) / 2 + root.shiftX
        y: (root.height - height) / 2 + root.shiftY

        font.pixelSize: root.height / 40
        timeDateSplitRatio: 0.7
        Universal.foreground: "#707070"
    }
}
