// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS CustomizerTransformInfoData INHERIT JObject
   MESSAGE initFields_CustomizerTransformInfoData METHOD jm1()
   METHOD jinit_CustomizerTransformInfoData_0()
ENDCLASS

CREATE CLASS CustomizerTransformInfoData_jstatics
   VAR f_NAME INIT e"CUSTOMIZER_TRANSFORM_INFO_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION CustomizerTransformInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomizerTransformInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomizerTransformInfoData_jstatics
   RETURN Self

METHOD jm1() CLASS CustomizerTransformInfoData
   CustomizerTransformInfoData_jcls()
   RETURN Self

    
METHOD jinit_CustomizerTransformInfoData_0() CLASS CustomizerTransformInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_CustomizerTransformInfoData()
   RETURN Self



