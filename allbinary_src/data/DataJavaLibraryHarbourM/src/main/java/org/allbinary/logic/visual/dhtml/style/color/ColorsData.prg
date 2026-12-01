// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.color
#include "hbclass.ch"

CREATE CLASS ColorsData INHERIT JObject
   VAR f_NAME
   METHOD initFields_ColorsData()
   METHOD jinit_ColorsData_0()
ENDCLASS

CREATE CLASS ColorsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorsData_jstatics
    ::f_instance := ColorsData():jinit_ColorsData_0()
   RETURN Self

METHOD initFields_ColorsData() CLASS ColorsData
   ColorsData_jcls()
    ::f_NAME := e"COLORS_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS ColorsData_jstatics
        RETURN ColorsData_jcls():f_instance

    
METHOD jinit_ColorsData_0() CLASS ColorsData
   ::JObject:jinit_JObject_0()
   ::initFields_ColorsData()
   RETURN Self



