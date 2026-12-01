// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS OrderItemInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_OrderItemInterface_0()
   METHOD setGroup_1(l_value)
   METHOD setTax_1(l_value)
   METHOD setShippingType_1(l_value)
   METHOD setShippingCost_1(l_value)
   METHOD setShippingAddress_1(l_value)
   METHOD setSpecial_1(l_value)
   METHOD getGroup_0()
   METHOD getTax_0()
   METHOD getShippingType_0()
   METHOD getShippingCost_0()
   METHOD getShippingAddress_0()
   METHOD getSpecial_0()
ENDCLASS

CREATE CLASS OrderItemInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS OrderItemInterface
   RETURN " ItemInterface " + ::JObject:jifaces()

METHOD jinit_OrderItemInterface_0() CLASS OrderItemInterface
   RETURN Self

    
METHOD setGroup_1(l_value) CLASS OrderItemInterface
   Break( JR_AbstractMethod( "setGroup" ) )
   RETURN NIL

    
METHOD setTax_1(l_value) CLASS OrderItemInterface
   Break( JR_AbstractMethod( "setTax" ) )
   RETURN NIL

    
METHOD setShippingType_1(l_value) CLASS OrderItemInterface
   Break( JR_AbstractMethod( "setShippingType" ) )
   RETURN NIL

    
METHOD setShippingCost_1(l_value) CLASS OrderItemInterface
   Break( JR_AbstractMethod( "setShippingCost" ) )
   RETURN NIL

    
METHOD setShippingAddress_1(l_value) CLASS OrderItemInterface
   Break( JR_AbstractMethod( "setShippingAddress" ) )
   RETURN NIL

    
METHOD setSpecial_1(l_value) CLASS OrderItemInterface
   Break( JR_AbstractMethod( "setSpecial" ) )
   RETURN NIL

    
METHOD getGroup_0() CLASS OrderItemInterface
   Break( JR_AbstractMethod( "getGroup" ) )
   RETURN NIL

    
METHOD getTax_0() CLASS OrderItemInterface
   Break( JR_AbstractMethod( "getTax" ) )
   RETURN NIL

    
METHOD getShippingType_0() CLASS OrderItemInterface
   Break( JR_AbstractMethod( "getShippingType" ) )
   RETURN NIL

    
METHOD getShippingCost_0() CLASS OrderItemInterface
   Break( JR_AbstractMethod( "getShippingCost" ) )
   RETURN NIL

    
METHOD getShippingAddress_0() CLASS OrderItemInterface
   Break( JR_AbstractMethod( "getShippingAddress" ) )
   RETURN NIL

    
METHOD getSpecial_0() CLASS OrderItemInterface
   Break( JR_AbstractMethod( "getSpecial" ) )
   RETURN NIL



