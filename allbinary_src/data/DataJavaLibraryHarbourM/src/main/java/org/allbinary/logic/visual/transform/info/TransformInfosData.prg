// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfosData INHERIT JObject
   VAR f_NAME
   VAR f_GROUP
   VAR f_ALL
   VAR f_PREVIEW
   VAR f_SMALL_PREVIEW
   METHOD initFields_TransformInfosData()
   METHOD jinit_TransformInfosData_0()
ENDCLASS

CREATE CLASS TransformInfosData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfosData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfosData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfosData_jstatics
    ::f_instance := TransformInfosData():jinit_TransformInfosData_0()
   RETURN Self

METHOD initFields_TransformInfosData() CLASS TransformInfosData
   TransformInfosData_jcls()
    ::f_NAME := e"TRANSFORM_INFOS_NAME"
    ::f_GROUP := e"TRANSFORM_INFOS_GROUP"
    ::f_ALL := e"TRANSFORM_INFOS_ALL"
    ::f_PREVIEW := e"TRANSFORM_INFOS_PREVIEW"
    ::f_SMALL_PREVIEW := e"TRANSFORM_INFOS_SMALL_PREVIEW"
   RETURN Self

    
METHOD jinit_TransformInfosData_0() CLASS TransformInfosData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfosData()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfosData_jstatics
        RETURN TransformInfosData_jcls():f_instance



