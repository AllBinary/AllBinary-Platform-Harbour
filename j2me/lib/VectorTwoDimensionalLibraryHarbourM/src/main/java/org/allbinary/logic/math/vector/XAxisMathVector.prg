// Generated Code Do Not Modify
// package org.allbinary.logic.math.vector
#include "hbclass.ch"

CREATE CLASS XAxisMathVector INHERIT MathVector
   METHOD initFields_XAxisMathVector()
   METHOD jinit_XAxisMathVector_2(l_magnitudeBasicDecimal, l_direction)
   METHOD calculate_0()
ENDCLASS

CREATE CLASS XAxisMathVector_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XAxisMathVector_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XAxisMathVector_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XAxisMathVector_jstatics
   RETURN Self

METHOD initFields_XAxisMathVector() CLASS XAxisMathVector
   XAxisMathVector_jcls()
   RETURN Self

    
METHOD jinit_XAxisMathVector_2(l_magnitudeBasicDecimal, l_direction) CLASS XAxisMathVector
        ::MathVector:jinit_MathVector_2( l_magnitudeBasicDecimal, l_direction )
        ::initFields_XAxisMathVector()
        ::calculate_0()
   RETURN Self

    
METHOD calculate_0() CLASS XAxisMathVector
   LOCAL l_result
        l_result := YAxisMathVectorUtil_jcls():calculate_2( ::getMagnitude_0():getUnscaled_0(), ::getDirection_0() )
        Self:f_resultBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( l_result )
    RETURN NIL



