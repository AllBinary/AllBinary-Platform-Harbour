// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.server
#include "hbclass.ch"

CREATE CLASS EmailServerConfigurationInterface INHERIT JObject
   MESSAGE jinit_EmailServerConfigurationInterface_0 METHOD jm1()
   METHOD setSmtpServer_1(l_value)
   METHOD getSmtpServer_0()
   METHOD getAccountName_0()
   METHOD setAccountName_1(l_accountName)
   METHOD getPassword_0()
   METHOD setPassword_1(l_password)
   METHOD log_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS EmailServerConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailServerConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailServerConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailServerConfigurationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS EmailServerConfigurationInterface
   RETURN Self

    
METHOD setSmtpServer_1(l_value) CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "setSmtpServer" ) )
   RETURN NIL

    
METHOD getSmtpServer_0() CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "getSmtpServer" ) )
   RETURN NIL

    
METHOD getAccountName_0() CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "getAccountName" ) )
   RETURN NIL

    
METHOD setAccountName_1(l_accountName) CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "setAccountName" ) )
   RETURN NIL

    
METHOD getPassword_0() CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "getPassword" ) )
   RETURN NIL

    
METHOD setPassword_1(l_password) CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "setPassword" ) )
   RETURN NIL

    
METHOD log_0() CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL

    
METHOD toString_0() CLASS EmailServerConfigurationInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



