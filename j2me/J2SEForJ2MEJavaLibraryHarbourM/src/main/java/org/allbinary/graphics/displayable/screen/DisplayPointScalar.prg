// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS DisplayPointScalar INHERIT JObject
   METHOD initFields_DisplayPointScalar()
   METHOD jinit_DisplayPointScalar_0()
   METHOD processX_1(l_value)
   METHOD processY_1(l_value)
   METHOD process_1(l_point)
ENDCLASS

CREATE CLASS DisplayPointScalar_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DisplayPointScalar_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayPointScalar_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayPointScalar_jstatics
    ::f_instance := DisplayPointScalar():jinit_DisplayPointScalar_0()
   RETURN Self

METHOD initFields_DisplayPointScalar() CLASS DisplayPointScalar
   DisplayPointScalar_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS DisplayPointScalar_jstatics
        RETURN DisplayPointScalar_jcls():f_instance

    
METHOD jinit_DisplayPointScalar_0() CLASS DisplayPointScalar
   ::JObject:jinit_JObject_0()
   ::initFields_DisplayPointScalar()
   RETURN Self

    
METHOD processX_1(l_value) CLASS DisplayPointScalar
        RETURN l_value

    
METHOD processY_1(l_value) CLASS DisplayPointScalar
        RETURN l_value

    
METHOD process_1(l_point) CLASS DisplayPointScalar
        RETURN l_point



