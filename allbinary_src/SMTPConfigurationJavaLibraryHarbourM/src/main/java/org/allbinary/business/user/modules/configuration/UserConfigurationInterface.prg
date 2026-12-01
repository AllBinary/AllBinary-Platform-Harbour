// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.configuration
#include "hbclass.ch"

CREATE CLASS UserConfigurationInterface INHERIT JObject
   METHOD jinit_UserConfigurationInterface_0()
   METHOD getUserEmailConfigurationInterface_0()
   METHOD setUserEmailConfigurationInterface_1(l_userEmailConfigurationInterface)
   METHOD getTimeCreated_0()
   METHOD getTimeLastModified_0()
   METHOD setTimeCreated_1(l_timeCreated)
   METHOD setTimeLastModified_1(l_timeLastModified)
ENDCLASS

CREATE CLASS UserConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserConfigurationInterface_jstatics
   RETURN Self

METHOD jinit_UserConfigurationInterface_0() CLASS UserConfigurationInterface
   RETURN Self

    
METHOD getUserEmailConfigurationInterface_0() CLASS UserConfigurationInterface
   Break( JR_AbstractMethod( "getUserEmailConfigurationInterface" ) )
   RETURN NIL

    
METHOD setUserEmailConfigurationInterface_1(l_userEmailConfigurationInterface) CLASS UserConfigurationInterface
   Break( JR_AbstractMethod( "setUserEmailConfigurationInterface" ) )
   RETURN NIL

    
METHOD getTimeCreated_0() CLASS UserConfigurationInterface
   Break( JR_AbstractMethod( "getTimeCreated" ) )
   RETURN NIL

    
METHOD getTimeLastModified_0() CLASS UserConfigurationInterface
   Break( JR_AbstractMethod( "getTimeLastModified" ) )
   RETURN NIL

    
METHOD setTimeCreated_1(l_timeCreated) CLASS UserConfigurationInterface
   Break( JR_AbstractMethod( "setTimeCreated" ) )
   RETURN NIL

    
METHOD setTimeLastModified_1(l_timeLastModified) CLASS UserConfigurationInterface
   Break( JR_AbstractMethod( "setTimeLastModified" ) )
   RETURN NIL



