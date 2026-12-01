// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style
#include "hbclass.ch"

CREATE CLASS StylesData INHERIT JObject
   VAR f_NAME
   METHOD initFields_StylesData()
   METHOD jinit_StylesData_0()
ENDCLASS

CREATE CLASS StylesData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StylesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StylesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StylesData_jstatics
    ::f_instance := StylesData():jinit_StylesData_0()
   RETURN Self

METHOD initFields_StylesData() CLASS StylesData
   StylesData_jcls()
    ::f_NAME := e"STYLES_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS StylesData_jstatics
        RETURN StylesData_jcls():f_instance

    
METHOD jinit_StylesData_0() CLASS StylesData
   ::JObject:jinit_JObject_0()
   ::initFields_StylesData()
   RETURN Self



