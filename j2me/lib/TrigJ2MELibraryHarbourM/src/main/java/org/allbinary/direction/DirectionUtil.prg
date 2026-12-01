// Generated Code Do Not Modify
// package org.allbinary.direction
#include "hbclass.ch"

CREATE CLASS DirectionUtil INHERIT JObject
   VAR f_directionArray
   VAR f_directionArray2
   METHOD initFields_DirectionUtil()
   METHOD jinit_DirectionUtil_0()
   METHOD getAngle_1(l_direction)
   METHOD getFrameAngle_1(l_direction)
ENDCLASS

CREATE CLASS DirectionUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DirectionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectionUtil_jstatics
    ::f_instance := DirectionUtil():jinit_DirectionUtil_0()
   RETURN Self

METHOD initFields_DirectionUtil() CLASS DirectionUtil
   DirectionUtil_jcls()
    ::f_directionArray := JR_NewArray( 10, NIL )
    ::f_directionArray2 := JR_NewArray( 10, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS DirectionUtil_jstatics
        RETURN DirectionUtil_jcls():f_instance

    
METHOD jinit_DirectionUtil_0() CLASS DirectionUtil
   LOCAL l_angleFactory, l_directionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DirectionUtil()
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        Self:f_directionArray[ l_directionFactory:f_LEFT:getValue_0() + 1 ] := l_angleFactory:f_LEFT
        Self:f_directionArray[ l_directionFactory:f_RIGHT:getValue_0() + 1 ] := l_angleFactory:f_RIGHT
        Self:f_directionArray[ l_directionFactory:f_UP:getValue_0() + 1 ] := l_angleFactory:f_UP
        Self:f_directionArray[ l_directionFactory:f_DOWN:getValue_0() + 1 ] := l_angleFactory:f_DOWN
        Self:f_directionArray2[ l_directionFactory:f_LEFT:getValue_0() + 1 ] := l_angleFactory:f_LEFT
        Self:f_directionArray2[ l_directionFactory:f_RIGHT:getValue_0() + 1 ] := l_angleFactory:f_RIGHT
        Self:f_directionArray2[ l_directionFactory:f_UP:getValue_0() + 1 ] := l_angleFactory:f_UP
        Self:f_directionArray2[ l_directionFactory:f_DOWN:getValue_0() + 1 ] := l_angleFactory:f_DOWN
   RETURN Self

    
METHOD getAngle_1(l_direction) CLASS DirectionUtil
        RETURN Self:f_directionArray2[ l_direction:getValue_0() + 1 ]

    
METHOD getFrameAngle_1(l_direction) CLASS DirectionUtil
        RETURN Self:f_directionArray[ l_direction:getValue_0() + 1 ]



