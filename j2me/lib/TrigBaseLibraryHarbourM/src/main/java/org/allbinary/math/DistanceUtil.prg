// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS DistanceUtil INHERIT JObject
   VAR f_mathUtil
   METHOD initFields_DistanceUtil()
   METHOD jinit_DistanceUtil_0()
   METHOD getDistance_4(l_x1, l_y1, l_x2, l_y2)
ENDCLASS

CREATE CLASS DistanceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DistanceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DistanceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DistanceUtil_jstatics
    ::f_instance := DistanceUtil():jinit_DistanceUtil_0()
   RETURN Self

METHOD initFields_DistanceUtil() CLASS DistanceUtil
   DistanceUtil_jcls()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_DistanceUtil_0() CLASS DistanceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DistanceUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS DistanceUtil_jstatics
        RETURN DistanceUtil_jcls():f_instance

    
METHOD getDistance_4(l_x1, l_y1, l_x2, l_y2) CLASS DistanceUtil
   LOCAL l_dx, l_dy
        l_dx := JR_I32( l_x1 - l_x2 )
        l_dy := JR_I32( l_y1 - l_y2 )
        RETURN Self:f_mathUtil:sqrt_1( JR_I32( (JR_I32( l_dx * l_dx )) + (JR_I32( l_dy * l_dy )) ) )



