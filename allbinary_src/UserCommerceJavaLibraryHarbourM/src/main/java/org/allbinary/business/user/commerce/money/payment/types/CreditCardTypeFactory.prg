// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS CreditCardTypeFactory INHERIT JObject
   VAR f_VISA
   VAR f_MASTERCARD
   VAR f_DISCOVER
   VAR f_AMERICANEXPRESS
   METHOD initFields_CreditCardTypeFactory()
   METHOD jinit_CreditCardTypeFactory_0()
ENDCLASS

CREATE CLASS CreditCardTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CreditCardTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreditCardTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreditCardTypeFactory_jstatics
    ::f_instance := CreditCardTypeFactory():jinit_CreditCardTypeFactory_0()
   RETURN Self

METHOD initFields_CreditCardTypeFactory() CLASS CreditCardTypeFactory
   CreditCardTypeFactory_jcls()
    ::f_VISA := CreditCardType():jinit_CreditCardType_1( e"Visa" )
    ::f_MASTERCARD := CreditCardType():jinit_CreditCardType_1( e"MasterCard" )
    ::f_DISCOVER := CreditCardType():jinit_CreditCardType_1( e"Discover" )
    ::f_AMERICANEXPRESS := CreditCardType():jinit_CreditCardType_1( e"AMX" )
   RETURN Self

METHOD jinit_CreditCardTypeFactory_0() CLASS CreditCardTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CreditCardTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CreditCardTypeFactory_jstatics
        RETURN CreditCardTypeFactory_jcls():f_instance



