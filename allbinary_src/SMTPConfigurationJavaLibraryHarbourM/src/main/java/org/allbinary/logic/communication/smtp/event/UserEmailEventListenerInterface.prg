// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventListenerInterface_0 METHOD jm1()
   METHOD onEmailSendRequest_1(l_userEmailInfoEvent)
ENDCLASS

CREATE CLASS UserEmailEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS UserEmailEventListenerInterface
   RETURN " EventListener " + ::JObject:jifaces()

METHOD jm1() CLASS UserEmailEventListenerInterface
   RETURN Self

    
METHOD onEmailSendRequest_1(l_userEmailInfoEvent) CLASS UserEmailEventListenerInterface
   Break( JR_AbstractMethod( "onEmailSendRequest" ) )
   RETURN NIL



