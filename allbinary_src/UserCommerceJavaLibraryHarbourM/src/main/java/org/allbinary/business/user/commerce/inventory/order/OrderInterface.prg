// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderInterface INHERIT JObject
   METHOD jinit_OrderInterface_0()
   METHOD setShippingMethod_1(l_shippingType)
   METHOD setPaymentMethod_1(l_value)
   METHOD setSpecial_1(l_special)
   METHOD setStoreName_1(l_value)
   METHOD setUserComments_1(l_value)
   METHOD setUserCancelComments_1(l_value)
   METHOD setStoreComments_1(l_value)
   METHOD setStoreCancelComments_1(l_value)
   METHOD getBasket_0()
   METHOD getShippingMethod_0()
   METHOD getPaymentMethod_0()
   METHOD getSpecial_0()
   METHOD getId_0()
   METHOD getStoreName_0()
   METHOD getUserComments_0()
   METHOD getUserCancelComments_0()
   METHOD getStoreComments_0()
   METHOD getStoreCancelComments_0()
ENDCLASS

CREATE CLASS OrderInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderInterface_jstatics
   RETURN Self

METHOD jinit_OrderInterface_0() CLASS OrderInterface
   RETURN Self

    
METHOD setShippingMethod_1(l_shippingType) CLASS OrderInterface
   Break( JR_AbstractMethod( "setShippingMethod" ) )
   RETURN NIL

    
METHOD setPaymentMethod_1(l_value) CLASS OrderInterface
   Break( JR_AbstractMethod( "setPaymentMethod" ) )
   RETURN NIL

    
METHOD setSpecial_1(l_special) CLASS OrderInterface
   Break( JR_AbstractMethod( "setSpecial" ) )
   RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS OrderInterface
   Break( JR_AbstractMethod( "setStoreName" ) )
   RETURN NIL

    
METHOD setUserComments_1(l_value) CLASS OrderInterface
   Break( JR_AbstractMethod( "setUserComments" ) )
   RETURN NIL

    
METHOD setUserCancelComments_1(l_value) CLASS OrderInterface
   Break( JR_AbstractMethod( "setUserCancelComments" ) )
   RETURN NIL

    
METHOD setStoreComments_1(l_value) CLASS OrderInterface
   Break( JR_AbstractMethod( "setStoreComments" ) )
   RETURN NIL

    
METHOD setStoreCancelComments_1(l_value) CLASS OrderInterface
   Break( JR_AbstractMethod( "setStoreCancelComments" ) )
   RETURN NIL

    
METHOD getBasket_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getBasket" ) )
   RETURN NIL

    
METHOD getShippingMethod_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getShippingMethod" ) )
   RETURN NIL

    
METHOD getPaymentMethod_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getPaymentMethod" ) )
   RETURN NIL

    
METHOD getSpecial_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getSpecial" ) )
   RETURN NIL

    
METHOD getId_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getId" ) )
   RETURN NIL

    
METHOD getStoreName_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getStoreName" ) )
   RETURN NIL

    
METHOD getUserComments_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getUserComments" ) )
   RETURN NIL

    
METHOD getUserCancelComments_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getUserCancelComments" ) )
   RETURN NIL

    
METHOD getStoreComments_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getStoreComments" ) )
   RETURN NIL

    
METHOD getStoreCancelComments_0() CLASS OrderInterface
   Break( JR_AbstractMethod( "getStoreCancelComments" ) )
   RETURN NIL



