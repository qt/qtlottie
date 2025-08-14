// Copyright (C) 2018 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR GPL-3.0-only

import QtQuick 2.9
import QtQuick.Window 2.2
import QtTest 1.0
import Qt.labs.lottieqt 1.0

Item {
    id: animContainer
    width: childrenRect.width
    height: childrenRect.height

    LottieAnimation {
        id: bmAnim

        x: 0
        y: 0
        quality: LottieAnimation.HighQuality
        source: "qrc:/data/rec_pos_col_opa.json"

        onFinished: {
            bmAnim.start();
        }
    }

    TestCase{
        id: testID
        name: "testAnimation"

        function test_1_loadingStatus(){
            compare(bmAnim.status, 2);      /* status: Null(0), Loading(1), Ready(2), Error(3)
                                            if the source has been loaded successfully, the status
                                            must be "Ready"
                                            */
        }

        function test_2_initialFrameRate(){
            compare(bmAnim.frameRate, 60);  /* frame rate of the source used in this test is 60 */
        }

        function test_3_changeFrameRate(){
            bmAnim.frameRate = 30;
            compare(bmAnim.frameRate, 30);
        }

        function test_4_initialQuality(){
            compare(bmAnim.quality, 2);     /* quality: LowQuality(0), MediumQuality(1), HighQuality(2)
                                            lottieanimation's initial quality is set to HighQuality
                                            */
        }

        function test_5_changeQuality(){
            bmAnim.quality = 1;             /* change quality to MediumQuality */
            compare(bmAnim.quality, 1);
        }

        function test_6_setEmptySource() {
            compare(bmAnim.status, 2)
            bmAnim.source = ""
            compare(bmAnim.status, 0)
        }

        function test_7_rejectsEndFrameBeforeStartFrame() {
            bmAnim.source = "qrc:/data/end_before_start.json" /* "op" (0) is before "ip" (100) */
            compare(bmAnim.status, 3)      /* status: Null(0), Loading(1), Ready(2), Error(3) */
        }

        function test_8_implicitSize() {
            bmAnim.source = "qrc:/data/rec_pos_col_opa.json"
            compare(bmAnim.status, 2)
            compare(bmAnim.implicitWidth, 100)
            compare(bmAnim.implicitHeight, 100)
            compare(bmAnim.width, 100)
            compare(bmAnim.height, 100)
        }

       function test_9_explicitSizeNotOverwritten(){
            bmAnim.width = 200
            bmAnim.height = 250
            bmAnim.source = ""
            bmAnim.source = "qrc:/data/rec_pos_col_opa.json"
            compare(bmAnim.status, 2)
            compare(bmAnim.implicitWidth, 100)
            compare(bmAnim.implicitHeight, 100)
            compare(bmAnim.width, 200)
            compare(bmAnim.height, 250)
        }
    }
}
