// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user
#include "hbclass.ch"

CREATE CLASS UserEmailConfigurationInterface INHERIT JObject
   MESSAGE jinit_UserEmailConfigurationInterface_0 METHOD jm1()
   MESSAGE getUserEmailEventsConfigurationInterface_0 METHOD jm2()
   MESSAGE setUserEmailEventsConfigurationInterface_1 METHOD jm3(l_emailEventsConfigurationInterface)
ENDCLASS

CREATE CLASS UserEmailConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailConfigurationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailConfigurationInterface
   RETURN Self

    
METHOD jm2() CLASS UserEmailConfigurationInterface
   Break( JR_AbstractMethod( "getUserEmailEventsConfigurationInterface" ) )
   RETURN NIL

    
METHOD jm3(l_emailEventsConfigurationInterface) CLASS UserEmailConfigurationInterface
   Break( JR_AbstractMethod( "setUserEmailEventsConfigurationInterface" ) )
   RETURN NIL



