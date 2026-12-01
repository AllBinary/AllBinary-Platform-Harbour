// Generated Code Do Not Modify
// package org.allbinary.game.ai.path
#include "hbclass.ch"

CREATE CLASS BasicDirectionAIHelper INHERIT JObject
   VAR f_name
   VAR f_angleInfo
   METHOD initFields_BasicDirectionAIHelper()
   METHOD jinit_BasicDirectionAIHelper_2(l_name, l_angleInfo)
   METHOD turnAI_1(l_frame)
   METHOD getAIKeyPressed_1(l_frame)
   METHOD getAIKeyPressedFromDirection_1(l_geographicMapDirectionData)
   METHOD getAngleInfoP_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS BasicDirectionAIHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicDirectionAIHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicDirectionAIHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicDirectionAIHelper_jstatics
   RETURN Self

METHOD initFields_BasicDirectionAIHelper() CLASS BasicDirectionAIHelper
   BasicDirectionAIHelper_jcls()
   RETURN Self

    
METHOD jinit_BasicDirectionAIHelper_2(l_name, l_angleInfo) CLASS BasicDirectionAIHelper
   ::JObject:jinit_JObject_0()
   ::initFields_BasicDirectionAIHelper()
        Self:f_name := l_name
        Self:f_angleInfo := l_angleInfo
   RETURN Self

    
METHOD turnAI_1(l_frame) CLASS BasicDirectionAIHelper
   LOCAL l_keyDirection, l_directionAngle, l_angle, l_degrees
        l_keyDirection := JR_I32( - ( 1 ) )
        l_directionAngle := Self:f_angleInfo:getAngleIncrementInfo_0():getFrameAngle_1( l_frame )
        l_angle := Self:f_angleInfo:getAngle_0()
        l_degrees := Math_jcls():abs_1( JR_I32( l_directionAngle - l_angle ) )
        IF ( l_degrees < 180 )
            IF ( l_angle > l_directionAngle )
                l_keyDirection := Canvas_jcls():f_LEFT
            ELSEIF ( l_angle < l_directionAngle )
                l_keyDirection := Canvas_jcls():f_RIGHT
            ENDIF
        ELSE
            IF ( l_angle > l_directionAngle )
                l_keyDirection := Canvas_jcls():f_RIGHT
            ELSEIF ( l_angle < l_directionAngle )
                l_keyDirection := Canvas_jcls():f_LEFT
            ENDIF
        ENDIF
        RETURN l_keyDirection

    
METHOD getAIKeyPressed_1(l_frame) CLASS BasicDirectionAIHelper
   LOCAL l_angle
        l_angle := JR_I16( Self:f_angleInfo:getAngleIncrementInfo_0():getFrameAngle_1( l_frame:intValue_0() ) )
        IF ( Self:f_angleInfo:getAngle_0() != l_angle )
            RETURN ::turnAI_1( l_frame:intValue_0() )
        ELSE
            RETURN Canvas_jcls():f_UP
        ENDIF
    RETURN NIL

    
METHOD getAIKeyPressedFromDirection_1(l_geographicMapDirectionData) CLASS BasicDirectionAIHelper
   LOCAL l_keyDirection, l_angleIncrementInfo, l_directionFactory
        l_keyDirection := JR_I32( - ( 1 ) )
        l_angleIncrementInfo := Self:f_angleInfo:getAngleIncrementInfo_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_geographicMapDirectionData, l_directionFactory:f_DOWN ) )
            l_keyDirection := ::getAIKeyPressed_1( l_angleIncrementInfo:f_DOWN_FRAME )
        ELSEIF ( JR_Eq( l_geographicMapDirectionData, l_directionFactory:f_UP ) )
            l_keyDirection := ::getAIKeyPressed_1( l_angleIncrementInfo:f_UP_FRAME )
        ELSEIF ( JR_Eq( l_geographicMapDirectionData, l_directionFactory:f_LEFT ) )
            l_keyDirection := ::getAIKeyPressed_1( l_angleIncrementInfo:f_LEFT_FRAME )
        ELSEIF ( JR_Eq( l_geographicMapDirectionData, l_directionFactory:f_RIGHT ) )
            l_keyDirection := ::getAIKeyPressed_1( l_angleIncrementInfo:f_RIGHT_FRAME )
        ENDIF
        RETURN l_keyDirection

    
METHOD getAngleInfoP_0() CLASS BasicDirectionAIHelper
        RETURN Self:f_angleInfo

    
METHOD getName_0() CLASS BasicDirectionAIHelper
        RETURN Self:f_name



