// Generated Code Do Not Modify
// package org.allbinary.business.user.address
#include "hbclass.ch"

CREATE CLASS BillingAddressData INHERIT JObject
   METHOD initFields_BillingAddressData()
   METHOD jinit_BillingAddressData_0()
ENDCLASS

CREATE CLASS BillingAddressData_jstatics
   VAR f_MAX INIT 255
   VAR f_MIN INIT 0
   VAR f_MULTIPLE INIT e"BILLINGADDRESSES"
   VAR f_STATES INIT e"BILLINGADDRESS_STATES"
   VAR f_SETTOSHIPPINGADDRESS INIT e"Set To Shipping Address"
   VAR f_SELECT INIT e"Select Billing Address"
   VAR f_SETTOSHIPPINGADDRESSNAME INIT e"SETTOSHIPPINGADDRESS"
   VAR f_BILLINGADDRESSES INIT e"BILLINGADDRESSES"
   VAR f_BILLINGADDRESS INIT e"BILLINGADDRESS"
   VAR f_ID INIT e"BILLINGADDRESS_ID"
   VAR f_ADDRESS INIT e"BILLINGADDRESS_ADDRESS"
   VAR f_NAME INIT e"BILLINGADDRESS_NAME"
   VAR f_STREET INIT e"BILLINGADDRESS_STREET"
   VAR f_CITY INIT e"BILLINGADDRESS_CITY"
   VAR f_STATE INIT e"BILLINGADDRESS_STATE"
   VAR f_CODE INIT e"BILLINGADDRESS_CODE"
   VAR f_COUNTRY INIT e"BILLINGADDRESS_COUNTRY"
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressData_jstatics
   RETURN Self

METHOD initFields_BillingAddressData() CLASS BillingAddressData
   BillingAddressData_jcls()
   RETURN Self

    
METHOD jinit_BillingAddressData_0() CLASS BillingAddressData
   ::JObject:jinit_JObject_0()
   ::initFields_BillingAddressData()
   RETURN Self



