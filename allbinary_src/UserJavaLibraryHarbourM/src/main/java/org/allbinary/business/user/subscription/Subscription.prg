// Generated Code Do Not Modify
// package org.allbinary.business.user.subscription
#include "hbclass.ch"

CREATE CLASS Subscription INHERIT JObject
   METHOD initFields_Subscription()
   METHOD jinit_Subscription_0()
   METHOD isSubscribed_0()
ENDCLASS

CREATE CLASS Subscription_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Subscription_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Subscription_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Subscription_jstatics
   RETURN Self

METHOD initFields_Subscription() CLASS Subscription
   Subscription_jcls()
   RETURN Self

    
METHOD jinit_Subscription_0() CLASS Subscription
   ::JObject:jinit_JObject_0()
   ::initFields_Subscription()
   RETURN Self

    
METHOD isSubscribed_0() CLASS Subscription
        RETURN .T.



