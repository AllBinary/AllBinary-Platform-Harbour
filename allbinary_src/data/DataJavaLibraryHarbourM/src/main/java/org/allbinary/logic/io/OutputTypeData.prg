// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS OutputTypeData INHERIT JObject
   VAR f_NAME
   METHOD initFields_OutputTypeData()
   METHOD jinit_OutputTypeData_0()
ENDCLASS

CREATE CLASS OutputTypeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OutputTypeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OutputTypeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OutputTypeData_jstatics
    ::f_instance := OutputTypeData():jinit_OutputTypeData_0()
   RETURN Self

METHOD initFields_OutputTypeData() CLASS OutputTypeData
   OutputTypeData_jcls()
    ::f_NAME := e"OUTPUT_TYPE_NAME"
   RETURN Self

    
METHOD jinit_OutputTypeData_0() CLASS OutputTypeData
   ::JObject:jinit_JObject_0()
   ::initFields_OutputTypeData()
   RETURN Self

    
METHOD getInstance_0() CLASS OutputTypeData_jstatics
        RETURN OutputTypeData_jcls():f_instance



