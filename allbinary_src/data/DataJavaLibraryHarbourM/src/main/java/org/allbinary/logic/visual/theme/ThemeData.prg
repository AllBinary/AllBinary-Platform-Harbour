// Generated Code Do Not Modify
// package org.allbinary.logic.visual.theme
#include "hbclass.ch"

CREATE CLASS ThemeData INHERIT JObject
   VAR f_NAME
   VAR f_PATH
   VAR f_PREVIEW_IMAGE_NAME
   VAR f_PREVIEW_IMAGE_PATH
   METHOD initFields_ThemeData()
   METHOD jinit_ThemeData_0()
ENDCLASS

CREATE CLASS ThemeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThemeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemeData_jstatics
    ::f_instance := ThemeData():jinit_ThemeData_0()
   RETURN Self

METHOD initFields_ThemeData() CLASS ThemeData
   ThemeData_jcls()
    ::f_NAME := e"THEME_NAME"
    ::f_PATH := e"THEME_PATH"
    ::f_PREVIEW_IMAGE_NAME := e"THEME_PREVIEW_IMAGE_NAME"
    ::f_PREVIEW_IMAGE_PATH := e"THEME_PREVIEW_IMAGE_PATH"
   RETURN Self

    
METHOD getInstance_0() CLASS ThemeData_jstatics
        RETURN ThemeData_jcls():f_instance

    
METHOD jinit_ThemeData_0() CLASS ThemeData
   ::JObject:jinit_JObject_0()
   ::initFields_ThemeData()
   RETURN Self



