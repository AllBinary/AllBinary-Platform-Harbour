// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer
#include "hbclass.ch"

CREATE CLASS TransformTemplateCustomizersData INHERIT JObject
   MESSAGE initFields_TransformTemplateCustomizersData METHOD jm1()
   MESSAGE jinit_TransformTemplateCustomizersData_0 METHOD jm2()
ENDCLASS

CREATE CLASS TransformTemplateCustomizersData_jstatics
   VAR f_NAME INIT e"TEMPLATE_CUSTOMIZERS_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION TransformTemplateCustomizersData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformTemplateCustomizersData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformTemplateCustomizersData_jstatics
   RETURN Self

METHOD jm1() CLASS TransformTemplateCustomizersData
   TransformTemplateCustomizersData_jcls()
   RETURN Self

    
METHOD jm2() CLASS TransformTemplateCustomizersData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformTemplateCustomizersData()
   RETURN Self



