import QtCore
import QtQuick
import QtQuick.Controls

import EpistmoolUI

Item {
    DocumentModel {
        id: documentModel
    }

    ScrollView {
        id: scrollView

        ListView {
            id: listView
            model: documentModel
            anchors.fill: parent

            delegate: Item {
                required property DocumentBlock documentBlock
                required property date modifyTime

                Component.onCompleted: {
                    documentBlock.textDocument = textArea.textDocument
                }

                TextArea {
                    id: textArea
                    textFormat: Qt.RichText
                    wrapMode: TextArea.Wrap
                    focus: true
                    selectByMouse: true
                    persistentSelection: true
                }
            }
        }
    }
}
