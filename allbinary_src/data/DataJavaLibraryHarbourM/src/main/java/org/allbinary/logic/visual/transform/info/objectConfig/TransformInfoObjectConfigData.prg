// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigData INHERIT JObject
   VAR f_NAME
   VAR f_VARKEY
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   MESSAGE initFields_TransformInfoObjectConfigData METHOD jm1()
   MESSAGE jinit_TransformInfoObjectConfigData_0 METHOD jm2()
ENDCLASS

CREATE CLASS TransformInfoObjectConfigData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoObjectConfigData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigData_jstatics
    ::f_instance := TransformInfoObjectConfigData():jinit_TransformInfoObjectConfigData_0()
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigData
   TransformInfoObjectConfigData_jcls()
    ::f_NAME := e"OBJECTCONFIG_NAME"
    ::f_VARKEY := e"$"
    ::f_UNCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_UNCRYPTED_EXTENSION
    ::f_ENCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_ENCRYPTED_EXTENSION
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoObjectConfigData_jstatics
        RETURN TransformInfoObjectConfigData_jcls():f_instance

    
METHOD jm2() CLASS TransformInfoObjectConfigData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectConfigData()
   RETURN Self



