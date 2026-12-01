// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture
#include "hbclass.ch"

CREATE CLASS TrackballMotionGestureFactory INHERIT JObject
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_UP
   VAR f_DOWN
   MESSAGE initFields_TrackballMotionGestureFactory METHOD jm1()
   MESSAGE jinit_TrackballMotionGestureFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS TrackballMotionGestureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrackballMotionGestureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackballMotionGestureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackballMotionGestureFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS TrackballMotionGestureFactory
   TrackballMotionGestureFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TrackballMotionGestureFactory_jstatics
        IF ( JR_Eq( TrackballMotionGestureFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            TrackballMotionGestureFactory_jcls():f_instance := TrackballMotionGestureFactory():jinit_TrackballMotionGestureFactory_0()
        ENDIF
        RETURN TrackballMotionGestureFactory_jcls():f_instance

    
METHOD jm2() CLASS TrackballMotionGestureFactory
   LOCAL l_MAX
   ::JObject:jinit_JObject_0()
   ::initFields_TrackballMotionGestureFactory()
        l_MAX := InputFactory_jcls():getInstance_0():f_MAX
        Self:f_LEFT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 26 ), e"L Trackball" )
        Self:f_RIGHT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 27 ), e"R Trackball" )
        Self:f_UP := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 28 ), e"Up Trackball" )
        Self:f_DOWN := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 29 ), e"D Trackball" )
   RETURN Self



