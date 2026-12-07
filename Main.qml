import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 400
    height: 500
    visible: true
    title: "My First Calculator"
    color: "#202124"

    property string currentInput: "0"
    property int buttonClicks: 0
    property string lastNumber:"None"

    signal numberPressed(string number)


    function appendNumber(number) {
        lastNumber = number
        if (currentInput === "0") {
            currentInput = number
        } else {
            currentInput += number
        }

        buttonClicks++
    }

    function clearDisplay() {
        lastNumber ="None"
        currentInput = "0"
        buttonClicks = 0
    }

    Connections {
        target: window

        function onNumberPressed(number) {
            console.log("Number pressed:", number)

            window.appendNumber(number)
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 110
            radius: 12
            color: "#303134"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 5

                Text {
                    text: "Button presses: " + window.buttonClicks
                    color: "#AAAAAA"
                    font.pixelSize: 12
                }
                Text {
                    text: "Last number pressed: " + window.lastNumber
                    color: "#AAAAAA"
                    font.pixelSize: 12
                }

                Text {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    text: window.currentInput
                    color: "white"
                    font.pixelSize: 32

                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter

                    elide: Text.ElideLeft
                }
            }
        }

        GridLayout {
            columns: 2
            Layout.fillWidth: true
            Layout.fillHeight: true
            rowSpacing: 12
            columnSpacing: 12

            Button {
                text: "7"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: window.numberPressed("7")
            }

            Button {
                text: "8"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: window.numberPressed("8")
            }

            Button {
                text: "9"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: window.numberPressed("9")
            }

            Button {
                text: "5"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: window.numberPressed("5")
            }

            Button {
                text: "Clear"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: window.clearDisplay()
            }

            Button {
                text: "Reset clicks"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: window.buttonClicks = 0
            }
        }
    }
}
