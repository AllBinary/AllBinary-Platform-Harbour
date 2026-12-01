// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderData INHERIT JObject
   METHOD initFields_OrderData()
   METHOD jinit_OrderData_0()
ENDCLASS

CREATE CLASS OrderData_jstatics
   VAR f_ORDERS INIT e"ORDERS"
   VAR f_ORDER INIT e"ORDER"
   VAR f_ID INIT e"ORDER_ID"
   VAR f_CUSTOMERCOMMENT INIT e"ORDER_CUSTOMER_COMMENT"
   VAR f_CUSTOMERCANCELCOMMENT INIT e"ORDER_CUSTOMER_CANCEL_COMMENT"
   VAR f_STORECOMMENT INIT e"ORDER_STORE_COMMENT"
   VAR f_STORECANCELCOMMENT INIT e"ORDER_STORE_CANCEL_COMMENT"
   METHOD jclinit()
ENDCLASS

FUNCTION OrderData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderData_jstatics
   RETURN Self

METHOD initFields_OrderData() CLASS OrderData
   OrderData_jcls()
   RETURN Self

METHOD jinit_OrderData_0() CLASS OrderData
   ::JObject:jinit_JObject_0()
   ::initFields_OrderData()
   RETURN Self



