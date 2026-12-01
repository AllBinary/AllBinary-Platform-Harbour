// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template
#include "hbclass.ch"

CREATE CLASS XslData INHERIT JObject
   VAR f_NAME
   VAR f_ROOT_IMPORT_URI
   METHOD initFields_XslData()
   METHOD jinit_XslData_0()
ENDCLASS

CREATE CLASS XslData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION XslData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XslData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XslData_jstatics
    ::f_instance := XslData():jinit_XslData_0()
   RETURN Self

METHOD initFields_XslData() CLASS XslData
   XslData_jcls()
    ::f_NAME := e"XSL_NAME"
    ::f_ROOT_IMPORT_URI := e"ROOT_IMPORT_URI"
   RETURN Self

    
METHOD getInstance_0() CLASS XslData_jstatics
        RETURN XslData_jcls():f_instance

    
METHOD jinit_XslData_0() CLASS XslData
   ::JObject:jinit_JObject_0()
   ::initFields_XslData()
   RETURN Self



