// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorLevel INHERIT JObject
   METHOD initFields_ColorLevel()
   METHOD jinit_ColorLevel_0()
ENDCLASS

CREATE CLASS ColorLevel_jstatics
   VAR f_COLOR_MASK INIT 0x00FFFFFF
   VAR f_MIN INIT 0x44
   VAR f_AVG INIT 0x77
   VAR f_LIGHT INIT 0xAA
   VAR f_HIGH INIT 0xEE
   METHOD jclinit()
ENDCLASS

FUNCTION ColorLevel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorLevel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorLevel_jstatics
   RETURN Self

METHOD initFields_ColorLevel() CLASS ColorLevel
   ColorLevel_jcls()
   RETURN Self

    
METHOD jinit_ColorLevel_0() CLASS ColorLevel
   ::JObject:jinit_JObject_0()
   ::initFields_ColorLevel()
   RETURN Self



