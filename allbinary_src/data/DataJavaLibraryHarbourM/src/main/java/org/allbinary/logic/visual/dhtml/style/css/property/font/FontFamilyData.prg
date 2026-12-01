// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property.font
#include "hbclass.ch"

CREATE CLASS FontFamilyData INHERIT JObject
   VAR f_NAME
   VAR f_VALUE
   METHOD initFields_FontFamilyData()
   METHOD jinit_FontFamilyData_0()
ENDCLASS

CREATE CLASS FontFamilyData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FontFamilyData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FontFamilyData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FontFamilyData_jstatics
    ::f_instance := FontFamilyData():jinit_FontFamilyData_0()
   RETURN Self

METHOD initFields_FontFamilyData() CLASS FontFamilyData
   FontFamilyData_jcls()
    ::f_NAME := e"FONT_FAMILY_NAME"
    ::f_VALUE := e"font-family"
   RETURN Self

    
METHOD getInstance_0() CLASS FontFamilyData_jstatics
        RETURN FontFamilyData_jcls():f_instance

    
METHOD jinit_FontFamilyData_0() CLASS FontFamilyData
   ::JObject:jinit_JObject_0()
   ::initFields_FontFamilyData()
   RETURN Self



