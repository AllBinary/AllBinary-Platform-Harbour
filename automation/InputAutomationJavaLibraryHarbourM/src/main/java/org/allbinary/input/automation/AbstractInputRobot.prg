// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS AbstractInputRobot INHERIT JObject
   VAR f_logUtil
   VAR f_helpSet
   METHOD initFields_AbstractInputRobot()
   METHOD jinit_AbstractInputRobot_1(l_helpSet)
   METHOD getHelpSet_0()
   METHOD mouseMove_1(l_point)
   METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y)
   METHOD mouseMoveToTarget_1(l_rectangle)
   METHOD mouseMove_2(l_x, l_y)
   METHOD setHelpSet_1(l_helpSet)
ENDCLASS

CREATE CLASS AbstractInputRobot_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbstractInputRobot_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbstractInputRobot_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbstractInputRobot_jstatics
   RETURN Self

METHOD initFields_AbstractInputRobot() CLASS AbstractInputRobot
   AbstractInputRobot_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AbstractInputRobot_1(l_helpSet) CLASS AbstractInputRobot
   ::JObject:jinit_JObject_0()
   ::initFields_AbstractInputRobot()
        ::setHelpSet_1( l_helpSet )
   RETURN Self

    
METHOD getHelpSet_0() CLASS AbstractInputRobot
        RETURN Self:f_helpSet

    
METHOD mouseMove_1(l_point) CLASS AbstractInputRobot
        ::mouseMove_2( l_point:f_x, l_point:f_y )
        Self:f_logUtil:putF_3( ( ( ( e"Moved Mouse To: x: " + JR_Str( l_point:f_x ) ) + e" y: " ) + JR_Str( l_point:f_y ) ), Self, e"moveMouse" )
    RETURN NIL

    
METHOD mouseMoveToTarget_3(l_rectangle, l_x, l_y) CLASS AbstractInputRobot
   LOCAL l_point
        l_point := PointHelper_jcls():getCenterPoint_1( l_rectangle )
        ::mouseMove_2( ( l_point:f_x + l_x ), ( l_point:f_y + l_y ) )
        Self:f_logUtil:putF_3( ( ( ( ( ( e"Moved Mouse To: x: " + JR_Str( l_point:f_x ) ) + e" y: " ) + JR_Str( l_point:f_y ) ) + e" in the middle of: " ) + JR_Str( l_rectangle ) ), Self, e"moveMouseToTarget" )
    RETURN NIL

    
METHOD mouseMoveToTarget_1(l_rectangle) CLASS AbstractInputRobot
        ::mouseMoveToTarget_3( l_rectangle, 0, 0 )
    RETURN NIL

    
METHOD mouseMove_2(l_x, l_y) CLASS AbstractInputRobot
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setHelpSet_1(l_helpSet) CLASS AbstractInputRobot
        Self:f_helpSet := l_helpSet
    RETURN NIL



