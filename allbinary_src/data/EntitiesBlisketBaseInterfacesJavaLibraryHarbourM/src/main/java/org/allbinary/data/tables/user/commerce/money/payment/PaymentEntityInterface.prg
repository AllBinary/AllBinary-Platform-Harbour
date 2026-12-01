// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PaymentEntityInterface_0()
   METHOD getLastId_1(l_userName)
   METHOD setDefault_2(l_userName, l_index)
   METHOD getDefault_1(l_userName)
   METHOD get_1(l_userName)
   METHOD add_2(l_userName, l_paymentInterface)
   METHOD remove_2(l_userName, l_index)
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS PaymentEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PaymentEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_PaymentEntityInterface_0() CLASS PaymentEntityInterface
   RETURN Self

    
METHOD getLastId_1(l_userName) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "getLastId" ) )
   RETURN NIL

    
METHOD setDefault_2(l_userName, l_index) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "setDefault" ) )
   RETURN NIL

    
METHOD getDefault_1(l_userName) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "getDefault" ) )
   RETURN NIL

    
METHOD get_1(l_userName) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD add_2(l_userName, l_paymentInterface) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD remove_2(l_userName, l_index) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS PaymentEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL



