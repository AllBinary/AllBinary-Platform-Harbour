// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_OrderItemsEntityInterface_0()
   METHOD setStatus_3(l_orderId, l_groupId, l_status)
   METHOD isEverythingShipped_1(l_orderId)
   METHOD getBasketReview_1(l_orderId)
   METHOD insert_2(l_userName, l_order)
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS OrderItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS OrderItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_OrderItemsEntityInterface_0() CLASS OrderItemsEntityInterface
   RETURN Self

    
METHOD setStatus_3(l_orderId, l_groupId, l_status) CLASS OrderItemsEntityInterface
   Break( JR_AbstractMethod( "setStatus" ) )
   RETURN NIL

    
METHOD isEverythingShipped_1(l_orderId) CLASS OrderItemsEntityInterface
   Break( JR_AbstractMethod( "isEverythingShipped" ) )
   RETURN NIL

    
METHOD getBasketReview_1(l_orderId) CLASS OrderItemsEntityInterface
   Break( JR_AbstractMethod( "getBasketReview" ) )
   RETURN NIL

    
METHOD insert_2(l_userName, l_order) CLASS OrderItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS OrderItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL



