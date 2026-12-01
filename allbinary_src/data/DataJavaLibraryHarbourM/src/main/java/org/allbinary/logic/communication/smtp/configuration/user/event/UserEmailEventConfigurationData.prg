// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventConfigurationData INHERIT JObject
   MESSAGE initFields_UserEmailEventConfigurationData METHOD jm1()
   MESSAGE jinit_UserEmailEventConfigurationData_0 METHOD jm2()
ENDCLASS

CREATE CLASS UserEmailEventConfigurationData_jstatics
   VAR f_NAME INIT e"EMAIL_EVENT_CONFIGURATION_NAME"
   VAR f_LISTENER_CLASSPATH INIT e"EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventConfigurationData_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventConfigurationData
   UserEmailEventConfigurationData_jcls()
   RETURN Self

    
METHOD jm2() CLASS UserEmailEventConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventConfigurationData()
   RETURN Self



