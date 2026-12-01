// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AvianUtil INHERIT JObject
   METHOD initFields_AvianUtil()
   METHOD jinit_AvianUtil_0()
ENDCLASS

CREATE CLASS AvianUtil_jstatics
   METHOD jclinit()
   METHOD isAvian_0()
ENDCLASS

FUNCTION AvianUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AvianUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AvianUtil_jstatics
   RETURN Self

METHOD initFields_AvianUtil() CLASS AvianUtil
   AvianUtil_jcls()
   RETURN Self

METHOD jinit_AvianUtil_0() CLASS AvianUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AvianUtil()
   RETURN Self

    
METHOD isAvian_0() CLASS AvianUtil_jstatics
        RETURN .F.



