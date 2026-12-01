// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css
#include "hbclass.ch"

CREATE CLASS CssElementData INHERIT JObject
   VAR f_NAME
   METHOD initFields_CssElementData()
   METHOD jinit_CssElementData_0()
ENDCLASS

CREATE CLASS CssElementData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CssElementData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssElementData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssElementData_jstatics
    ::f_instance := CssElementData():jinit_CssElementData_0()
   RETURN Self

METHOD initFields_CssElementData() CLASS CssElementData
   CssElementData_jcls()
    ::f_NAME := e"CSS_ELEMENT_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS CssElementData_jstatics
        RETURN CssElementData_jcls():f_instance

    
METHOD jinit_CssElementData_0() CLASS CssElementData
   ::JObject:jinit_JObject_0()
   ::initFields_CssElementData()
   RETURN Self



