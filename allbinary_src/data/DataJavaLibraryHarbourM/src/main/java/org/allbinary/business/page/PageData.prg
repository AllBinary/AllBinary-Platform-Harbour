// Generated Code Do Not Modify
// package org.allbinary.business.page
#include "hbclass.ch"

CREATE CLASS PageData INHERIT JObject
   VAR f_NAME
   METHOD initFields_PageData()
   METHOD jinit_PageData_0()
ENDCLASS

CREATE CLASS PageData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PageData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PageData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PageData_jstatics
    ::f_instance := PageData():jinit_PageData_0()
   RETURN Self

METHOD initFields_PageData() CLASS PageData
   PageData_jcls()
    ::f_NAME := e"PAGE_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS PageData_jstatics
        RETURN PageData_jcls():f_instance

    
METHOD jinit_PageData_0() CLASS PageData
   ::JObject:jinit_JObject_0()
   ::initFields_PageData()
   RETURN Self



