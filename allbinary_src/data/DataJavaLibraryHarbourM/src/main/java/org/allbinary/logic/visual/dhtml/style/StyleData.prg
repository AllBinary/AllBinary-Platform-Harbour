// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style
#include "hbclass.ch"

CREATE CLASS StyleData INHERIT JObject
   VAR f_NAME
   VAR f_NAMEMAXLEN INIT 0
   METHOD initFields_StyleData()
   METHOD jinit_StyleData_0()
ENDCLASS

CREATE CLASS StyleData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StyleData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StyleData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StyleData_jstatics
    ::f_instance := StyleData():jinit_StyleData_0()
   RETURN Self

METHOD initFields_StyleData() CLASS StyleData
   StyleData_jcls()
    ::f_NAME := e"STYLE_NAME"
    ::f_NAMEMAXLEN := 255
   RETURN Self

    
METHOD getInstance_0() CLASS StyleData_jstatics
        RETURN StyleData_jcls():f_instance

    
METHOD jinit_StyleData_0() CLASS StyleData
   ::JObject:jinit_JObject_0()
   ::initFields_StyleData()
   RETURN Self



