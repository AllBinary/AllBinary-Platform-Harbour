// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AndroidUtil INHERIT JObject
   METHOD initFields_AndroidUtil()
   METHOD jinit_AndroidUtil_0()
ENDCLASS

CREATE CLASS AndroidUtil_jstatics
   METHOD jclinit()
   METHOD isMemoryRestrictive_0()
   METHOD isAndroid_0()
ENDCLASS

FUNCTION AndroidUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidUtil_jstatics
   RETURN Self

METHOD initFields_AndroidUtil() CLASS AndroidUtil
   AndroidUtil_jcls()
   RETURN Self

    
METHOD jinit_AndroidUtil_0() CLASS AndroidUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidUtil()
   RETURN Self

    
METHOD isMemoryRestrictive_0() CLASS AndroidUtil_jstatics
        RETURN .F.

    
METHOD isAndroid_0() CLASS AndroidUtil_jstatics
        RETURN .F.



