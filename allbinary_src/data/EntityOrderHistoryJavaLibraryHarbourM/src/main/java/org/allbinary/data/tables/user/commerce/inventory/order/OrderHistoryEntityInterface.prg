// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderHistoryEntityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_OrderHistoryEntityInterface_0()
   METHOD insert_2(l_userName, l_order)
   METHOD setStatus_2(l_orderId, l_status)
   METHOD setPaymentMethod_2(l_orderId, l_status)
   METHOD getStoreOrders_1(l_storeFrontInterface)
   METHOD getOrders_1(l_userName)
   METHOD getOrders_3(l_status, l_fromDate, l_toDate)
   METHOD getOrder_1(l_id)
   METHOD update_2(l_whereHashMap, l_orderHashMap)
ENDCLASS

CREATE CLASS OrderHistoryEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS OrderHistoryEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jinit_OrderHistoryEntityInterface_0() CLASS OrderHistoryEntityInterface
   RETURN Self

    
METHOD insert_2(l_userName, l_order) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD setStatus_2(l_orderId, l_status) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "setStatus" ) )
   RETURN NIL

    
METHOD setPaymentMethod_2(l_orderId, l_status) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "setPaymentMethod" ) )
   RETURN NIL

    
METHOD getStoreOrders_1(l_storeFrontInterface) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "getStoreOrders" ) )
   RETURN NIL

    
METHOD getOrders_1(l_userName) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "getOrders" ) )
   RETURN NIL

    
METHOD getOrders_3(l_status, l_fromDate, l_toDate) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "getOrders" ) )
   RETURN NIL

    
METHOD getOrder_1(l_id) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "getOrder" ) )
   RETURN NIL

    
METHOD update_2(l_whereHashMap, l_orderHashMap) CLASS OrderHistoryEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



