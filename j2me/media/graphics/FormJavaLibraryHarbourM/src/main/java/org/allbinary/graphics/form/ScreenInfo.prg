// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScreenInfo INHERIT JObject
   VAR f_SMALL_WIDTH INIT 0
   VAR f_SMALL_HEIGHT INIT 0
   VAR f_MEDIUM_WIDTH INIT 0
   VAR f_MEDIUM_HEIGHT INIT 0
   METHOD initFields_ScreenInfo()
   METHOD jinit_ScreenInfo_0()
ENDCLASS

CREATE CLASS ScreenInfo_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScreenInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenInfo_jstatics
    ::f_instance := ScreenInfo():jinit_ScreenInfo_0()
   RETURN Self

METHOD initFields_ScreenInfo() CLASS ScreenInfo
   ScreenInfo_jcls()
    ::f_SMALL_WIDTH := 320
    ::f_SMALL_HEIGHT := 240
    ::f_MEDIUM_WIDTH := 800
    ::f_MEDIUM_HEIGHT := 600
   RETURN Self

METHOD jinit_ScreenInfo_0() CLASS ScreenInfo
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenInfo()
   RETURN Self

    
METHOD getInstance_0() CLASS ScreenInfo_jstatics
        RETURN ScreenInfo_jcls():f_instance



