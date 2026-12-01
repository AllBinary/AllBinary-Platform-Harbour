// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS InputOutputTypeData INHERIT JObject
   VAR f_NAME
   VAR f_FILE
   VAR f_RESPONSE
   VAR f_DB
   VAR f_JSP
   VAR f_JSP_FRAGMENT
   VAR f_PHP
   VAR f_ASP
   VAR f_PL
   VAR f_DEFAULT
   VAR f_DEFAULT_FRAGMENT
   METHOD initFields_InputOutputTypeData()
   METHOD jinit_InputOutputTypeData_0()
ENDCLASS

CREATE CLASS InputOutputTypeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputOutputTypeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputOutputTypeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputOutputTypeData_jstatics
    ::f_instance := InputOutputTypeData():jinit_InputOutputTypeData_0()
   RETURN Self

METHOD initFields_InputOutputTypeData() CLASS InputOutputTypeData
   InputOutputTypeData_jcls()
    ::f_NAME := e"INPUT_OUTPUT_TYPE_NAME"
    ::f_FILE := e"INPUT_OUTPUT_TYPE_FILE"
    ::f_RESPONSE := e"INPUT_OUTPUT_TYPE_RESPONSE"
    ::f_DB := e"INPUT_OUTPUT_TYPE_DB"
    ::f_JSP := e"jsp"
    ::f_JSP_FRAGMENT := e"jspf"
    ::f_PHP := e"php"
    ::f_ASP := e"asp"
    ::f_PL := e"pl"
    ::f_DEFAULT := Self:f_JSP
    ::f_DEFAULT_FRAGMENT := Self:f_JSP_FRAGMENT
   RETURN Self

    
METHOD getInstance_0() CLASS InputOutputTypeData_jstatics
        RETURN InputOutputTypeData_jcls():f_instance

    
METHOD jinit_InputOutputTypeData_0() CLASS InputOutputTypeData
   ::JObject:jinit_JObject_0()
   ::initFields_InputOutputTypeData()
   RETURN Self



