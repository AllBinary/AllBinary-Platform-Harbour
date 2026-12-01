// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethodData INHERIT JObject
   METHOD initFields_ShippingMethodData()
   METHOD jinit_ShippingMethodData_0()
ENDCLASS

CREATE CLASS ShippingMethodData_jstatics
   VAR f_DESCRIPTION INIT e"SHIPPINGMETHOD_DESCRIPTION"
   VAR f_DEFAULT INIT e"SHIPPINGMETHOD_DEFAULT"
   VAR f_NAME INIT e"SHIPPINGMETHOD_NAME"
   VAR f_GROUP INIT e"SHIPPINGMETHOD_GROUP"
   VAR f_COST INIT e"SHIPPINGMETHOD_COST"
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethodData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethodData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethodData_jstatics
   RETURN Self

METHOD initFields_ShippingMethodData() CLASS ShippingMethodData
   ShippingMethodData_jcls()
   RETURN Self

    
METHOD jinit_ShippingMethodData_0() CLASS ShippingMethodData
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingMethodData()
   RETURN Self



