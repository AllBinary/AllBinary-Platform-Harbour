// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventsConfigurationInterface INHERIT JObject
   MESSAGE jinit_UserEmailEventsConfigurati_7508a5ee54 METHOD jm1()
   MESSAGE getEventConfigurationHashMap_0 METHOD jm2()
   MESSAGE addUserEmailEventConfiguration_1 METHOD jm3(l_userEmailEventConfigurationInterface)
   METHOD getEventListener_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
ENDCLASS

CREATE CLASS UserEmailEventsConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventsConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventsConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventsConfigurationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventsConfigurationInterface
   RETURN Self

    
METHOD jm2() CLASS UserEmailEventsConfigurationInterface
   Break( JR_AbstractMethod( "getEventConfigurationHashMap" ) )
   RETURN NIL

    
METHOD jm3(l_userEmailEventConfigurationInterface) CLASS UserEmailEventsConfigurationInterface
   Break( JR_AbstractMethod( "addUserEmailEventConfiguration" ) )
   RETURN NIL

    
METHOD getEventListener_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) CLASS UserEmailEventsConfigurationInterface
   Break( JR_AbstractMethod( "getEventListener" ) )
   RETURN NIL



