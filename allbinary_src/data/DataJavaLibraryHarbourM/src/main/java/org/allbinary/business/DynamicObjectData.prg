// Generated Code Do Not Modify
// package org.allbinary.business
#include "hbclass.ch"

CREATE CLASS DynamicObjectData INHERIT JObject
   METHOD initFields_DynamicObjectData()
   METHOD jinit_DynamicObjectData_0()
ENDCLASS

CREATE CLASS DynamicObjectData_jstatics
   VAR f_NAME INIT e"DYNAMICCOMPONENT_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION DynamicObjectData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DynamicObjectData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DynamicObjectData_jstatics
   RETURN Self

METHOD initFields_DynamicObjectData() CLASS DynamicObjectData
   DynamicObjectData_jcls()
   RETURN Self

    
METHOD jinit_DynamicObjectData_0() CLASS DynamicObjectData
   ::JObject:jinit_JObject_0()
   ::initFields_DynamicObjectData()
   RETURN Self



