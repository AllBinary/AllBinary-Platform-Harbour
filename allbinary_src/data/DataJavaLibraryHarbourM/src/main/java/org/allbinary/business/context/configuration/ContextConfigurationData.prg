// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationData INHERIT JObject
   VAR f_NAME
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD initFields_ContextConfigurationData()
   METHOD jinit_ContextConfigurationData_0()
ENDCLASS

CREATE CLASS ContextConfigurationData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ContextConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationData_jstatics
    ::f_instance := ContextConfigurationData():jinit_ContextConfigurationData_0()
   RETURN Self

METHOD initFields_ContextConfigurationData() CLASS ContextConfigurationData
   ContextConfigurationData_jcls()
    ::f_NAME := e"CONTEXT_CONFIGURATION_NAME"
    ::f_UNCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_UNCRYPTED_EXTENSION
    ::f_ENCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_ENCRYPTED_EXTENSION
   RETURN Self

    
METHOD getInstance_0() CLASS ContextConfigurationData_jstatics
        RETURN ContextConfigurationData_jcls():f_instance

    
METHOD jinit_ContextConfigurationData_0() CLASS ContextConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationData()
   RETURN Self



