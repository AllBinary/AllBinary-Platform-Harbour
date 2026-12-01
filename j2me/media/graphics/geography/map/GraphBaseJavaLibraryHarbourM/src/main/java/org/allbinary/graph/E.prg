// Generated Code Do Not Modify
// package org.allbinary.graph
#include "hbclass.ch"

CREATE CLASS E INHERIT JObject
   METHOD initFields_E()
   METHOD jinit_E_0()
   METHOD newInstance_0()
ENDCLASS

CREATE CLASS E_jstatics
   VAR f_e
   METHOD jclinit()
ENDCLASS

FUNCTION E_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := E_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS E_jstatics
    ::f_e := E():jinit_E_0()
   RETURN Self

METHOD initFields_E() CLASS E
   E_jcls()
   RETURN Self

METHOD jinit_E_0() CLASS E
   ::JObject:jinit_JObject_0()
   ::initFields_E()
   RETURN Self

    
METHOD newInstance_0() CLASS E
        RETURN E_jcls():f_e



