// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture
#include "hbclass.ch"

CREATE CLASS TouchMotionGestureFactory INHERIT JObject
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_UP
   VAR f_DOWN
   VAR f_PRESSED
   VAR f_RELEASED
   VAR f_DIAGONAL_DOWN_RIGHT
   VAR f_DIAGONAL_DOWN_LEFT
   VAR f_DIAGONAL_UP_RIGHT
   VAR f_DIAGONAL_UP_LEFT
   VAR f_SCROLL_UP
   VAR f_SCROLL_DOWN
   VAR f_NO_MOTION
   VAR f_LAST_MOTION
   METHOD initFields_TouchMotionGestureFactory()
   METHOD jinit_TouchMotionGestureFactory_0()
ENDCLASS

CREATE CLASS TouchMotionGestureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchMotionGestureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchMotionGestureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchMotionGestureFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_TouchMotionGestureFactory() CLASS TouchMotionGestureFactory
   TouchMotionGestureFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchMotionGestureFactory_jstatics
        IF ( JR_Eq( TouchMotionGestureFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            TouchMotionGestureFactory_jcls():f_instance := TouchMotionGestureFactory():jinit_TouchMotionGestureFactory_0()
        ENDIF
        RETURN TouchMotionGestureFactory_jcls():f_instance

    
METHOD jinit_TouchMotionGestureFactory_0() CLASS TouchMotionGestureFactory
   LOCAL l_MAX
   ::JObject:jinit_JObject_0()
   ::initFields_TouchMotionGestureFactory()
        l_MAX := InputFactory_jcls():getInstance_0():f_MAX
        Self:f_LEFT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 3 ), e"Left Touch" )
        Self:f_RIGHT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 4 ), e"Right Touch" )
        Self:f_UP := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 5 ), e"Up Touch" )
        Self:f_DOWN := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 6 ), e"Down Touch" )
        Self:f_PRESSED := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 7 ), e"Screen Press" )
        Self:f_RELEASED := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 8 ), e"Released" )
        Self:f_DIAGONAL_DOWN_RIGHT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 9 ), e"Diagonal Dn R" )
        Self:f_DIAGONAL_DOWN_LEFT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 10 ), e"Diagonal Dn L" )
        Self:f_DIAGONAL_UP_RIGHT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 11 ), e"Diagonal Up R" )
        Self:f_DIAGONAL_UP_LEFT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 12 ), e"Diagonal Up L" )
        Self:f_SCROLL_UP := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 13 ), e"Scroll Up" )
        Self:f_SCROLL_DOWN := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 14 ), e"Scroll Down" )
        Self:f_NO_MOTION := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 2 ), e"No Motion" )
        Self:f_LAST_MOTION := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 19 ), e"Last Motion" )
   RETURN Self



