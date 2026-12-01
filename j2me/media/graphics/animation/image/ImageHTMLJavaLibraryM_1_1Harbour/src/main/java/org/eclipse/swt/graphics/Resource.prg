// Generated Code Do Not Modify
// package org.eclipse.swt.graphics
#include "hbclass.ch"

CREATE CLASS Resource INHERIT JObject
   METHOD initFields_Resource()
   METHOD jinit_Resource_0()
   METHOD dispose_0()
   METHOD isDisposed_0()
ENDCLASS

CREATE CLASS Resource_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Resource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Resource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Resource_jstatics
   RETURN Self

METHOD initFields_Resource() CLASS Resource
   Resource_jcls()
   RETURN Self

METHOD jinit_Resource_0() CLASS Resource
   ::JObject:jinit_JObject_0()
   ::initFields_Resource()
   RETURN Self

    
METHOD dispose_0() CLASS Resource
    RETURN NIL

    
METHOD isDisposed_0() CLASS Resource
        RETURN .F.



