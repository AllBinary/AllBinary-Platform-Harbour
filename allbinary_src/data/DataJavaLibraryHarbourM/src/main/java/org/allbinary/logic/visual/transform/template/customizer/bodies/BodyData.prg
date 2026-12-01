// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.bodies
#include "hbclass.ch"

CREATE CLASS BodyData INHERIT JObject
   VAR f_NAME
   VAR f_VIEWNAMEKEY
   VAR f_MIN INIT 0
   METHOD initFields_BodyData()
   METHOD jinit_BodyData_0()
ENDCLASS

CREATE CLASS BodyData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BodyData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BodyData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BodyData_jstatics
    ::f_instance := BodyData():jinit_BodyData_0()
   RETURN Self

METHOD initFields_BodyData() CLASS BodyData
   BodyData_jcls()
    ::f_NAME := e"BODY_NAME"
    ::f_VIEWNAMEKEY := e"Body"
    ::f_MIN := 0
   RETURN Self

    
METHOD jinit_BodyData_0() CLASS BodyData
   ::JObject:jinit_JObject_0()
   ::initFields_BodyData()
   RETURN Self

    
METHOD getInstance_0() CLASS BodyData_jstatics
        RETURN BodyData_jcls():f_instance



