// Generated Code Do Not Modify
// package org.allbinary.logic.visual.theme
#include "hbclass.ch"

CREATE CLASS ThemesData INHERIT JObject
   VAR f_NAME
   METHOD initFields_ThemesData()
   METHOD jinit_ThemesData_0()
ENDCLASS

CREATE CLASS ThemesData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThemesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemesData_jstatics
    ::f_instance := ThemesData():jinit_ThemesData_0()
   RETURN Self

METHOD initFields_ThemesData() CLASS ThemesData
   ThemesData_jcls()
    ::f_NAME := e"THEMES_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS ThemesData_jstatics
        RETURN ThemesData_jcls():f_instance

    
METHOD jinit_ThemesData_0() CLASS ThemesData
   ::JObject:jinit_JObject_0()
   ::initFields_ThemesData()
   RETURN Self



