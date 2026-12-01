// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer
#include "hbclass.ch"

CREATE CLASS TransformTemplateCustomizerData INHERIT JObject
   MESSAGE initFields_TransformTemplateCustomizerData METHOD jm1()
   MESSAGE jinit_TransformTemplateCustomizerData_0 METHOD jm2()
ENDCLASS

CREATE CLASS TransformTemplateCustomizerData_jstatics
   VAR f_NAME INIT e"TEMPLATE_CUSTOMIZER_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION TransformTemplateCustomizerData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformTemplateCustomizerData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformTemplateCustomizerData_jstatics
   RETURN Self

METHOD jm1() CLASS TransformTemplateCustomizerData
   TransformTemplateCustomizerData_jcls()
   RETURN Self

    
METHOD jm2() CLASS TransformTemplateCustomizerData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformTemplateCustomizerData()
   RETURN Self



