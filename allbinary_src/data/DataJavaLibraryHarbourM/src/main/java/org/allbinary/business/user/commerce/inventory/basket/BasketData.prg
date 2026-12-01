// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.basket
#include "hbclass.ch"

CREATE CLASS BasketData INHERIT JObject
   METHOD initFields_BasketData()
   METHOD jinit_BasketData_0()
ENDCLASS

CREATE CLASS BasketData_jstatics
   VAR f_BASKET INIT e"BASKET"
   VAR f_NAME INIT e"NAME"
   VAR f_BASKETREVIEW INIT e"BASKET_REVIEW"
   VAR f_TOTALWEIGHT INIT e"BASKET_TOTALWEIGTH"
   VAR f_ITEMTOTAL INIT e"BASKET_ITEMTOTAL"
   VAR f_ITEMTOTALINBASKET INIT e"BASKET_ITEMTOTALINBASKET"
   VAR f_SUBTOTAL INIT e"BASKET_SUBTOTAL"
   VAR f_ISEMPTY INIT e"BASKET_ISEMPTY"
   VAR f_INSERT INIT e"BASKET_INSERT"
   VAR f_DELETE INIT e"BASKET_DELETE"
   VAR f_ADJUST INIT e"BASKET_ADJUST"
   METHOD jclinit()
ENDCLASS

FUNCTION BasketData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketData_jstatics
   RETURN Self

METHOD initFields_BasketData() CLASS BasketData
   BasketData_jcls()
   RETURN Self

    
METHOD jinit_BasketData_0() CLASS BasketData
   ::JObject:jinit_JObject_0()
   ::initFields_BasketData()
   RETURN Self



