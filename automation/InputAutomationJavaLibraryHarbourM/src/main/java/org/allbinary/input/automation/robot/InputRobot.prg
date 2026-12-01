// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot
#include "hbclass.ch"

CREATE CLASS InputRobot INHERIT JObject
   VAR f_logUtil
   VAR f_robot
   METHOD initFields_InputRobot()
   METHOD jifaces()
   METHOD jinit_InputRobot_1(l_graphicsDevice)
   METHOD getName_0()
   METHOD getHelpSet_0()
   METHOD getMousePoint_0()
   METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y)
   METHOD mouseMove_1(l_point)
   METHOD mouseMove_2_int_int(l_x, l_y)
   METHOD mouseMoveToTarget_1(l_rectangle)
   METHOD createScreenCapture_1(l_screenRect)
   METHOD delay_1(l_ms)
   METHOD getAutoDelay_0()
   METHOD getPixelColor_2(l_x, l_y)
   METHOD isAutoWaitForIdle_0()
   METHOD keyPress_1(l_keycode)
   METHOD keyRelease_1(l_keycode)
   METHOD mouseMove_2_Integer_Integer(l_x, l_y)
   METHOD mousePress_1(l_buttons)
   METHOD mouseRelease_1(l_buttons)
   METHOD mouseWheel_1(l_wheelAmt)
   METHOD setAutoDelay_1(l_ms)
   METHOD setAutoWaitForIdle_1(l_isOn)
   METHOD toString_0()
   METHOD waitForIdle_0()
   METHOD on_0()
   METHOD off_0()
   METHOD mouseMove_2(a1, a2)
ENDCLASS

CREATE CLASS InputRobot_jstatics
   VAR f_NAME INIT e"Java Robot"
   METHOD jclinit()
ENDCLASS

FUNCTION InputRobot_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputRobot_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputRobot_jstatics
   RETURN Self

METHOD initFields_InputRobot() CLASS InputRobot
   InputRobot_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputRobot
   RETURN " InputRobotInterface " + ::JObject:jifaces()

    
METHOD jinit_InputRobot_1(l_graphicsDevice) CLASS InputRobot
   ::JObject:jinit_JObject_0()
   ::initFields_InputRobot()
        Self:f_robot := Robot():jinit_Robot_1( l_graphicsDevice )
   RETURN Self

    
METHOD getName_0() CLASS InputRobot
        RETURN InputRobot_jcls():f_NAME

    
METHOD getHelpSet_0() CLASS InputRobot
        RETURN NIL

    
METHOD getMousePoint_0() CLASS InputRobot
   LOCAL l_point
        l_point := MouseInfo_jcls():getPointerInfo_0():getLocation_0()
        RETURN l_point

    
METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y) CLASS InputRobot
   LOCAL l_point, l_message
        l_point := PointHelper_jcls():getCenterPoint_1( l_rectangle )
        Self:f_robot:mouseMove_2( ( l_point:f_x + l_x ), ( l_point:f_y + l_y ) )
        l_message := StringMaker():jinit_StringMaker_0():append_1( e"Moved Mouse To: x: " ):appendint_1( l_point:f_x ):append_1( e" y: " ):appendint_1( l_point:f_y ):append_1( e" in the middle of: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_rectangle ) ):toString_0()
        Self:f_logUtil:putF_3( l_message, Self, e"moveMouseToTarget" )
    RETURN NIL

    
METHOD mouseMove_1(l_point) CLASS InputRobot
        ::mouseMove_2( l_point:f_x, l_point:f_y )
    RETURN NIL

    
METHOD mouseMove_2_int_int(l_x, l_y) CLASS InputRobot
   LOCAL l_message
        Self:f_robot:mouseMove_2( l_x, l_y )
        l_message := StringMaker():jinit_StringMaker_0():append_1( e"Moved Mouse To: x: " ):appendint_1( l_x ):append_1( e" y: " ):appendint_1( l_y ):toString_0()
        Self:f_logUtil:putF_3( l_message, Self, e"moveMouse" )
    RETURN NIL

    
METHOD mouseMoveToTarget_1(l_rectangle) CLASS InputRobot
        ::mouseMoveToTarget_3( l_rectangle, 0, 0 )
    RETURN NIL

    
METHOD createScreenCapture_1(l_screenRect) CLASS InputRobot
        RETURN Self:f_robot:createScreenCapture_1( l_screenRect )

    
METHOD delay_1(l_ms) CLASS InputRobot
        Self:f_robot:delay_1( l_ms )
    RETURN NIL

    
METHOD getAutoDelay_0() CLASS InputRobot
        RETURN Self:f_robot:getAutoDelay_0()

    
METHOD getPixelColor_2(l_x, l_y) CLASS InputRobot
        RETURN Self:f_robot:getPixelColor_2( l_x, l_y )

    
METHOD isAutoWaitForIdle_0() CLASS InputRobot
        RETURN Self:f_robot:isAutoWaitForIdle_0()

    
METHOD keyPress_1(l_keycode) CLASS InputRobot
        Self:f_robot:keyPress_1( l_keycode )
    RETURN NIL

    
METHOD keyRelease_1(l_keycode) CLASS InputRobot
        Self:f_robot:keyRelease_1( l_keycode )
    RETURN NIL

    
METHOD mouseMove_2_Integer_Integer(l_x, l_y) CLASS InputRobot
        Self:f_robot:mouseMove_2( l_x, l_y )
    RETURN NIL

    
METHOD mousePress_1(l_buttons) CLASS InputRobot
        Self:f_robot:mousePress_1( l_buttons )
    RETURN NIL

    
METHOD mouseRelease_1(l_buttons) CLASS InputRobot
        Self:f_robot:mouseRelease_1( l_buttons )
    RETURN NIL

    
METHOD mouseWheel_1(l_wheelAmt) CLASS InputRobot
        Self:f_robot:mouseWheel_1( l_wheelAmt )
    RETURN NIL

    
METHOD setAutoDelay_1(l_ms) CLASS InputRobot
        Self:f_robot:setAutoDelay_1( l_ms )
    RETURN NIL

    
METHOD setAutoWaitForIdle_1(l_isOn) CLASS InputRobot
        Self:f_robot:setAutoWaitForIdle_1( l_isOn )
    RETURN NIL

    
METHOD toString_0() CLASS InputRobot
        RETURN Self:f_robot:toString_0()

    
METHOD waitForIdle_0() CLASS InputRobot
        Self:f_robot:waitForIdle_0()
    RETURN NIL

    
METHOD on_0() CLASS InputRobot
    RETURN NIL

    
METHOD off_0() CLASS InputRobot
    RETURN NIL


METHOD mouseMove_2(a1, a2) CLASS InputRobot
    IF JR_IsInt(a1) .AND. JR_IsInt(a2)
        RETURN ::mouseMove_2_int_int(a1, a2)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2)
        RETURN ::mouseMove_2_Integer_Integer(a1, a2)
    ENDIF
    RETURN ::mouseMove_2_int_int(a1, a2)


