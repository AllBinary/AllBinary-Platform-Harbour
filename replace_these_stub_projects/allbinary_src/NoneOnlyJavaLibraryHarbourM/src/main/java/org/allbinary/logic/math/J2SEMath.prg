// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS J2SEMath INHERIT JObject
   METHOD initFields_J2SEMath()
   METHOD jinit_J2SEMath_0()
   METHOD round_1(l_value)
   METHOD abs_1(l_value)
   METHOD absdouble_1(l_value)
ENDCLASS

CREATE CLASS J2SEMath_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION J2SEMath_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2SEMath_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2SEMath_jstatics
    ::f_instance := J2SEMath():jinit_J2SEMath_0()
   RETURN Self

METHOD initFields_J2SEMath() CLASS J2SEMath
   J2SEMath_jcls()
   RETURN Self

METHOD jinit_J2SEMath_0() CLASS J2SEMath
   ::JObject:jinit_JObject_0()
   ::initFields_J2SEMath()
   RETURN Self

    
METHOD getInstance_0() CLASS J2SEMath_jstatics
        RETURN J2SEMath_jcls():f_instance

    
METHOD round_1(l_value) CLASS J2SEMath
        RETURN Math_jcls():round_1( l_value )

    
METHOD abs_1(l_value) CLASS J2SEMath
        RETURN IIF( (( l_value < 0.0 )), ( - ( l_value ) ), l_value )

    
METHOD absdouble_1(l_value) CLASS J2SEMath
        RETURN IIF( (( l_value < 0.0 )), ( - ( l_value ) ), l_value )



