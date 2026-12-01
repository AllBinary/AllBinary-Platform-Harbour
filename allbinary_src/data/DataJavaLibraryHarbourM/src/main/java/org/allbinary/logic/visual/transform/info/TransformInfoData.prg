// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoData INHERIT JObject
   VAR f_PARENT
   VAR f_MAPPED
   VAR f_NAME
   VAR f_DESCRIPTION
   VAR f_CATEGORY
   VAR f_OBJECTFILENAME
   VAR f_OBJECT
   VAR f_OBJECTCONFIGFILENAME
   VAR f_OBJECTCONFIG
   VAR f_TEMPLATEFILENAME
   VAR f_TEMPLATE
   VAR f_DATAFILENAME
   VAR f_DATA
   VAR f_LABEL
   VAR f_OWNER
   VAR f_PARTIAL
   METHOD initFields_TransformInfoData()
   METHOD jinit_TransformInfoData_0()
ENDCLASS

CREATE CLASS TransformInfoData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoData_jstatics
    ::f_instance := TransformInfoData():jinit_TransformInfoData_0()
   RETURN Self

METHOD initFields_TransformInfoData() CLASS TransformInfoData
   TransformInfoData_jcls()
    ::f_PARENT := e"TRANSFORM_INFO_PARENT"
    ::f_MAPPED := e"TRANSFORM_INFO_MAPPED"
    ::f_NAME := e"TRANSFORM_INFO_NAME"
    ::f_DESCRIPTION := e"TRANSFORM_INFO_DESCRIPTION"
    ::f_CATEGORY := e"TRANSFORM_INFO_CATEGORY"
    ::f_OBJECTFILENAME := e"TRANSFORM_INFO_OBJECTFILENAME"
    ::f_OBJECT := e"TRANSFORM_INFO_OBJECT"
    ::f_OBJECTCONFIGFILENAME := e"TRANSFORM_INFO_OBJECTCONFIGFILENAME"
    ::f_OBJECTCONFIG := e"TRANSFORM_INFO_OBJECTCONFIG"
    ::f_TEMPLATEFILENAME := e"TRANSFORM_INFO_TEMPLATEFILENAME"
    ::f_TEMPLATE := e"TRANSFORM_INFO_TEMPLATE"
    ::f_DATAFILENAME := e"TRANSFORM_INFO_DATAFILENAME"
    ::f_DATA := e"TRANSFORM_INFO_DATA"
    ::f_LABEL := e"TRANSFORM_INFO_LABEL"
    ::f_OWNER := ( e"OWNER_" + Self:f_NAME )
    ::f_PARTIAL := ( e"PARTIAL_" + Self:f_NAME )
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoData_jstatics
        RETURN TransformInfoData_jcls():f_instance

    
METHOD jinit_TransformInfoData_0() CLASS TransformInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoData()
   RETURN Self



