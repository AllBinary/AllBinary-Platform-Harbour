// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS InputTypeData INHERIT JObject
   VAR f_NAME
   METHOD initFields_InputTypeData()
   METHOD jinit_InputTypeData_0()
ENDCLASS

CREATE CLASS InputTypeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputTypeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputTypeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputTypeData_jstatics
    ::f_instance := InputTypeData():jinit_InputTypeData_0()
   RETURN Self

METHOD initFields_InputTypeData() CLASS InputTypeData
   InputTypeData_jcls()
    ::f_NAME := e"INPUT_TYPE_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS InputTypeData_jstatics
        RETURN InputTypeData_jcls():f_instance

    
METHOD jinit_InputTypeData_0() CLASS InputTypeData
   ::JObject:jinit_JObject_0()
   ::initFields_InputTypeData()
   RETURN Self



