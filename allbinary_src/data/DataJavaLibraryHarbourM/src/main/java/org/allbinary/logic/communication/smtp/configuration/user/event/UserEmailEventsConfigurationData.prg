// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventsConfigurationData INHERIT JObject
   MESSAGE initFields_UserEmailEventsConfigurationData METHOD jm1()
   MESSAGE jinit_UserEmailEventsConfigurationData_0 METHOD jm2()
ENDCLASS

CREATE CLASS UserEmailEventsConfigurationData_jstatics
   VAR f_NAME INIT e"EMAIL_EVENTS_CONFIGURATION_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventsConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventsConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventsConfigurationData_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventsConfigurationData
   UserEmailEventsConfigurationData_jcls()
   RETURN Self

    
METHOD jm2() CLASS UserEmailEventsConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventsConfigurationData()
   RETURN Self



