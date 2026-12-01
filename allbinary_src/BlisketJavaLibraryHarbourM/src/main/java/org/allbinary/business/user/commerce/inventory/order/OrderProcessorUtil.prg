// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderProcessorUtil INHERIT JObject
   VAR f_ORDER_PROCESSED
   METHOD initFields_OrderProcessorUtil()
   METHOD jinit_OrderProcessorUtil_0()
   METHOD process_2(l_userName, l_order)
ENDCLASS

CREATE CLASS OrderProcessorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OrderProcessorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderProcessorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderProcessorUtil_jstatics
    ::f_instance := OrderProcessorUtil():jinit_OrderProcessorUtil_0()
   RETURN Self

METHOD initFields_OrderProcessorUtil() CLASS OrderProcessorUtil
   OrderProcessorUtil_jcls()
    ::f_ORDER_PROCESSED := e"Order Processed"
   RETURN Self

METHOD jinit_OrderProcessorUtil_0() CLASS OrderProcessorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OrderProcessorUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OrderProcessorUtil_jstatics
        RETURN OrderProcessorUtil_jcls():f_instance

    
METHOD process_2(l_userName, l_order) CLASS OrderProcessorUtil
   LOCAL l_orderItems, l_orderHistory
        l_orderItems := OrderItemsEntity():jinit_OrderItemsEntity_0()
        l_orderHistory := OrderHistoryEntity():jinit_OrderHistoryEntity_0()
        l_order:setId_1( OrderIdGenerator():jinit_OrderIdGenerator_0():getNext_0() )
        l_orderItems:insert_2( l_userName, l_order )
        l_orderHistory:insert_2( l_userName, l_order )
        RETURN Self:f_ORDER_PROCESSED



