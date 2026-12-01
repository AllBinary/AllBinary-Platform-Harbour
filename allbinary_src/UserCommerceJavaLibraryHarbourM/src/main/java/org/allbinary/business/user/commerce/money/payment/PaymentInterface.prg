// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentInterface INHERIT JObject
   METHOD jinit_PaymentInterface_0()
   METHOD setName_1(l_value)
   METHOD setType_1(l_value)
   METHOD setExpiration_1(l_value)
   METHOD setNumber_1(l_value)
   METHOD getId_0()
   METHOD getName_0()
   METHOD getType_0()
   METHOD getExpiration_0()
   METHOD getEncryption_0()
   METHOD getNumber_0()
   METHOD getLastFour_0()
   METHOD isDefault_0()
ENDCLASS

CREATE CLASS PaymentInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentInterface_jstatics
   RETURN Self

METHOD jinit_PaymentInterface_0() CLASS PaymentInterface
   RETURN Self

    
METHOD setName_1(l_value) CLASS PaymentInterface
   Break( JR_AbstractMethod( "setName" ) )
   RETURN NIL

    
METHOD setType_1(l_value) CLASS PaymentInterface
   Break( JR_AbstractMethod( "setType" ) )
   RETURN NIL

    
METHOD setExpiration_1(l_value) CLASS PaymentInterface
   Break( JR_AbstractMethod( "setExpiration" ) )
   RETURN NIL

    
METHOD setNumber_1(l_value) CLASS PaymentInterface
   Break( JR_AbstractMethod( "setNumber" ) )
   RETURN NIL

    
METHOD getId_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getId" ) )
   RETURN NIL

    
METHOD getName_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getType_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getType" ) )
   RETURN NIL

    
METHOD getExpiration_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getExpiration" ) )
   RETURN NIL

    
METHOD getEncryption_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getEncryption" ) )
   RETURN NIL

    
METHOD getNumber_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getNumber" ) )
   RETURN NIL

    
METHOD getLastFour_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "getLastFour" ) )
   RETURN NIL

    
METHOD isDefault_0() CLASS PaymentInterface
   Break( JR_AbstractMethod( "isDefault" ) )
   RETURN NIL



