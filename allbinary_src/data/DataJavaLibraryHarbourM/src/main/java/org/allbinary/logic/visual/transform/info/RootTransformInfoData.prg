// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS RootTransformInfoData INHERIT JObject
   METHOD initFields_RootTransformInfoData()
   METHOD jinit_RootTransformInfoData_0()
ENDCLASS

CREATE CLASS RootTransformInfoData_jstatics
   VAR f_NAME INIT e"ROOT_TRANSFORM_INFO_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION RootTransformInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootTransformInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootTransformInfoData_jstatics
   RETURN Self

METHOD initFields_RootTransformInfoData() CLASS RootTransformInfoData
   RootTransformInfoData_jcls()
   RETURN Self

    
METHOD jinit_RootTransformInfoData_0() CLASS RootTransformInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_RootTransformInfoData()
   RETURN Self



