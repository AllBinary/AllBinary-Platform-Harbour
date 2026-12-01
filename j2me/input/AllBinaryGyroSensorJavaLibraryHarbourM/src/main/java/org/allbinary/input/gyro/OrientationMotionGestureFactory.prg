// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS OrientationMotionGestureFactory INHERIT JObject
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_UP
   VAR f_DOWN
   VAR f_ROLL_LEFT
   VAR f_ROLL_RIGHT
   MESSAGE initFields_OrientationMotionGestureFactory METHOD jm1()
   MESSAGE jinit_OrientationMotionGestureFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS OrientationMotionGestureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OrientationMotionGestureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrientationMotionGestureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrientationMotionGestureFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS OrientationMotionGestureFactory
   OrientationMotionGestureFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS OrientationMotionGestureFactory_jstatics
        IF ( JR_Eq( OrientationMotionGestureFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            OrientationMotionGestureFactory_jcls():f_instance := OrientationMotionGestureFactory():jinit_OrientationMotionGestureFactory_0()
        ENDIF
        RETURN OrientationMotionGestureFactory_jcls():f_instance

    
METHOD jm2() CLASS OrientationMotionGestureFactory
   LOCAL l_MAX
   ::JObject:jinit_JObject_0()
   ::initFields_OrientationMotionGestureFactory()
        l_MAX := InputFactory_jcls():getInstance_0():f_MAX
        Self:f_LEFT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 20 ), e"Left Orient" )
        Self:f_RIGHT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 21 ), e"Right Orient" )
        Self:f_UP := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 22 ), e"Up Orient" )
        Self:f_DOWN := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 23 ), e"Down Orient" )
        Self:f_ROLL_LEFT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 24 ), e"Roll Left" )
        Self:f_ROLL_RIGHT := MotionGestureInput():jinit_MotionGestureInput_2( JR_I32( l_MAX - 25 ), e"Roll Right" )
   RETURN Self



