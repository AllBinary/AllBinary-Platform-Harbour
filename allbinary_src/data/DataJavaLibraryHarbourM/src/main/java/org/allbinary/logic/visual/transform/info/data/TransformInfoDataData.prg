// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.data
#include "hbclass.ch"

CREATE CLASS TransformInfoDataData INHERIT JObject
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD initFields_TransformInfoDataData()
   METHOD jinit_TransformInfoDataData_0()
ENDCLASS

CREATE CLASS TransformInfoDataData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoDataData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoDataData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoDataData_jstatics
    ::f_instance := TransformInfoDataData():jinit_TransformInfoDataData_0()
   RETURN Self

METHOD initFields_TransformInfoDataData() CLASS TransformInfoDataData
   TransformInfoDataData_jcls()
    ::f_UNCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_UNCRYPTED_EXTENSION
    ::f_ENCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_ENCRYPTED_EXTENSION
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoDataData_jstatics
        RETURN TransformInfoDataData_jcls():f_instance

    
METHOD jinit_TransformInfoDataData_0() CLASS TransformInfoDataData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoDataData()
   RETURN Self



