// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS DatabaseConnectionInfoInterface INHERIT JObject
   MESSAGE jinit_DatabaseConnectionInfoInterface_0 METHOD jm1()
   METHOD getUrl_0()
   METHOD getJdbcDriver_0()
   METHOD getName_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD getHost_0()
   METHOD getSchema_0()
   METHOD getServer_0()
   METHOD getPort_0()
   METHOD setJdbcDriver_1(l_value)
   METHOD setName_1(l_value)
   METHOD setUserName_1(l_value)
   METHOD setPassword_1(l_value)
   METHOD setSchema_1(l_value)
   METHOD setServer_1(l_value)
   METHOD setPort_1(l_value)
   METHOD getUserNameKey_0()
   METHOD getPasswordKey_0()
ENDCLASS

CREATE CLASS DatabaseConnectionInfoInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DatabaseConnectionInfoInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DatabaseConnectionInfoInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DatabaseConnectionInfoInterface_jstatics
   RETURN Self

METHOD jm1() CLASS DatabaseConnectionInfoInterface
   RETURN Self

    
METHOD getUrl_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getUrl" ) )
   RETURN NIL

    
METHOD getJdbcDriver_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getJdbcDriver" ) )
   RETURN NIL

    
METHOD getName_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getUserName_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getUserName" ) )
   RETURN NIL

    
METHOD getPassword_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getPassword" ) )
   RETURN NIL

    
METHOD getHost_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getHost" ) )
   RETURN NIL

    
METHOD getSchema_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getSchema" ) )
   RETURN NIL

    
METHOD getServer_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getServer" ) )
   RETURN NIL

    
METHOD getPort_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getPort" ) )
   RETURN NIL

    
METHOD setJdbcDriver_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setJdbcDriver" ) )
   RETURN NIL

    
METHOD setName_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setName" ) )
   RETURN NIL

    
METHOD setUserName_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setUserName" ) )
   RETURN NIL

    
METHOD setPassword_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setPassword" ) )
   RETURN NIL

    
METHOD setSchema_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setSchema" ) )
   RETURN NIL

    
METHOD setServer_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setServer" ) )
   RETURN NIL

    
METHOD setPort_1(l_value) CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "setPort" ) )
   RETURN NIL

    
METHOD getUserNameKey_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getUserNameKey" ) )
   RETURN NIL

    
METHOD getPasswordKey_0() CLASS DatabaseConnectionInfoInterface
   Break( JR_AbstractMethod( "getPasswordKey" ) )
   RETURN NIL



