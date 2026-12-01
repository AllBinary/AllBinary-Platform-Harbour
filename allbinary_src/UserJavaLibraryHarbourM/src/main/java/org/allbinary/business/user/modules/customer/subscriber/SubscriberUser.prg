// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.customer.subscriber
#include "hbclass.ch"

CREATE CLASS SubscriberUser INHERIT User
   VAR f_subscription
   METHOD initFields_SubscriberUser()
   METHOD jinit_SubscriberUser_0()
   METHOD jinit_SubscriberUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
   METHOD isSessionValid_0()
ENDCLASS

CREATE CLASS SubscriberUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SubscriberUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SubscriberUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SubscriberUser_jstatics
   RETURN Self

METHOD initFields_SubscriberUser() CLASS SubscriberUser
   SubscriberUser_jcls()
   RETURN Self

    
METHOD jinit_SubscriberUser_0() CLASS SubscriberUser
        ::User:jinit_User_0(  )
        ::initFields_SubscriberUser()
        Self:f_subscription := Subscription():jinit_Subscription_0()
   RETURN Self

    
METHOD jinit_SubscriberUser_1(l_userHashMap) CLASS SubscriberUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_SubscriberUser()
        Self:f_subscription := Subscription():jinit_Subscription_0()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS SubscriberUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS SubscriberUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL

    
METHOD isSessionValid_0() CLASS SubscriberUser
        RETURN Self:f_subscription:isSubscribed_0()



