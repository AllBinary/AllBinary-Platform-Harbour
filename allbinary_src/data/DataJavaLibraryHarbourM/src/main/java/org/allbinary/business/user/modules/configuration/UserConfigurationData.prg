// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.configuration
#include "hbclass.ch"

CREATE CLASS UserConfigurationData INHERIT JObject
   METHOD initFields_UserConfigurationData()
   METHOD jinit_UserConfigurationData_0()
ENDCLASS

CREATE CLASS UserConfigurationData_jstatics
   VAR f_NAME INIT e"USER_CONFIGURATION_NAME"
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD jclinit()
ENDCLASS

FUNCTION UserConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserConfigurationData_jstatics
    ::f_UNCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_UNCRYPTED_EXTENSION
    ::f_ENCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_ENCRYPTED_EXTENSION
   RETURN Self

METHOD initFields_UserConfigurationData() CLASS UserConfigurationData
   UserConfigurationData_jcls()
   RETURN Self

    
METHOD jinit_UserConfigurationData_0() CLASS UserConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfigurationData()
   RETURN Self



