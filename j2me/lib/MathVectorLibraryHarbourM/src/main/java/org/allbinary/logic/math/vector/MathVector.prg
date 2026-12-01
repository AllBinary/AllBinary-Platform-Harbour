// Generated Code Do Not Modify
// package org.allbinary.logic.math.vector
#include "hbclass.ch"

CREATE CLASS MathVector INHERIT JObject
   VAR f_magnitudeBasicDecimal
   VAR f_direction INIT 0
   VAR f_resultBasicDecimal
   METHOD initFields_MathVector()
   METHOD jifaces()
   METHOD jinit_MathVector_2(l_magnitudeBasicDecimal, l_direction)
   METHOD getMagnitude_0()
   METHOD getDirection_0()
   METHOD getResult_0()
ENDCLASS

CREATE CLASS MathVector_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MathVector_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MathVector_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MathVector_jstatics
   RETURN Self

METHOD initFields_MathVector() CLASS MathVector
   MathVector_jcls()
   RETURN Self

METHOD jifaces() CLASS MathVector
   RETURN " MathVectorInterface " + ::JObject:jifaces()

    
METHOD jinit_MathVector_2(l_magnitudeBasicDecimal, l_direction) CLASS MathVector
   ::JObject:jinit_JObject_0()
   ::initFields_MathVector()
        Self:f_magnitudeBasicDecimal := l_magnitudeBasicDecimal
        Self:f_direction := l_direction
   RETURN Self

    
METHOD getMagnitude_0() CLASS MathVector
        RETURN Self:f_magnitudeBasicDecimal

    
METHOD getDirection_0() CLASS MathVector
        RETURN Self:f_direction

    
METHOD getResult_0() CLASS MathVector
        RETURN Self:f_resultBasicDecimal



