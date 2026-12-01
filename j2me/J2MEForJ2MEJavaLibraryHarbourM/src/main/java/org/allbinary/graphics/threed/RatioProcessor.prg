// Generated Code Do Not Modify
// package org.allbinary.graphics.threed
#include "hbclass.ch"

CREATE CLASS RatioProcessor INHERIT JObject
   METHOD initFields_RatioProcessor()
   METHOD jinit_RatioProcessor_0()
   METHOD setCustom_3(l_width, l_height, l_ratio)
ENDCLASS

CREATE CLASS RatioProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RatioProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RatioProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RatioProcessor_jstatics
   RETURN Self

METHOD initFields_RatioProcessor() CLASS RatioProcessor
   RatioProcessor_jcls()
   RETURN Self

METHOD jinit_RatioProcessor_0() CLASS RatioProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_RatioProcessor()
   RETURN Self

    
METHOD setCustom_3(l_width, l_height, l_ratio) CLASS RatioProcessor
    RETURN NIL



