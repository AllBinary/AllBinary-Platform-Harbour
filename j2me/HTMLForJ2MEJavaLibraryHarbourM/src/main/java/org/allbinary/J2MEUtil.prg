// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS J2MEUtil INHERIT JObject
   METHOD initFields_J2MEUtil()
   METHOD jinit_J2MEUtil_0()
ENDCLASS

CREATE CLASS J2MEUtil_jstatics
   METHOD jclinit()
   METHOD isJ2ME_0()
   METHOD isJ2SE_0()
   METHOD isHTML_0()
ENDCLASS

FUNCTION J2MEUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2MEUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2MEUtil_jstatics
   RETURN Self

METHOD initFields_J2MEUtil() CLASS J2MEUtil
   J2MEUtil_jcls()
   RETURN Self

    
METHOD jinit_J2MEUtil_0() CLASS J2MEUtil
   ::JObject:jinit_JObject_0()
   ::initFields_J2MEUtil()
   RETURN Self

    
METHOD isJ2ME_0() CLASS J2MEUtil_jstatics
        RETURN .F.

    
METHOD isJ2SE_0() CLASS J2MEUtil_jstatics
        RETURN .F.

    
METHOD isHTML_0() CLASS J2MEUtil_jstatics
        RETURN .T.



