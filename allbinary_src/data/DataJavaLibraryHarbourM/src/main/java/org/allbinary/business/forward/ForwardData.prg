// Generated Code Do Not Modify
// package org.allbinary.business.forward
#include "hbclass.ch"

CREATE CLASS ForwardData INHERIT JObject
   VAR f_PAGE
   VAR f_NAME
   VAR f_VALUE
   METHOD initFields_ForwardData()
   METHOD jinit_ForwardData_0()
ENDCLASS

CREATE CLASS ForwardData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ForwardData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ForwardData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ForwardData_jstatics
    ::f_instance := ForwardData():jinit_ForwardData_0()
   RETURN Self

METHOD initFields_ForwardData() CLASS ForwardData
   ForwardData_jcls()
    ::f_PAGE := e"FORWARD_PAGE"
    ::f_NAME := e"FORWARD_NAME"
    ::f_VALUE := e"FORWARD_VALUE"
   RETURN Self

    
METHOD jinit_ForwardData_0() CLASS ForwardData
   ::JObject:jinit_JObject_0()
   ::initFields_ForwardData()
   RETURN Self

    
METHOD getInstance_0() CLASS ForwardData_jstatics
        RETURN ForwardData_jcls():f_instance



