# Copyright (C) 2026 The Qt Company Ltd.
# SPDX-License-Identifier: BSD-3-Clause

if(NOT QT_BUILD_STANDALONE_TESTS AND NOT QT_BUILDING_QT)
    cmake_minimum_required(VERSION 3.16)
    project(tst_lottieparse LANGUAGES CXX)
    find_package(Qt6BuildInternals REQUIRED COMPONENTS STANDALONE_TEST)
endif()

qt_internal_add_test(tst_lottieparse
    SOURCES
        tst_lottieparse.cpp
    LIBRARIES
        Qt::Gui
        Qt::GuiPrivate
        Qt::Test
        Qt::LottiePrivate
)

qt_internal_add_resource(tst_lottieparse "imageassets"
    PREFIX
        "/"
    BASE
        "data"
    FILES
        data/imageassets/anim/images/inside.png
        data/imageassets/secret.png
)
