// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventConfigurationInterface INHERIT JObject
   MESSAGE jinit_UserEmailEventConfigurationInterface_0 METHOD jm1()
   METHOD getName_0()
   METHOD setName_1(l_name)
   MESSAGE getEventListenerClassPath_0 METHOD jm2()
   MESSAGE setEventListenerClassPath_1 METHOD jm3(l_eventListenerClassPath)
   METHOD log_0()
ENDCLASS

CREATE CLASS UserEmailEventConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventConfigurationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventConfigurationInterface
   RETURN Self

    
METHOD getName_0() CLASS UserEmailEventConfigurationInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD setName_1(l_name) CLASS UserEmailEventConfigurationInterface
   Break( JR_AbstractMethod( "setName" ) )
   RETURN NIL

    
METHOD jm2() CLASS UserEmailEventConfigurationInterface
   Break( JR_AbstractMethod( "getEventListenerClassPath" ) )
   RETURN NIL

    
METHOD jm3(l_eventListenerClassPath) CLASS UserEmailEventConfigurationInterface
   Break( JR_AbstractMethod( "setEventListenerClassPath" ) )
   RETURN NIL

    
METHOD log_0() CLASS UserEmailEventConfigurationInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



