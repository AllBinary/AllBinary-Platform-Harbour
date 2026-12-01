// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventListenerFactory INHERIT JObject
   MESSAGE initFields_UserEmailEventListenerFactory METHOD jm1()
   MESSAGE jinit_UserEmailEventListenerFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS UserEmailEventListenerFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface)
ENDCLASS

FUNCTION UserEmailEventListenerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventListenerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventListenerFactory_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventListenerFactory
   UserEmailEventListenerFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS UserEmailEventListenerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventListenerFactory()
   RETURN Self

    
METHOD getInstance_3(l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface) CLASS UserEmailEventListenerFactory_jstatics
   LOCAL l_params, l_classes
        l_params := JR_NewArray( 1, NIL )
        l_classes := JR_NewArray( 1, NIL )
        l_classes[ 1 ] := JR_ClassOf( "UserInterface" )
        l_params[ 1 ] := l_userInterface
        RETURN AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, l_userEmailEventConfigurationInterface:getEventListenerClassPath_0(), l_classes, l_params )



