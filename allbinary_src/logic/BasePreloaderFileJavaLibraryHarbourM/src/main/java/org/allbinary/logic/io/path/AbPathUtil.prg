// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
#include "hbclass.ch"

CREATE CLASS AbPathUtil INHERIT JObject
   VAR f_NO_ABPATH
   METHOD initFields_AbPathUtil()
   METHOD jinit_AbPathUtil_0()
ENDCLASS

CREATE CLASS AbPathUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbPathUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbPathUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbPathUtil_jstatics
    ::f_instance := AbPathUtil():jinit_AbPathUtil_0()
   RETURN Self

METHOD initFields_AbPathUtil() CLASS AbPathUtil
   AbPathUtil_jcls()
    ::f_NO_ABPATH := AbPath_jcls():createAbPath_0()
   RETURN Self

METHOD jinit_AbPathUtil_0() CLASS AbPathUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AbPathUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AbPathUtil_jstatics
        RETURN AbPathUtil_jcls():f_instance



