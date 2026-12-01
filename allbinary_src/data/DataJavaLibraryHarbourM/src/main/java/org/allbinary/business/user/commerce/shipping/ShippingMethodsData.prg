// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethodsData INHERIT JObject
   METHOD initFields_ShippingMethodsData()
   METHOD jinit_ShippingMethodsData_0()
ENDCLASS

CREATE CLASS ShippingMethodsData_jstatics
   VAR f_SHIPPINGMETHODSORDERSUMMARIES INIT e"SHIPPINGMETHODS_ORDERSUMMARIES"
   VAR f_SHIPPINGMETHODORDERSUMMARY INIT e"SHIPPINGMETHOD_ORDERSUMMARY"
   VAR f_SHIPPINGMETHODS INIT e"SHIPPINGMETHODS"
   VAR f_NAME INIT e"SHIPPINGMETHODS_NAME"
   VAR f_SHIPPINGCOST INIT e"SHIPPINGMETHOD_SHIPPINGCOST"
   VAR f_TAXRATE INIT e"SHIPPINGMETHOD_TAXRATE"
   VAR f_SUBTOTAL INIT e"SHIPPINGMETHOD_SUBTOTAL"
   VAR f_TAX INIT e"SHIPPINGMETHOD_TAX"
   VAR f_TOTAL INIT e"SHIPPINGMETHOD_TOTAL"
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethodsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethodsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethodsData_jstatics
   RETURN Self

METHOD initFields_ShippingMethodsData() CLASS ShippingMethodsData
   ShippingMethodsData_jcls()
   RETURN Self

METHOD jinit_ShippingMethodsData_0() CLASS ShippingMethodsData
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingMethodsData()
   RETURN Self



