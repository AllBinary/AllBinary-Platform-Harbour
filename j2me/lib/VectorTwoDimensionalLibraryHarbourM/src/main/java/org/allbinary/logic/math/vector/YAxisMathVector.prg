// Generated Code Do Not Modify
// package org.allbinary.logic.math.vector
#include "hbclass.ch"

CREATE CLASS YAxisMathVector INHERIT MathVector
   METHOD initFields_YAxisMathVector()
   METHOD jinit_YAxisMathVector_2(l_magnitudeBasicDecimal, l_direction)
   METHOD getResult_0()
   METHOD calculate_0()
ENDCLASS

CREATE CLASS YAxisMathVector_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION YAxisMathVector_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := YAxisMathVector_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS YAxisMathVector_jstatics
   RETURN Self

METHOD initFields_YAxisMathVector() CLASS YAxisMathVector
   YAxisMathVector_jcls()
   RETURN Self

    
METHOD jinit_YAxisMathVector_2(l_magnitudeBasicDecimal, l_direction) CLASS YAxisMathVector
        ::MathVector:jinit_MathVector_2( l_magnitudeBasicDecimal, l_direction )
        ::initFields_YAxisMathVector()
        ::calculate_0()
   RETURN Self

    
METHOD getResult_0() CLASS YAxisMathVector
        RETURN ::f_resultBasicDecimal

    
METHOD calculate_0() CLASS YAxisMathVector
   LOCAL l_result
        l_result := YAxisMathVectorUtil_jcls():calculate_2( ::getMagnitude_0():getUnscaled_0(), ::getDirection_0() )
        Self:f_resultBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( l_result )
    RETURN NIL



