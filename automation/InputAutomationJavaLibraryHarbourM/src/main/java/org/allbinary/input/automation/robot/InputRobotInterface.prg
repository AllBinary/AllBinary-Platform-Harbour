// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot
#include "hbclass.ch"

CREATE CLASS InputRobotInterface INHERIT JObject
   METHOD jinit_InputRobotInterface_0()
   METHOD getName_0()
   METHOD getHelpSet_0()
   METHOD createScreenCapture_1(l_screenRect)
   METHOD delay_1(l_ms)
   METHOD getAutoDelay_0()
   METHOD getPixelColor_2(l_x, l_y)
   METHOD isAutoWaitForIdle_0()
   METHOD keyPress_1(l_keycode)
   METHOD keyRelease_1(l_keycode)
   METHOD getMousePoint_0()
   METHOD mouseMove_2(l_x, l_y)
   METHOD mousePress_1(l_buttons)
   METHOD mouseRelease_1(l_buttons)
   METHOD mouseWheel_1(l_wheelAmt)
   METHOD setAutoDelay_1(l_ms)
   METHOD setAutoWaitForIdle_1(l_isOn)
   METHOD toString_0()
   METHOD waitForIdle_0()
   METHOD mouseMove_1(l_point)
   METHOD mouseMoveToTarget_1(l_rectangle)
   METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y)
ENDCLASS

CREATE CLASS InputRobotInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputRobotInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputRobotInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputRobotInterface_jstatics
   RETURN Self

METHOD jinit_InputRobotInterface_0() CLASS InputRobotInterface
   RETURN Self

    
METHOD getName_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getHelpSet_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "getHelpSet" ) )
   RETURN NIL

    
METHOD createScreenCapture_1(l_screenRect) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "createScreenCapture" ) )
   RETURN NIL

    
METHOD delay_1(l_ms) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "delay" ) )
   RETURN NIL

    
METHOD getAutoDelay_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "getAutoDelay" ) )
   RETURN NIL

    
METHOD getPixelColor_2(l_x, l_y) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "getPixelColor" ) )
   RETURN NIL

    
METHOD isAutoWaitForIdle_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "isAutoWaitForIdle" ) )
   RETURN NIL

    
METHOD keyPress_1(l_keycode) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "keyPress" ) )
   RETURN NIL

    
METHOD keyRelease_1(l_keycode) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "keyRelease" ) )
   RETURN NIL

    
METHOD getMousePoint_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "getMousePoint" ) )
   RETURN NIL

    
METHOD mouseMove_2(l_x, l_y) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mouseMove" ) )
   RETURN NIL

    
METHOD mousePress_1(l_buttons) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mousePress" ) )
   RETURN NIL

    
METHOD mouseRelease_1(l_buttons) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mouseRelease" ) )
   RETURN NIL

    
METHOD mouseWheel_1(l_wheelAmt) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mouseWheel" ) )
   RETURN NIL

    
METHOD setAutoDelay_1(l_ms) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "setAutoDelay" ) )
   RETURN NIL

    
METHOD setAutoWaitForIdle_1(l_isOn) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "setAutoWaitForIdle" ) )
   RETURN NIL

    
METHOD toString_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL

    
METHOD waitForIdle_0() CLASS InputRobotInterface
   Break( JR_AbstractMethod( "waitForIdle" ) )
   RETURN NIL

    
METHOD mouseMove_1(l_point) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mouseMove" ) )
   RETURN NIL

    
METHOD mouseMoveToTarget_1(l_rectangle) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mouseMoveToTarget" ) )
   RETURN NIL

    
METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y) CLASS InputRobotInterface
   Break( JR_AbstractMethod( "mouseMoveToTarget" ) )
   RETURN NIL



