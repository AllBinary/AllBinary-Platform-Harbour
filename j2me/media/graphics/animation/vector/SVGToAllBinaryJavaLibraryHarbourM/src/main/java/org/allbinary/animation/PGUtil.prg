// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS PGUtil INHERIT JObject
   METHOD initFields_PGUtil()
   METHOD jinit_PGUtil_0()
   METHOD flattenCubicBezier_12(l_x0, l_y0, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints)
ENDCLASS

CREATE CLASS PGUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PGUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PGUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PGUtil_jstatics
    ::f_instance := PGUtil():jinit_PGUtil_0()
   RETURN Self

METHOD initFields_PGUtil() CLASS PGUtil
   PGUtil_jcls()
   RETURN Self

METHOD jinit_PGUtil_0() CLASS PGUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PGUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PGUtil_jstatics
        RETURN PGUtil_jcls():f_instance

    
METHOD flattenCubicBezier_12(l_x0, l_y0, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints) CLASS PGUtil
   LOCAL l_fixedPoint, l_steps, l_i, jvforN65853, l_t, l_mt, l_mt3, l_mt2t3, l_mtt23, l_t3, l_x, l_y
        l_fixedPoint := FixedPoint_jcls():getInstance_0()
        l_steps := 10
        l_i := 1
        jvforN65853 := .T.
        DO WHILE IIF( jvforN65853, ( jvforN65853 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i <= l_steps ) )
            l_t := l_fixedPoint:div_2( l_fixedPoint:toFixed_1( JR_D( l_i ) ), l_fixedPoint:toFixed_1( l_steps ) )
            l_mt := JR_I32( l_fixedPoint:f_ONE - l_t )
            l_mt3 := l_fixedPoint:mul_2( l_fixedPoint:mul_2( l_mt, l_mt ), l_mt )
            l_mt2t3 := JR_I32( 3 * l_fixedPoint:mul_2( l_fixedPoint:mul_2( l_mt, l_mt ), l_t ) )
            l_mtt23 := JR_I32( 3 * l_fixedPoint:mul_2( l_fixedPoint:mul_2( l_mt, l_t ), l_t ) )
            l_t3 := l_fixedPoint:mul_2( l_fixedPoint:mul_2( l_t, l_t ), l_t )
            l_x := JR_I32( JR_I32( JR_I32( l_fixedPoint:mul_2( l_mt3, l_x0 ) + l_fixedPoint:mul_2( l_mt2t3, l_x1 ) ) + l_fixedPoint:mul_2( l_mtt23, l_x2 ) ) + l_fixedPoint:mul_2( l_t3, l_x3 ) )
            l_y := JR_I32( JR_I32( JR_I32( l_fixedPoint:mul_2( l_mt3, l_y0 ) + l_fixedPoint:mul_2( l_mt2t3, l_y1 ) ) + l_fixedPoint:mul_2( l_mtt23, l_y2 ) ) + l_fixedPoint:mul_2( l_t3, l_y3 ) )
            IF ( l_count[ 1 ] < l_maxPoints )
                l_outX[ l_count[ 1 ] + 1 ] := l_x
                l_outY[ l_count[ 1 ] + 1 ] := l_y
                l_count[ 1 ]++
            ENDIF
        ENDDO
    RETURN NIL



