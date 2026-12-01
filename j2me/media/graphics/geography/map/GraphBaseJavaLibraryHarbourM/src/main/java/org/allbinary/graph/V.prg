// Generated Code Do Not Modify
// package org.allbinary.graph
#include "hbclass.ch"

CREATE CLASS V INHERIT JObject
   METHOD initFields_V()
   METHOD jinit_V_0()
   METHOD getId_0()
ENDCLASS

CREATE CLASS V_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION V_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := V_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS V_jstatics
   RETURN Self

METHOD initFields_V() CLASS V
   V_jcls()
   RETURN Self

METHOD jinit_V_0() CLASS V
   ::JObject:jinit_JObject_0()
   ::initFields_V()
   RETURN Self

    
METHOD getId_0() CLASS V
        RETURN 0



