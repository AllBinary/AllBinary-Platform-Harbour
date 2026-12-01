// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config
#include "hbclass.ch"

CREATE CLASS LogConfig INHERIT JObject
   VAR f_isEnabled INIT .F.
   VAR f_name
   VAR f_description
   VAR f_path
   VAR f_fileName
   METHOD initFields_LogConfig()
   METHOD jinit_LogConfig_4(l_aName, l_aDescription, l_aPath, l_aFileName)
   METHOD jinit_LogConfig_1(l_node)
   METHOD getName_0()
   METHOD isEnabled_0()
   METHOD enable_0()
   METHOD disable_0()
   METHOD getDescription_0()
   METHOD getFileName_0()
   METHOD setName_1(l_value)
   METHOD setDescription_1(l_value)
   METHOD setPath_1(l_value)
   METHOD setFileName_1(l_value)
   METHOD getTypeVector_0()
ENDCLASS

CREATE CLASS LogConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfig_jstatics
   RETURN Self

METHOD initFields_LogConfig() CLASS LogConfig
   LogConfig_jcls()
   RETURN Self

    
METHOD jinit_LogConfig_4(l_aName, l_aDescription, l_aPath, l_aFileName) CLASS LogConfig
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfig()
        Self:f_isEnabled := .F.
        Self:f_name := l_aName
        Self:f_description := l_aDescription
        Self:f_path := l_aPath
        Self:f_fileName := l_aFileName
   RETURN Self

    
METHOD jinit_LogConfig_1(l_node) CLASS LogConfig
   LOCAL l_enabledValueNode, l_isEnabledString, l_logConfigData, l_nameValueNode, l_descriptionValueNode, l_fileValueNode
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfig()
        l_enabledValueNode := DomSearchHelper_jcls():getNode_2( EntryData_jcls():getInstance_0():f_ENABLE, l_node:getChildNodes_0() )
        l_isEnabledString := DomNodeHelper_jcls():getTextNodeValue_1( l_enabledValueNode )
        Self:f_isEnabled := BooleanUtil_jcls():getInstance_0():getFromString_1( l_isEnabledString )
        l_logConfigData := LogConfigData_jcls():getInstance_0()
        l_nameValueNode := DomSearchHelper_jcls():getNode_2( l_logConfigData:f_NAME, l_node:getChildNodes_0() )
        Self:f_name := DomNodeHelper_jcls():getTextNodeValue_1( l_nameValueNode )
        l_descriptionValueNode := DomSearchHelper_jcls():getNode_2( l_logConfigData:f_DESCRIPTION, l_node:getChildNodes_0() )
        Self:f_description := DomNodeHelper_jcls():getTextNodeValue_1( l_descriptionValueNode )
        l_fileValueNode := DomSearchHelper_jcls():getNode_2( l_logConfigData:f_FILE, l_node:getChildNodes_0() )
        Self:f_fileName := DomNodeHelper_jcls():getTextNodeValue_1( l_fileValueNode )
   RETURN Self

    
METHOD getName_0() CLASS LogConfig
        RETURN Self:f_name

    
METHOD isEnabled_0() CLASS LogConfig
        RETURN Self:f_isEnabled

    
METHOD enable_0() CLASS LogConfig
        Self:f_isEnabled := .T.
    RETURN NIL

    
METHOD disable_0() CLASS LogConfig
        Self:f_isEnabled := .F.
    RETURN NIL

    
METHOD getDescription_0() CLASS LogConfig
        RETURN Self:f_description

    
METHOD getFileName_0() CLASS LogConfig
        RETURN Self:f_fileName

    
METHOD setName_1(l_value) CLASS LogConfig
        Self:f_name := l_value
    RETURN NIL

    
METHOD setDescription_1(l_value) CLASS LogConfig
        Self:f_description := l_value
    RETURN NIL

    
METHOD setPath_1(l_value) CLASS LogConfig
        Self:f_path := l_value
    RETURN NIL

    
METHOD setFileName_1(l_value) CLASS LogConfig
        Self:f_fileName := l_value
    RETURN NIL

    
METHOD getTypeVector_0() CLASS LogConfig
   LOCAL l_logKeyVector
        l_logKeyVector := BasicArrayListD():jinit_BasicArrayListD_0()
        RETURN l_logKeyVector



