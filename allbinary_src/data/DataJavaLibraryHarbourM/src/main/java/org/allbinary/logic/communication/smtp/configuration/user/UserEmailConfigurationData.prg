// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user
#include "hbclass.ch"

CREATE CLASS UserEmailConfigurationData INHERIT JObject
   MESSAGE initFields_UserEmailConfigurationData METHOD jm1()
   METHOD jinit_UserEmailConfigurationData_0()
ENDCLASS

CREATE CLASS UserEmailConfigurationData_jstatics
   VAR f_NAME INIT e"USER_EMAIL_CONFIGURATION_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailConfigurationData_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailConfigurationData
   UserEmailConfigurationData_jcls()
   RETURN Self

    
METHOD jinit_UserEmailConfigurationData_0() CLASS UserEmailConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailConfigurationData()
   RETURN Self



