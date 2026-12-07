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

    CalculatorBackend {
        id: calculatorBackend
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
                    text: "Button presses: " + calculatorBackend.buttonClicks
                    color: "#AAAAAA"
                    font.pixelSize: 12
                }
                Text {
                    text: "Last number pressed: " + calculatorBackend.lastNumber
                    color: "#AAAAAA"
                    font.pixelSize: 12
                }

                Text {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    text: calculatorBackend.currentInput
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
                onClicked: calculatorBackend.appendNumber("7")
            }

            Button {
                text: "8"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: calculatorBackend.appendNumber("8")
            }

            Button {
                text: "9"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: calculatorBackend.appendNumber("9")
            }

            Button {
                text: "5"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: calculatorBackend.appendNumber("5")
            }

            Button {
                text: "Clear"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: calculatorBackend.clearDisplay()
            }

            Button {
                text: "Reset clicks"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: calculatorBackend.resetButtonClicks()
            }
        }
    }
}
