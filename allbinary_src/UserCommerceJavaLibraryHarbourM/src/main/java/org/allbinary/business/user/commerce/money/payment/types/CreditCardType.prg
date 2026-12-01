// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS CreditCardType INHERIT JObject
   VAR f_name
   METHOD initFields_CreditCardType()
   METHOD jinit_CreditCardType_1(l_cardType)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CreditCardType_jstatics
   VAR f_MAXLEN INIT 19
   METHOD jclinit()
ENDCLASS

FUNCTION CreditCardType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CreditCardType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CreditCardType_jstatics
   RETURN Self

METHOD initFields_CreditCardType() CLASS CreditCardType
   CreditCardType_jcls()
   RETURN Self

    
METHOD jinit_CreditCardType_1(l_cardType) CLASS CreditCardType
   ::JObject:jinit_JObject_0()
   ::initFields_CreditCardType()
        Self:f_name := l_cardType
   RETURN Self

    
METHOD toString_0() CLASS CreditCardType
        RETURN Self:f_name



