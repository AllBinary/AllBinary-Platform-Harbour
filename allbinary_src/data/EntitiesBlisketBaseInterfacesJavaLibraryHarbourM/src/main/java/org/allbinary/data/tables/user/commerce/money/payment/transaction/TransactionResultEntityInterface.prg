// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS TransactionResultEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_TransactionResultEntityInterface_0 METHOD jm1()
   MESSAGE getTransactionResultInterface_1 METHOD jm2(l_orderNumber)
   METHOD remove_2(l_userName, l_orderNumber)
   METHOD add_3(l_userName, l_orderNumber, l_resultInterface)
ENDCLASS

CREATE CLASS TransactionResultEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransactionResultEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionResultEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionResultEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TransactionResultEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS TransactionResultEntityInterface
   RETURN Self

    
METHOD jm2(l_orderNumber) CLASS TransactionResultEntityInterface
   Break( JR_AbstractMethod( "getTransactionResultInterface" ) )
   RETURN NIL

    
METHOD remove_2(l_userName, l_orderNumber) CLASS TransactionResultEntityInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL

    
METHOD add_3(l_userName, l_orderNumber, l_resultInterface) CLASS TransactionResultEntityInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL



