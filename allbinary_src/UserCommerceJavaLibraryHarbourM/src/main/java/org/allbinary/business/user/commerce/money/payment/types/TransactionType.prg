// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS TransactionType INHERIT JObject
   VAR f_name
   METHOD initFields_TransactionType()
   METHOD jinit_TransactionType_1(l_name)
   METHOD isEqual_1(l_transactionType)
   METHOD toString_0()
ENDCLASS

CREATE CLASS TransactionType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransactionType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionType_jstatics
   RETURN Self

METHOD initFields_TransactionType() CLASS TransactionType
   TransactionType_jcls()
   RETURN Self

    
METHOD jinit_TransactionType_1(l_name) CLASS TransactionType
   ::JObject:jinit_JObject_0()
   ::initFields_TransactionType()
        Self:f_name := l_name
   RETURN Self

    
METHOD isEqual_1(l_transactionType) CLASS TransactionType
        IF ( ::toString_0():compareTo_1( l_transactionType:toString_0() ) == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS TransactionType
        RETURN Self:f_name



