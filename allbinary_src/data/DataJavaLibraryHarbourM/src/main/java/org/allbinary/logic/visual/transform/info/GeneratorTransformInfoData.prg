// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS GeneratorTransformInfoData INHERIT JObject
   MESSAGE initFields_GeneratorTransformInfoData METHOD jm1()
   METHOD jinit_GeneratorTransformInfoData_0()
ENDCLASS

CREATE CLASS GeneratorTransformInfoData_jstatics
   VAR f_NAME INIT e"GENERATOR_TRANSFORM_INFO_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GeneratorTransformInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeneratorTransformInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeneratorTransformInfoData_jstatics
   RETURN Self

METHOD jm1() CLASS GeneratorTransformInfoData
   GeneratorTransformInfoData_jcls()
   RETURN Self

    
METHOD jinit_GeneratorTransformInfoData_0() CLASS GeneratorTransformInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_GeneratorTransformInfoData()
   RETURN Self



