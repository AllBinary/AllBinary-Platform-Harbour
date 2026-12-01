// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethodsInterface INHERIT JObject
   METHOD jinit_ShippingMethodsInterface_0()
   METHOD get_0()
   METHOD getShippingInterface_1(l_name)
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS ShippingMethodsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethodsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethodsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethodsInterface_jstatics
   RETURN Self

METHOD jinit_ShippingMethodsInterface_0() CLASS ShippingMethodsInterface
   RETURN Self

    
METHOD get_0() CLASS ShippingMethodsInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD getShippingInterface_1(l_name) CLASS ShippingMethodsInterface
   Break( JR_AbstractMethod( "getShippingInterface" ) )
   RETURN NIL

    
METHOD getDefault_0() CLASS ShippingMethodsInterface
   Break( JR_AbstractMethod( "getDefault" ) )
   RETURN NIL



