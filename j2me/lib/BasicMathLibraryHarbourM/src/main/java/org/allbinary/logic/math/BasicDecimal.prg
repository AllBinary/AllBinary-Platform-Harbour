// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS BasicDecimal INHERIT JObject
   VAR f_units INIT 0
   VAR f_scaled INIT 0
   VAR f_factor INIT 0
   VAR f_factorValue INIT 0
   METHOD initFields_BasicDecimal()
   METHOD jinit_BasicDecimal_1(l_units)
   METHOD setint_1(l_value)
   METHOD setlong_1(l_value)
   METHOD set_1(l_bigDecimal)
   METHOD addint_1(l_value)
   METHOD addlong_1(l_value)
   METHOD add_1(l_bigDecimal)
   METHOD subtractint_1(l_value)
   METHOD subtractlong_1(l_value)
   METHOD subtract_1(l_bigDecimal)
   METHOD multiplyint_1(l_value)
   METHOD multiplylong_1(l_value)
   METHOD multiply_1(l_bigDecimal)
   METHOD divideint_1(l_value)
   METHOD dividelong_1(l_value)
   METHOD divide_1(l_bigDecimal)
   METHOD getUnscaled_0()
   METHOD updateScaled_0()
   METHOD getScaled_0()
   METHOD toString_0()
   METHOD getScaledFactor_0()
   METHOD getScaledFactorValue_0()
ENDCLASS

CREATE CLASS BasicDecimal_jstatics
   VAR f_ZERO_BIGDECIMAL
   METHOD jclinit()
   METHOD createBigDecimal_1(l_bigDecimal)
ENDCLASS

FUNCTION BasicDecimal_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicDecimal_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicDecimal_jstatics
    ::f_ZERO_BIGDECIMAL := BasicDecimal():jinit_BasicDecimal_1( 0 )
   RETURN Self

METHOD initFields_BasicDecimal() CLASS BasicDecimal
   BasicDecimal_jcls()
    ::f_factor := ScaleFactorFactory_jcls():getInstance_0():f_DEFAULT_SCALE_FACTOR
    ::f_factorValue := ScaleFactorFactory_jcls():getInstance_0():f_DEFAULT_SCALE_VALUE
   RETURN Self

    
METHOD createBigDecimal_1(l_bigDecimal) CLASS BasicDecimal_jstatics
        RETURN BasicDecimal():jinit_BasicDecimal_1( l_bigDecimal:getUnscaled_0() )

    
METHOD jinit_BasicDecimal_1(l_units) CLASS BasicDecimal
   ::JObject:jinit_JObject_0()
   ::initFields_BasicDecimal()
        Self:f_units := l_units
        ::updateScaled_0()
   RETURN Self

    
METHOD setint_1(l_value) CLASS BasicDecimal
        Self:f_units := l_value
        ::updateScaled_0()
    RETURN NIL

    
METHOD setlong_1(l_value) CLASS BasicDecimal
        Self:f_units := l_value
        ::updateScaled_0()
    RETURN NIL

    
METHOD set_1(l_bigDecimal) CLASS BasicDecimal
        Self:f_units := l_bigDecimal:getUnscaled_0()
        ::updateScaled_0()
    RETURN NIL

    
METHOD addint_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units + l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD addlong_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units + l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD add_1(l_bigDecimal) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units + l_bigDecimal:getUnscaled_0() )
        ::updateScaled_0()
    RETURN NIL

    
METHOD subtractint_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units - l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD subtractlong_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units - l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD subtract_1(l_bigDecimal) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units - l_bigDecimal:getUnscaled_0() )
        ::updateScaled_0()
    RETURN NIL

    
METHOD multiplyint_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units * l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD multiplylong_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units * l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD multiply_1(l_bigDecimal) CLASS BasicDecimal
        Self:f_units := JR_I64( Self:f_units * l_bigDecimal:getUnscaled_0() )
        ::updateScaled_0()
    RETURN NIL

    
METHOD divideint_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_LDiv( Self:f_units, l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD dividelong_1(l_value) CLASS BasicDecimal
        Self:f_units := JR_LDiv( Self:f_units, l_value )
        ::updateScaled_0()
    RETURN NIL

    
METHOD divide_1(l_bigDecimal) CLASS BasicDecimal
        Self:f_units := JR_LDiv( Self:f_units, l_bigDecimal:getUnscaled_0() )
        ::updateScaled_0()
    RETURN NIL

    
METHOD getUnscaled_0() CLASS BasicDecimal
        RETURN Self:f_units

    
METHOD updateScaled_0() CLASS BasicDecimal
        Self:f_scaled := JR_I32( (JR_LDiv( Self:f_units, Self:f_factorValue )) )
    RETURN NIL

    
METHOD getScaled_0() CLASS BasicDecimal
        RETURN Self:f_scaled

    
METHOD toString_0() CLASS BasicDecimal
        RETURN Long_jcls():toString_1( Self:f_units )

    
METHOD getScaledFactor_0() CLASS BasicDecimal
        RETURN Self:f_factor

    
METHOD getScaledFactorValue_0() CLASS BasicDecimal
        RETURN Self:f_factorValue



