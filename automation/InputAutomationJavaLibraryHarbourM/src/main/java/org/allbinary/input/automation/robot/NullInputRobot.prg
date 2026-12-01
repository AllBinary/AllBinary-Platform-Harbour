// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot
#include "hbclass.ch"

CREATE CLASS NullInputRobot INHERIT AbstractInputRobot
   VAR f_logUtil
   METHOD initFields_NullInputRobot()
   METHOD jifaces()
   METHOD jinit_NullInputRobot_0()
   METHOD getName_0()
   METHOD getHelpSet_0()
   METHOD getMousePoint_0()
   METHOD keyPress_1(l_keycode)
   METHOD keyRelease_1(l_keycode)
   METHOD mouseMove_2(l_x, l_y)
   METHOD mousePress_1(l_buttons)
   METHOD mouseRelease_1(l_buttons)
   METHOD createScreenCapture_1(l_screenRect)
   METHOD delay_1(l_ms)
   METHOD getAutoDelay_0()
   METHOD getPixelColor_2(l_x, l_y)
   METHOD isAutoWaitForIdle_0()
   METHOD mouseWheel_1(l_wheelAmt)
   METHOD setAutoDelay_1(l_ms)
   METHOD setAutoWaitForIdle_1(l_isOn)
   METHOD toString_0()
   METHOD waitForIdle_0()
   METHOD mouseMove_1(l_point)
   METHOD mouseMoveToTarget_1(l_rectangle)
   METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y)
ENDCLASS

CREATE CLASS NullInputRobot_jstatics
   VAR f_LIBRARY_NAME INIT e"null"
   VAR f_NAME INIT e"NULL"
   METHOD jclinit()
ENDCLASS

FUNCTION NullInputRobot_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullInputRobot_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullInputRobot_jstatics
   RETURN Self

METHOD initFields_NullInputRobot() CLASS NullInputRobot
   NullInputRobot_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NullInputRobot
   RETURN " InputRobotInterface " + ::AbstractInputRobot:jifaces()

    
METHOD jinit_NullInputRobot_0() CLASS NullInputRobot
        ::AbstractInputRobot:jinit_AbstractInputRobot_1( NIL )
        ::initFields_NullInputRobot()
   RETURN Self

    
METHOD getName_0() CLASS NullInputRobot
        RETURN NullInputRobot_jcls():f_NAME

    
METHOD getHelpSet_0() CLASS NullInputRobot
        RETURN NIL

    
METHOD getMousePoint_0() CLASS NullInputRobot
        RETURN PointFactory_jcls():getInstance_2( 0, 0 )

    
METHOD keyPress_1(l_keycode) CLASS NullInputRobot
        Self:f_logUtil:putF_3( ( e"KeyCode: " + JR_Str( l_keycode ) ), Self, e"keyPress" )
    RETURN NIL

    
METHOD keyRelease_1(l_keycode) CLASS NullInputRobot
        Self:f_logUtil:putF_3( ( e"KeyCode: " + JR_Str( l_keycode ) ), Self, e"keyRelease" )
    RETURN NIL

    
METHOD mouseMove_2(l_x, l_y) CLASS NullInputRobot
        Self:f_logUtil:putF_3( ( ( ( e"X: " + JR_Str( l_x ) ) + e" Y: " ) + JR_Str( l_y ) ), Self, e"mouseMove" )
    RETURN NIL

    
METHOD mousePress_1(l_buttons) CLASS NullInputRobot
        Self:f_logUtil:putF_3( ( e"Buttons: " + JR_Str( l_buttons ) ), Self, e"mousePress" )
    RETURN NIL

    
METHOD mouseRelease_1(l_buttons) CLASS NullInputRobot
        Self:f_logUtil:putF_3( ( e"Buttons: " + JR_Str( l_buttons ) ), Self, e"mouseRelease" )
    RETURN NIL

    
METHOD createScreenCapture_1(l_screenRect) CLASS NullInputRobot
        RETURN NIL

    
METHOD delay_1(l_ms) CLASS NullInputRobot
    RETURN NIL

    
METHOD getAutoDelay_0() CLASS NullInputRobot
        RETURN JR_I32( - ( 1 ) )

    
METHOD getPixelColor_2(l_x, l_y) CLASS NullInputRobot
        RETURN NIL

    
METHOD isAutoWaitForIdle_0() CLASS NullInputRobot
        RETURN .F.

    
METHOD mouseWheel_1(l_wheelAmt) CLASS NullInputRobot
    RETURN NIL

    
METHOD setAutoDelay_1(l_ms) CLASS NullInputRobot
    RETURN NIL

    
METHOD setAutoWaitForIdle_1(l_isOn) CLASS NullInputRobot
    RETURN NIL

    
METHOD toString_0() CLASS NullInputRobot
        RETURN e"DirectXWindowsInputRobot"

    
METHOD waitForIdle_0() CLASS NullInputRobot
    RETURN NIL

    
METHOD mouseMove_1(l_point) CLASS NullInputRobot
        ::AbstractInputRobot:mouseMove_1( l_point )
    RETURN NIL

    
METHOD mouseMoveToTarget_1(l_rectangle) CLASS NullInputRobot
        ::AbstractInputRobot:mouseMoveToTarget_1( l_rectangle )
    RETURN NIL

    
METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y) CLASS NullInputRobot
        ::AbstractInputRobot:mouseMoveToTarget_3( l_rectangle, l_x, l_y )
    RETURN NIL



