import QtQuick

Rectangle {
    id: root
    width: 800
    height: 450
    color: "#0B0E0C"

    property int slide: 0
    property int slideCount: 7
    property int slideMs: 8000

    // backdrop logo
    Image {
        anchors.fill: parent
        source: "fangos.png"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.13
    }
    Rectangle {
        anchors.fill: parent
        color: "#0B0E0C"
        opacity: 0.5
    }

    // top accent bar
    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 4
        color: "#2E7D5B"
    }
    // slideshow progress bar
    Rectangle {
        id: progressBar
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: 4
        height: 2
        width: 0
        color: "#5FCB93"
        NumberAnimation on width {
            id: progressAnim
            from: 0
            to: root.width
            duration: root.slideMs
            running: true
        }
    }

    Timer {
        interval: root.slideMs
        running: true
        repeat: true
        onTriggered: {
            root.slide = (root.slide + 1) % root.slideCount
            progressAnim.restart()
        }
    }

    function op(i) { return root.slide === i ? 1.0 : 0.0; }

    Item {
        anchors.fill: parent
        anchors.bottomMargin: 40

        // --- slide 0: welcome ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(0)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Welcome to FangOS"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "An Arch Linux-based distribution, built by hand from a stock ArchISO profile. No corporate overlords, no bloat — just a clean, fast system."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
        }

        // --- slide 1: fang ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(1)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Meet fang"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "FangOS ships with fang, a friendly wrapper around pacman — with full AUR support via paru. One command for everything in the repos and beyond."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                width: termText.width + 36
                height: 44
                radius: 8
                color: "#121614"
                border.color: "#2E7D5B"
                border.width: 1
                Text {
                    id: termText
                    anchors.centerIn: parent
                    text: "$ fang install --aur <package>"
                    color: "#5FCB93"
                    font.pixelSize: 18
                    font.family: "monospace"
                }
            }
        }

        // --- slide 2: gaming mode (NEW) ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(2)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Gaming Mode"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "Boot straight into Steam with a dedicated gaming session. GameMode, MangoHud, Gamescope, and Proton-GE come preinstalled — pick it from your display manager and play."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                width: gameText.width + 36
                height: 44
                radius: 8
                color: "#121614"
                border.color: "#2E7D5B"
                border.width: 1
                Text {
                    id: gameText
                    anchors.centerIn: parent
                    text: "Steam  ·  Proton-GE  ·  GameMode  ·  MangoHud"
                    color: "#5FCB93"
                    font.pixelSize: 18
                    font.family: "monospace"
                }
            }
        }

        // --- slide 3: plasma ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(3)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "KDE Plasma Desktop"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "A modern, flexible desktop that stays out of your way and looks good doing it. Dark, green, and mean — themed to match."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
        }

        // --- slide 4: rolling ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(4)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Rolling Release"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "Built on Arch, so your system stays current with continuous updates. No reinstalls, no version jumps, no waiting a year for new software."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
        }

        // --- slide 5: batteries ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(5)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Batteries Included"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "NetworkManager ready out of the box, Plymouth boot splash, SDDM theming, and the FangOS welcome app to get you oriented on first boot."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
        }

        // --- slide 6: bucket list ---
        Column {
            anchors.centerIn: parent
            width: parent.width - 140
            spacing: 20
            opacity: op(6)
            Behavior on opacity { NumberAnimation { duration: 600 } }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "A Bucket-List Build"
                color: "#5FCB93"
                font.pixelSize: 52
                font.bold: true
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "One dev, one terminal, one dream. FangOS is a from-scratch love letter to Linux. Thanks for installing — now go break things (gently)."
                color: "#e5e5e5"
                font.pixelSize: 20
            }
        }
    }

    // dot indicators + counter
    Row {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 18
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 10
        Repeater {
            model: root.slideCount
            Rectangle {
                width: 10
                height: 10
                radius: 5
                color: root.slide === index ? "#5FCB93" : "#2a3a30"
                Behavior on color { ColorAnimation { duration: 300 } }
            }
        }
    }
    Text {
        anchors.right: parent.right
        anchors.rightMargin: 18
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 14
        text: (root.slide + 1) + " / " + root.slideCount
        color: "#5a6a60"
        font.pixelSize: 14
        font.family: "monospace"
    }
}
