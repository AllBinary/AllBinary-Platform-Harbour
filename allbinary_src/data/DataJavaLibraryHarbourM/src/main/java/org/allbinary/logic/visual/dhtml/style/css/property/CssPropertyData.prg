// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssPropertyData INHERIT JObject
   VAR f_NAME
   VAR f_VALUES
   METHOD initFields_CssPropertyData()
   METHOD jinit_CssPropertyData_0()
ENDCLASS

CREATE CLASS CssPropertyData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CssPropertyData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssPropertyData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssPropertyData_jstatics
    ::f_instance := CssPropertyData():jinit_CssPropertyData_0()
   RETURN Self

METHOD initFields_CssPropertyData() CLASS CssPropertyData
   CssPropertyData_jcls()
    ::f_NAME := e"CSS_PROPERTY_NAME"
    ::f_VALUES := e"CSS_PROPERTY_VALUES"
   RETURN Self

    
METHOD getInstance_0() CLASS CssPropertyData_jstatics
        RETURN CssPropertyData_jcls():f_instance

    
METHOD jinit_CssPropertyData_0() CLASS CssPropertyData
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyData()
   RETURN Self



