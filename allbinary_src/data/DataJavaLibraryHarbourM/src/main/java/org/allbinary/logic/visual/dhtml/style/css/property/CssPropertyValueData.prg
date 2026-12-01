// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssPropertyValueData INHERIT JObject
   VAR f_NAME
   METHOD initFields_CssPropertyValueData()
   METHOD jinit_CssPropertyValueData_0()
ENDCLASS

CREATE CLASS CssPropertyValueData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CssPropertyValueData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssPropertyValueData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssPropertyValueData_jstatics
    ::f_instance := CssPropertyValueData():jinit_CssPropertyValueData_0()
   RETURN Self

METHOD initFields_CssPropertyValueData() CLASS CssPropertyValueData
   CssPropertyValueData_jcls()
    ::f_NAME := e"CSS_PROPERTY_VALUE"
   RETURN Self

    
METHOD getInstance_0() CLASS CssPropertyValueData_jstatics
        RETURN CssPropertyValueData_jcls():f_instance

    
METHOD jinit_CssPropertyValueData_0() CLASS CssPropertyValueData
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyValueData()
   RETURN Self



