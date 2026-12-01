// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.template
#include "hbclass.ch"

CREATE CLASS TransformInfoTemplateData INHERIT JObject
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD initFields_TransformInfoTemplateData()
   METHOD jinit_TransformInfoTemplateData_0()
ENDCLASS

CREATE CLASS TransformInfoTemplateData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoTemplateData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoTemplateData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoTemplateData_jstatics
    ::f_instance := TransformInfoTemplateData():jinit_TransformInfoTemplateData_0()
   RETURN Self

METHOD initFields_TransformInfoTemplateData() CLASS TransformInfoTemplateData
   TransformInfoTemplateData_jcls()
    ::f_UNCRYPTED_EXTENSION := e"xsl"
    ::f_ENCRYPTED_EXTENSION := e"abv"
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoTemplateData_jstatics
        RETURN TransformInfoTemplateData_jcls():f_instance

    
METHOD jinit_TransformInfoTemplateData_0() CLASS TransformInfoTemplateData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoTemplateData()
   RETURN Self



