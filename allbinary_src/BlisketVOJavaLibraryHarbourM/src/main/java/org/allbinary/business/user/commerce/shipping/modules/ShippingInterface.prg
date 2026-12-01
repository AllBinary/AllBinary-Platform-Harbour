// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS ShippingInterface INHERIT JObject
   METHOD jinit_ShippingInterface_0()
   METHOD getCost_1(l_order)
   METHOD getName_0()
   METHOD getDescription_0()
ENDCLASS

CREATE CLASS ShippingInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingInterface_jstatics
   RETURN Self

METHOD jinit_ShippingInterface_0() CLASS ShippingInterface
   RETURN Self

    
METHOD getCost_1(l_order) CLASS ShippingInterface
   Break( JR_AbstractMethod( "getCost" ) )
   RETURN NIL

    
METHOD getName_0() CLASS ShippingInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getDescription_0() CLASS ShippingInterface
   Break( JR_AbstractMethod( "getDescription" ) )
   RETURN NIL



