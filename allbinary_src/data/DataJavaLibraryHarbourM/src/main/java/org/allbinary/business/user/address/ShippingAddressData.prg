// Generated Code Do Not Modify
// package org.allbinary.business.user.address
#include "hbclass.ch"

CREATE CLASS ShippingAddressData INHERIT JObject
   METHOD initFields_ShippingAddressData()
   METHOD jinit_ShippingAddressData_0()
ENDCLASS

CREATE CLASS ShippingAddressData_jstatics
   VAR f_SETTOBILLINGADDRESS INIT e"Set To Billing Address"
   VAR f_SELECT INIT e"Select Shipping Address"
   VAR f_SELECTNAME INIT e"SELECTSHIPPINGADDRESS"
   VAR f_MULTIPLE INIT e"SHIPPINGADDRESSES"
   VAR f_SHIPPINGADDRESSES INIT e"SHIPPINGADDRESSES"
   VAR f_SHIPPINGADDRESS INIT e"SHIPPINGADDRESS"
   VAR f_ID INIT e"SHIPPINGADDRESS_ID"
   VAR f_ADDRESS INIT e"SHIPPINGADDRESS_ADDRESS"
   VAR f_NAME INIT e"SHIPPINGADDRESS_NAME"
   VAR f_STREET INIT e"SHIPPINGADDRESS_STREET"
   VAR f_CITY INIT e"SHIPPINGADDRESS_CITY"
   VAR f_STATE INIT e"SHIPPINGADDRESS_STATE"
   VAR f_CODE INIT e"SHIPPINGADDRESS_CODE"
   VAR f_COUNTRY INIT e"SHIPPINGADDRESS_COUNTRY"
   VAR f_TAX INIT e"SHIPPINGADDRESS_TAX"
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressData_jstatics
   RETURN Self

METHOD initFields_ShippingAddressData() CLASS ShippingAddressData
   ShippingAddressData_jcls()
   RETURN Self

    
METHOD jinit_ShippingAddressData_0() CLASS ShippingAddressData
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingAddressData()
   RETURN Self



