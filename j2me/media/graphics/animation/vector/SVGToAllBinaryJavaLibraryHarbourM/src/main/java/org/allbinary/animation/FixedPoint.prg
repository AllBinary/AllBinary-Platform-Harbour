// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS FixedPoint INHERIT JObject
   VAR f_ONE INIT 0
   METHOD initFields_FixedPoint()
   METHOD jinit_FixedPoint_0()
   METHOD toFixed_1_double(l_val)
   METHOD toFixed_1_float(l_val)
   METHOD mul_2(l_a, l_b)
   METHOD div_2(l_a, l_b)
   METHOD toInt_1(l_fixed)
   METHOD toFixed_1(a1)
ENDCLASS

CREATE CLASS FixedPoint_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FixedPoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FixedPoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FixedPoint_jstatics
    ::f_instance := FixedPoint():jinit_FixedPoint_0()
   RETURN Self

METHOD initFields_FixedPoint() CLASS FixedPoint
   FixedPoint_jcls()
    ::f_ONE := JR_I32( hb_bitShift( 1, hb_bitAnd( 16, 31 ) ) )
   RETURN Self

METHOD jinit_FixedPoint_0() CLASS FixedPoint
   ::JObject:jinit_JObject_0()
   ::initFields_FixedPoint()
   RETURN Self

    
METHOD getInstance_0() CLASS FixedPoint_jstatics
        RETURN FixedPoint_jcls():f_instance

    
METHOD toFixed_1_double(l_val) CLASS FixedPoint
        RETURN JR_D2I( (( l_val * 65536.0 )) )

    
METHOD toFixed_1_float(l_val) CLASS FixedPoint
        RETURN JR_D2I( (JR_F32( l_val * JR_F32( 65536.0 ) )) )

    
METHOD mul_2(l_a, l_b) CLASS FixedPoint
        RETURN JR_I32( (hb_bitShift( (JR_I64( l_a * l_b )), - hb_bitAnd( 16, 63 ) )) )

    
METHOD div_2(l_a, l_b) CLASS FixedPoint
        RETURN JR_I32( (JR_LDiv( (hb_bitShift( (l_a), hb_bitAnd( 16, 63 ) )), l_b )) )

    
METHOD toInt_1(l_fixed) CLASS FixedPoint
        RETURN hb_bitShift( l_fixed, - hb_bitAnd( 16, 31 ) )


METHOD toFixed_1(a1) CLASS FixedPoint
    IF JR_IsNum(a1)
        RETURN ::toFixed_1_double(a1)
    ENDIF
    IF JR_IsNum(a1)
        RETURN ::toFixed_1_float(a1)
    ENDIF
    RETURN ::toFixed_1_double(a1)


