// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS MathUtil INHERIT JObject
   VAR f_ACCURACY INIT 0
   METHOD initFields_MathUtil()
   METHOD jinit_MathUtil_0()
   METHOD getTotalDigits_1(l_digits)
   METHOD sqrt_1(l_value)
   METHOD sqrtd_1(l_x)
   METHOD abs_1(l_value)
   METHOD abslong_1(l_value)
   METHOD min_2(l_value, l_value2)
   METHOD max_2(l_value, l_value2)
ENDCLASS

CREATE CLASS MathUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MathUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MathUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MathUtil_jstatics
    ::f_instance := MathUtil():jinit_MathUtil_0()
   RETURN Self

METHOD initFields_MathUtil() CLASS MathUtil
   MathUtil_jcls()
    ::f_ACCURACY := 100
   RETURN Self

METHOD jinit_MathUtil_0() CLASS MathUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MathUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS MathUtil_jstatics
        RETURN MathUtil_jcls():f_instance

    
METHOD getTotalDigits_1(l_digits) CLASS MathUtil
   LOCAL l_total
        l_total := 0
        DO WHILE ( l_digits > 0 )
            l_digits := JR_IDiv( l_digits, 10 )
            l_total++
        ENDDO
        RETURN l_total

    
METHOD sqrt_1(l_value) CLASS MathUtil
   LOCAL l_accumulated, l_result, jvdoN66102
        IF ( l_value <= 1 )
            RETURN l_value
        ENDIF
        l_accumulated := hb_bitShift( l_value, - hb_bitAnd( 1, 31 ) )
        l_result := hb_bitShift( (JR_I32( l_accumulated + (JR_IDiv( l_value, l_accumulated )) )), - hb_bitAnd( 1, 31 ) )
        jvdoN66102 := .T.
        DO WHILE jvdoN66102 .OR. ( ( l_accumulated > l_result ) )
            jvdoN66102 := .F.
            l_accumulated := l_result
            l_result := hb_bitShift( (JR_I32( l_accumulated + (JR_IDiv( l_value, l_accumulated )) )), - hb_bitAnd( 1, 31 ) )
        ENDDO
        RETURN l_accumulated

    
METHOD sqrtd_1(l_x) CLASS MathUtil
   LOCAL l_result, l_index, jvforN66459
        IF ( l_x == 0 )
            RETURN JR_D( JR_F32( 0.0 ) )
        ENDIF
        IF ( l_x < 0 )
            RETURN JR_D( ( - ( JR_F32( 1.0 ) ) ) )
        ENDIF
        l_result := JR_D( l_x )
        l_index := 0
        jvforN66459 := .T.
        DO WHILE IIF( jvforN66459, ( jvforN66459 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_ACCURACY ) )
            l_result := JR_FDiv( (( l_result + (JR_FDiv( JR_D( l_x ), l_result )) )), 2.0 )
        ENDDO
        RETURN l_result

    
METHOD abs_1(l_value) CLASS MathUtil
        RETURN IIF( (( l_value < 0 )), JR_I32( - ( l_value ) ), l_value )

    
METHOD abslong_1(l_value) CLASS MathUtil
        RETURN IIF( (( l_value < 0 )), ( - ( l_value ) ), l_value )

    
METHOD min_2(l_value, l_value2) CLASS MathUtil
        RETURN IIF( (( l_value <= l_value2 )), l_value, l_value2 )

    
METHOD max_2(l_value, l_value2) CLASS MathUtil
        RETURN IIF( (( l_value >= l_value2 )), l_value, l_value2 )



