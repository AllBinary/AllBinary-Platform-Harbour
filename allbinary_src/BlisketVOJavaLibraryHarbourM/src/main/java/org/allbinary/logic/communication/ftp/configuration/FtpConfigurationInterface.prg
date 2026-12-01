// Generated Code Do Not Modify
// package org.allbinary.logic.communication.ftp.configuration
#include "hbclass.ch"

CREATE CLASS FtpConfigurationInterface INHERIT JObject
   METHOD jinit_FtpConfigurationInterface_0()
   METHOD getServer_0()
   METHOD getPath_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD setServer_1(l_value)
   METHOD setPath_1(l_value)
   METHOD setUserName_1(l_value)
   METHOD setPassword_1(l_value)
ENDCLASS

CREATE CLASS FtpConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FtpConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FtpConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FtpConfigurationInterface_jstatics
   RETURN Self

METHOD jinit_FtpConfigurationInterface_0() CLASS FtpConfigurationInterface
   RETURN Self

    
METHOD getServer_0() CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "getServer" ) )
   RETURN NIL

    
METHOD getPath_0() CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "getPath" ) )
   RETURN NIL

    
METHOD getUserName_0() CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "getUserName" ) )
   RETURN NIL

    
METHOD getPassword_0() CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "getPassword" ) )
   RETURN NIL

    
METHOD setServer_1(l_value) CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "setServer" ) )
   RETURN NIL

    
METHOD setPath_1(l_value) CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "setPath" ) )
   RETURN NIL

    
METHOD setUserName_1(l_value) CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "setUserName" ) )
   RETURN NIL

    
METHOD setPassword_1(l_value) CLASS FtpConfigurationInterface
   Break( JR_AbstractMethod( "setPassword" ) )
   RETURN NIL



