// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.customer.subscriber
#include "hbclass.ch"

CREATE CLASS SubscriberUserFactory INHERIT JObject
   METHOD initFields_SubscriberUserFactory()
   METHOD jifaces()
   METHOD jinit_SubscriberUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS SubscriberUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SubscriberUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SubscriberUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SubscriberUserFactory_jstatics
   RETURN Self

METHOD initFields_SubscriberUserFactory() CLASS SubscriberUserFactory
   SubscriberUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SubscriberUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_SubscriberUserFactory_0() CLASS SubscriberUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SubscriberUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS SubscriberUserFactory
        RETURN SubscriberUser():jinit_SubscriberUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS SubscriberUserFactory
        RETURN SubscriberUser():jinit_SubscriberUser_1( l_hashMap )



