// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.server
#include "hbclass.ch"

CREATE CLASS EmailServerConfigurationData INHERIT JObject
   MESSAGE initFields_EmailServerConfigurationData METHOD jm1()
   MESSAGE jinit_EmailServerConfigurationData_0 METHOD jm2()
ENDCLASS

CREATE CLASS EmailServerConfigurationData_jstatics
   VAR f_NAME INIT e"EMAIL_SERVER_CONFIGURATION_NAME"
   VAR f_SERVER INIT e"EMAIL_SERVER_CONFIGURATION_SERVER"
   VAR f_ACCOUNT INIT e"EMAIL_SERVER_CONFIGURATION_ACCOUNT"
   VAR f_PASSWORD INIT e"EMAIL_SERVER_CONFIGURATION_PASSWORD"
   METHOD jclinit()
ENDCLASS

FUNCTION EmailServerConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailServerConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailServerConfigurationData_jstatics
   RETURN Self

METHOD jm1() CLASS EmailServerConfigurationData
   EmailServerConfigurationData_jcls()
   RETURN Self

    
METHOD jm2() CLASS EmailServerConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfigurationData()
   RETURN Self



