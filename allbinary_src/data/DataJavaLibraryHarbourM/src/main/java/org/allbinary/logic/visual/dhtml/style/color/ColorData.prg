// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.color
#include "hbclass.ch"

CREATE CLASS ColorData INHERIT JObject
   VAR f_NAME
   METHOD initFields_ColorData()
   METHOD jinit_ColorData_0()
ENDCLASS

CREATE CLASS ColorData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorData_jstatics
    ::f_instance := ColorData():jinit_ColorData_0()
   RETURN Self

METHOD initFields_ColorData() CLASS ColorData
   ColorData_jcls()
    ::f_NAME := e"COLOR_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS ColorData_jstatics
        RETURN ColorData_jcls():f_instance

    
METHOD jinit_ColorData_0() CLASS ColorData
   ::JObject:jinit_JObject_0()
   ::initFields_ColorData()
   RETURN Self



