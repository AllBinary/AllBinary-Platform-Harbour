// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS TenderTypeFactory INHERIT JObject
   VAR f_CREDITCARD
   VAR f_CHECK
   VAR f_ACH
   METHOD initFields_TenderTypeFactory()
   METHOD jinit_TenderTypeFactory_0()
ENDCLASS

CREATE CLASS TenderTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TenderTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TenderTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TenderTypeFactory_jstatics
    ::f_instance := TenderTypeFactory():jinit_TenderTypeFactory_0()
   RETURN Self

METHOD initFields_TenderTypeFactory() CLASS TenderTypeFactory
   TenderTypeFactory_jcls()
    ::f_CREDITCARD := TenderType():jinit_TenderType_1( e"Credit Card" )
    ::f_CHECK := TenderType():jinit_TenderType_1( e"Check" )
    ::f_ACH := TenderType():jinit_TenderType_1( e"Ach" )
   RETURN Self

METHOD jinit_TenderTypeFactory_0() CLASS TenderTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TenderTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TenderTypeFactory_jstatics
        RETURN TenderTypeFactory_jcls():f_instance



