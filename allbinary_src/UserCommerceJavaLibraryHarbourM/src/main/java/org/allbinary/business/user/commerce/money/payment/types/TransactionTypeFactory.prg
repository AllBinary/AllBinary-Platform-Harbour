// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS TransactionTypeFactory INHERIT JObject
   VAR f_SALE
   VAR f_CREDIT
   VAR f_AUTHORIZATION
   VAR f_DELAYEDCAPTURE
   VAR f_VOID
   VAR f_INQUIRY
   METHOD initFields_TransactionTypeFactory()
   METHOD jinit_TransactionTypeFactory_0()
ENDCLASS

CREATE CLASS TransactionTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransactionTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionTypeFactory_jstatics
    ::f_instance := TransactionTypeFactory():jinit_TransactionTypeFactory_0()
   RETURN Self

METHOD initFields_TransactionTypeFactory() CLASS TransactionTypeFactory
   TransactionTypeFactory_jcls()
    ::f_SALE := TransactionType():jinit_TransactionType_1( e"Sale" )
    ::f_CREDIT := TransactionType():jinit_TransactionType_1( e"Credit" )
    ::f_AUTHORIZATION := TransactionType():jinit_TransactionType_1( e"Authorization" )
    ::f_DELAYEDCAPTURE := TransactionType():jinit_TransactionType_1( e"Delayed Capture" )
    ::f_VOID := TransactionType():jinit_TransactionType_1( e"Void" )
    ::f_INQUIRY := TransactionType():jinit_TransactionType_1( e"Inquiry" )
   RETURN Self

METHOD jinit_TransactionTypeFactory_0() CLASS TransactionTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransactionTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TransactionTypeFactory_jstatics
        RETURN TransactionTypeFactory_jcls():f_instance



