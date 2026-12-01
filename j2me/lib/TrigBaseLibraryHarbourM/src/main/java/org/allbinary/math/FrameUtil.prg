// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS FrameUtil INHERIT JObject
   METHOD initFields_FrameUtil()
   METHOD jinit_FrameUtil_0()
   METHOD getFrameForAngle_2(l_angle, l_angleIncrement)
   METHOD getFrameAngle_2(l_frame, l_angleIncrement)
   METHOD adjustAngleToFrameAngle_1(l_currentAngle)
ENDCLASS

CREATE CLASS FrameUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FrameUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FrameUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FrameUtil_jstatics
    ::f_instance := FrameUtil():jinit_FrameUtil_0()
   RETURN Self

METHOD initFields_FrameUtil() CLASS FrameUtil
   FrameUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS FrameUtil_jstatics
        RETURN FrameUtil_jcls():f_instance

    
METHOD jinit_FrameUtil_0() CLASS FrameUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FrameUtil()
   RETURN Self

    
METHOD getFrameForAngle_2(l_angle, l_angleIncrement) CLASS FrameUtil
        RETURN JR_IDiv( ::adjustAngleToFrameAngle_1( l_angle ), l_angleIncrement )

    
METHOD getFrameAngle_2(l_frame, l_angleIncrement) CLASS FrameUtil
   LOCAL l_frameAngle
        l_frameAngle := JR_I32( JR_I32( l_angleIncrement * l_frame ) - 90 )
        RETURN ::adjustAngleToFrameAngle_1( l_frameAngle )

    
METHOD adjustAngleToFrameAngle_1(l_currentAngle) CLASS FrameUtil
   LOCAL l_angleFactory
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        IF ( l_currentAngle > 359 )
            l_currentAngle := (JR_I32( l_currentAngle - l_angleFactory:f_TOTAL_ANGLE ))
            DO WHILE ( l_currentAngle > 359 )
                l_currentAngle := (JR_I32( l_currentAngle - l_angleFactory:f_TOTAL_ANGLE ))
            ENDDO
        ENDIF
        IF ( l_currentAngle < 0 )
            l_currentAngle := (JR_I32( l_currentAngle + l_angleFactory:f_TOTAL_ANGLE ))
            DO WHILE ( l_currentAngle < 0 )
                l_currentAngle := (JR_I32( l_currentAngle + l_angleFactory:f_TOTAL_ANGLE ))
            ENDDO
        ENDIF
        RETURN l_currentAngle



