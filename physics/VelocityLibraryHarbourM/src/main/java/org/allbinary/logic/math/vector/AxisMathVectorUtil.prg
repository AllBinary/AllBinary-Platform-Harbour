// Generated Code Do Not Modify
// package org.allbinary.logic.math.vector
#include "hbclass.ch"

CREATE CLASS AxisMathVectorUtil INHERIT JObject
   VAR f_noDecimalTrigTable
   METHOD initFields_AxisMathVectorUtil()
   METHOD jinit_AxisMathVectorUtil_0()
   METHOD calculateX_2(l_magnitude, l_angle)
   METHOD calculateY_2(l_magnitude, l_angle)
   METHOD calculateZ_2(l_magnitude, l_otherAngle)
ENDCLASS

CREATE CLASS AxisMathVectorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AxisMathVectorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AxisMathVectorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AxisMathVectorUtil_jstatics
    ::f_instance := AxisMathVectorUtil():jinit_AxisMathVectorUtil_0()
   RETURN Self

METHOD initFields_AxisMathVectorUtil() CLASS AxisMathVectorUtil
   AxisMathVectorUtil_jcls()
    ::f_noDecimalTrigTable := NoDecimalTrigTable_jcls():getInstance_0()
   RETURN Self

METHOD jinit_AxisMathVectorUtil_0() CLASS AxisMathVectorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AxisMathVectorUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AxisMathVectorUtil_jstatics
        RETURN AxisMathVectorUtil_jcls():f_instance

    
METHOD calculateX_2(l_magnitude, l_angle) CLASS AxisMathVectorUtil
        RETURN JR_LDiv( JR_I64( l_magnitude * Self:f_noDecimalTrigTable:cos_1( l_angle ) ), 10 )

    
METHOD calculateY_2(l_magnitude, l_angle) CLASS AxisMathVectorUtil
        RETURN JR_LDiv( JR_I64( l_magnitude * Self:f_noDecimalTrigTable:sin_1( l_angle ) ), 10 )

    
METHOD calculateZ_2(l_magnitude, l_otherAngle) CLASS AxisMathVectorUtil
        RETURN JR_LDiv( JR_I64( l_magnitude * Self:f_noDecimalTrigTable:sin_1( l_otherAngle ) ), 10 )



