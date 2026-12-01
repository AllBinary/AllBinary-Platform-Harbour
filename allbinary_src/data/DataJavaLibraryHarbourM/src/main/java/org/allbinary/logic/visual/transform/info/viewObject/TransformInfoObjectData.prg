// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.viewObject
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectData INHERIT JObject
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD initFields_TransformInfoObjectData()
   METHOD jinit_TransformInfoObjectData_0()
ENDCLASS

CREATE CLASS TransformInfoObjectData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoObjectData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectData_jstatics
    ::f_instance := TransformInfoObjectData():jinit_TransformInfoObjectData_0()
   RETURN Self

METHOD initFields_TransformInfoObjectData() CLASS TransformInfoObjectData
   TransformInfoObjectData_jcls()
    ::f_UNCRYPTED_EXTENSION := e"class"
    ::f_ENCRYPTED_EXTENSION := e"abw"
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoObjectData_jstatics
        RETURN TransformInfoObjectData_jcls():f_instance

    
METHOD jinit_TransformInfoObjectData_0() CLASS TransformInfoObjectData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectData()
   RETURN Self



