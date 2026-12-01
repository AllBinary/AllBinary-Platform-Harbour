// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event.modules.log
#include "hbclass.ch"

CREATE CLASS LogUserEmailEventListenerModule INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_LogUserEmailEventListenerModule METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_LogUserEmailEventListenerModule_0 METHOD jm2()
   METHOD onEmailSendRequest_1(l_userEmailInfoEvent)
ENDCLASS

CREATE CLASS LogUserEmailEventListenerModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogUserEmailEventListenerModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogUserEmailEventListenerModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogUserEmailEventListenerModule_jstatics
   RETURN Self

METHOD jm1() CLASS LogUserEmailEventListenerModule
   LogUserEmailEventListenerModule_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS LogUserEmailEventListenerModule
   RETURN " UserEmailEventListenerInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS LogUserEmailEventListenerModule
   ::JObject:jinit_JObject_0()
   ::initFields_LogUserEmailEventListenerModule()
   RETURN Self

    
METHOD onEmailSendRequest_1(l_userEmailInfoEvent) CLASS LogUserEmailEventListenerModule
   LOCAL l_message
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_message := ( e"Logging EmailEvent - Temporary Listener for debugging.\n\n" + l_userEmailInfoEvent:toString_0() )
            Self:f_logUtil:putF_3( l_message, Self, e"onEmailSendRequest" )
        ENDIF
    RETURN NIL



