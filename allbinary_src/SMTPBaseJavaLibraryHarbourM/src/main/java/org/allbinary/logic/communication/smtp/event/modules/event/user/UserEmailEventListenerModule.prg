// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event.modules.event.user
#include "hbclass.ch"

CREATE CLASS UserEmailEventListenerModule INHERIT JObject
   VAR f_logUtil
   VAR f_userInterface
   MESSAGE initFields_UserEmailEventListenerModule METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventListenerModule_1 METHOD jm2(l_userInterface)
   METHOD onEmailSendFailure_1(l_emailEvent)
   METHOD onEmailSendRequest_1(l_emailEvent)
ENDCLASS

CREATE CLASS UserEmailEventListenerModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventListenerModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventListenerModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventListenerModule_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventListenerModule
   UserEmailEventListenerModule_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventListenerModule
   RETURN " UserEmailEventListenerInterface " + ::JObject:jifaces()

    
METHOD jm2(l_userInterface) CLASS UserEmailEventListenerModule
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventListenerModule()
        Self:f_userInterface := l_userInterface
   RETURN Self

    
METHOD onEmailSendFailure_1(l_emailEvent) CLASS UserEmailEventListenerModule
   LOCAL l_to, l_email
        l_to := Self:f_userInterface:getSecondaryEmail_0()
        l_email := BasicEmail():jinit_BasicEmail_2( l_emailEvent:getEmailInfo_0(), l_to )
        EmailQueueFactory_jcls():getInstance_0():offer_1( l_email:getEmail_0() )
    RETURN NIL

    
METHOD onEmailSendRequest_1(l_emailEvent) CLASS UserEmailEventListenerModule
   LOCAL l_to, l_email
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( ( e"Add Email To Que For Sending: " + l_emailEvent:toString_0() ), Self, e"onEmailSendRequest" )
        ENDIF
        l_to := Self:f_userInterface:getMainEmail_0()
        l_email := BasicEmail():jinit_BasicEmail_2( l_emailEvent:getEmailInfo_0(), l_to )
        EmailQueueFactory_jcls():getInstance_0():offer_1( l_email:getEmail_0() )
    RETURN NIL



