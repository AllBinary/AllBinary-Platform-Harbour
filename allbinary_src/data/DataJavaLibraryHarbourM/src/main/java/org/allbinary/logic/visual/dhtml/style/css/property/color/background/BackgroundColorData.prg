// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property.color.background
#include "hbclass.ch"

CREATE CLASS BackgroundColorData INHERIT JObject
   VAR f_VALUE
   METHOD initFields_BackgroundColorData()
   METHOD jinit_BackgroundColorData_0()
ENDCLASS

CREATE CLASS BackgroundColorData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BackgroundColorData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BackgroundColorData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BackgroundColorData_jstatics
    ::f_instance := BackgroundColorData():jinit_BackgroundColorData_0()
   RETURN Self

METHOD initFields_BackgroundColorData() CLASS BackgroundColorData
   BackgroundColorData_jcls()
    ::f_VALUE := e"background-color"
   RETURN Self

    
METHOD getInstance_0() CLASS BackgroundColorData_jstatics
        RETURN BackgroundColorData_jcls():f_instance

    
METHOD jinit_BackgroundColorData_0() CLASS BackgroundColorData
   ::JObject:jinit_JObject_0()
   ::initFields_BackgroundColorData()
   RETURN Self



