// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS AngleIncrementInfo INHERIT JObject
   VAR f_angleIncrement INIT 0
   VAR f_DOWN_FRAME
   VAR f_UP_FRAME
   VAR f_LEFT_FRAME
   VAR f_RIGHT_FRAME
   VAR f_frameUtil
   METHOD initFields_AngleIncrementInfo()
   METHOD jinit_AngleIncrementInfo_1(l_angleIncrement)
   METHOD getFrameAngle_1(l_frame)
   METHOD getAngleIncrement_0()
   METHOD toString_0()
   METHOD getClosestGeneralDirection_1(l_angle)
ENDCLASS

CREATE CLASS AngleIncrementInfo_jstatics
   VAR f_INCREMENT INIT e"Inc: "
   METHOD jclinit()
ENDCLASS

FUNCTION AngleIncrementInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AngleIncrementInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AngleIncrementInfo_jstatics
   RETURN Self

METHOD initFields_AngleIncrementInfo() CLASS AngleIncrementInfo
   AngleIncrementInfo_jcls()
    ::f_frameUtil := FrameUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AngleIncrementInfo_1(l_angleIncrement) CLASS AngleIncrementInfo
   LOCAL l_angleFactory, l_smallIntegerSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AngleIncrementInfo()
        Self:f_angleIncrement := l_angleIncrement
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        Self:f_DOWN_FRAME := l_smallIntegerSingletonFactory:getAt_1( JR_IDiv( l_angleFactory:f_DOWN:getValue_0(), Self:f_angleIncrement ) )
        Self:f_UP_FRAME := l_smallIntegerSingletonFactory:getAt_1( l_angleFactory:f_UP:getValue_0() )
        Self:f_LEFT_FRAME := l_smallIntegerSingletonFactory:getAt_1( JR_IDiv( l_angleFactory:f_LEFT:getValue_0(), Self:f_angleIncrement ) )
        Self:f_RIGHT_FRAME := l_smallIntegerSingletonFactory:getAt_1( JR_IDiv( l_angleFactory:f_RIGHT:getValue_0(), Self:f_angleIncrement ) )
   RETURN Self

    
METHOD getFrameAngle_1(l_frame) CLASS AngleIncrementInfo
        RETURN Self:f_frameUtil:getFrameAngle_2( l_frame, Self:f_angleIncrement )

    
METHOD getAngleIncrement_0() CLASS AngleIncrementInfo
        RETURN Self:f_angleIncrement

    
METHOD toString_0() CLASS AngleIncrementInfo
        RETURN StringMaker():jinit_StringMaker_0():append_1( AngleIncrementInfo_jcls():f_INCREMENT ):appendshort_1( Self:f_angleIncrement ):toString_0()

    
METHOD getClosestGeneralDirection_1(l_angle) CLASS AngleIncrementInfo
   LOCAL l_closestDirection
        l_closestDirection := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 360 )
        IF ( JR_I32( Self:f_UP_FRAME:intValue_0() - l_angle ) < JR_I32( l_closestDirection:intValue_0() - l_angle ) )
            l_closestDirection := Self:f_UP_FRAME
        ENDIF
        IF ( JR_I32( Self:f_DOWN_FRAME:intValue_0() - l_angle ) < JR_I32( l_closestDirection:intValue_0() - l_angle ) )
            l_closestDirection := Self:f_DOWN_FRAME
        ENDIF
        IF ( JR_I32( Self:f_LEFT_FRAME:intValue_0() - l_angle ) < JR_I32( l_closestDirection:intValue_0() - l_angle ) )
            l_closestDirection := Self:f_LEFT_FRAME
        ENDIF
        IF ( JR_I32( Self:f_RIGHT_FRAME:intValue_0() - l_angle ) < JR_I32( l_closestDirection:intValue_0() - l_angle ) )
            l_closestDirection := Self:f_RIGHT_FRAME
        ENDIF
        RETURN l_closestDirection:intValue_0()



