// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS TransactionEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TransactionEntityInterface_0()
   METHOD remove_2(l_userName, l_orderNumber)
   METHOD add_3(l_userName, l_orderNumber, l_paymentTransactionInterface)
ENDCLASS

CREATE CLASS TransactionEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransactionEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransactionEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_TransactionEntityInterface_0() CLASS TransactionEntityInterface
   RETURN Self

    
METHOD remove_2(l_userName, l_orderNumber) CLASS TransactionEntityInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL

    
METHOD add_3(l_userName, l_orderNumber, l_paymentTransactionInterface) CLASS TransactionEntityInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL



