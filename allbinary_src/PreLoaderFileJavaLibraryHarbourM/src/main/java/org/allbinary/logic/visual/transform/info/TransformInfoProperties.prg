// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoProperties INHERIT JObject
   VAR f_name
   VAR f_label
   VAR f_description
   VAR f_objectFileName
   VAR f_objectConfigFileName
   VAR f_templateFileName
   METHOD initFields_TransformInfoProperties()
   METHOD jinit_TransformInfoProperties_6(l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName)
   METHOD setName_1(l_value)
   METHOD setDescription_1(l_value)
   METHOD setViewFile_1(l_value)
   METHOD setTemplateFile_1(l_value)
   METHOD setObjectConfigFile_1(l_value)
   METHOD getName_0()
   METHOD getLabel_0()
   METHOD getDescription_0()
   METHOD getViewFile_0()
   METHOD getTemplateFile_0()
   METHOD getObjectConfigFile_0()
ENDCLASS

CREATE CLASS TransformInfoProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoProperties_jstatics
   RETURN Self

METHOD initFields_TransformInfoProperties() CLASS TransformInfoProperties
   TransformInfoProperties_jcls()
   RETURN Self

    
METHOD jinit_TransformInfoProperties_6(l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName) CLASS TransformInfoProperties
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoProperties()
        Self:f_name := l_name
        Self:f_label := l_label
        Self:f_description := l_description
        Self:f_objectFileName := l_objectFileName
        Self:f_templateFileName := l_templateFileName
        Self:f_objectConfigFileName := l_objectConfigFileName
   RETURN Self

    
METHOD setName_1(l_value) CLASS TransformInfoProperties
        Self:f_name := l_value
    RETURN NIL

    
METHOD setDescription_1(l_value) CLASS TransformInfoProperties
        Self:f_description := l_value
    RETURN NIL

    
METHOD setViewFile_1(l_value) CLASS TransformInfoProperties
        Self:f_objectFileName := l_value
    RETURN NIL

    
METHOD setTemplateFile_1(l_value) CLASS TransformInfoProperties
        Self:f_templateFileName := l_value
    RETURN NIL

    
METHOD setObjectConfigFile_1(l_value) CLASS TransformInfoProperties
        Self:f_objectConfigFileName := l_value
    RETURN NIL

    
METHOD getName_0() CLASS TransformInfoProperties
        RETURN Self:f_name

    
METHOD getLabel_0() CLASS TransformInfoProperties
        RETURN Self:f_label

    
METHOD getDescription_0() CLASS TransformInfoProperties
        RETURN Self:f_description

    
METHOD getViewFile_0() CLASS TransformInfoProperties
        RETURN Self:f_objectFileName

    
METHOD getTemplateFile_0() CLASS TransformInfoProperties
        RETURN Self:f_templateFileName

    
METHOD getObjectConfigFile_0() CLASS TransformInfoProperties
        RETURN Self:f_objectConfigFileName



