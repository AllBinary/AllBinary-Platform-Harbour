// Generated Code Do Not Modify
// package org.allbinary.init
#include "hbclass.ch"

CREATE CLASS NoLicense INHERIT JObject
   METHOD initFields_NoLicense()
   METHOD jinit_NoLicense_0()
ENDCLASS

CREATE CLASS NoLicense_jstatics
   METHOD jclinit()
   METHOD init_2(l_classLoader, l_pathString)
ENDCLASS

FUNCTION NoLicense_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoLicense_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoLicense_jstatics
   RETURN Self

METHOD initFields_NoLicense() CLASS NoLicense
   NoLicense_jcls()
   RETURN Self

    
METHOD jinit_NoLicense_0() CLASS NoLicense
   ::JObject:jinit_JObject_0()
   ::initFields_NoLicense()
   RETURN Self

    
METHOD init_2(l_classLoader, l_pathString) CLASS NoLicense_jstatics
        Globals_jcls():init_2( l_classLoader, l_pathString )
    RETURN NIL



