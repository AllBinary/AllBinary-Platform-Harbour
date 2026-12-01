// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS ScreenScavangerRobot INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_ScreenScavangerRobot()
   METHOD jinit_ScreenScavangerRobot_0()
   METHOD getScreenAsBufferedImages_0()
ENDCLASS

CREATE CLASS ScreenScavangerRobot_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScreenScavangerRobot_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenScavangerRobot_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenScavangerRobot_jstatics
   RETURN Self

METHOD initFields_ScreenScavangerRobot() CLASS ScreenScavangerRobot
   ScreenScavangerRobot_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ScreenScavangerRobot_0() CLASS ScreenScavangerRobot
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenScavangerRobot()
   RETURN Self

    
METHOD getScreenAsBufferedImages_0() CLASS ScreenScavangerRobot
   LOCAL l_dimScreenSize, l_rectScreenSize, l_robotHashtable, l_bufferedImageArray, l_index, l_inputRobotInterface
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getScreenAsBufferedImages" )
        l_dimScreenSize := Toolkit_jcls():getDefaultToolkit_0():getScreenSize_0()
        l_rectScreenSize := Rectangle():jinit_Rectangle_1( l_dimScreenSize )
        l_robotHashtable := InputRobotFactory_jcls():getInstance_0():get_0()
        l_bufferedImageArray := JR_NewArray( 1, NIL )
        l_index := 0
        l_inputRobotInterface := l_robotHashtable:get_1( e"Java Robot" )
        l_bufferedImageArray[ l_index + 1 ] := l_inputRobotInterface:createScreenCapture_1( l_rectScreenSize )
        Self:f_logUtil:putF_3( e"Finish", Self, e"getScreenAsBufferedImages" )
        RETURN l_bufferedImageArray



