// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigType INHERIT JObject
   VAR f_logUtil
   VAR f_name
   VAR f_description
   METHOD initFields_LogConfigType()
   METHOD jinit_LogConfigType_2(l_name, l_description)
   METHOD getName_0()
   METHOD getDescription_0()
   METHOD setName_1(l_value)
   METHOD setDescription_1(l_value)
ENDCLASS

CREATE CLASS LogConfigType_jstatics
   VAR f_availableLogConfigTypes
   METHOD jclinit()
ENDCLASS

FUNCTION LogConfigType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigType_jstatics
    ::f_availableLogConfigTypes := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD initFields_LogConfigType() CLASS LogConfigType
   LogConfigType_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LogConfigType_2(l_name, l_description) CLASS LogConfigType
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigType()
        Self:f_name := l_name
        Self:f_description := l_description
        LogConfigType_jcls():f_availableLogConfigTypes:add_1( Self )
   RETURN Self

    
METHOD getName_0() CLASS LogConfigType
        RETURN Self:f_name

    
METHOD getDescription_0() CLASS LogConfigType
        RETURN Self:f_description

    
METHOD setName_1(l_value) CLASS LogConfigType
        Self:f_name := l_value
    RETURN NIL

    
METHOD setDescription_1(l_value) CLASS LogConfigType
        Self:f_description := l_value
    RETURN NIL



