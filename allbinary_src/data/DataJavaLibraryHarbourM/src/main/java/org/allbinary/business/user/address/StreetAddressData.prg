// Generated Code Do Not Modify
// package org.allbinary.business.user.address
#include "hbclass.ch"

CREATE CLASS StreetAddressData INHERIT JObject
   METHOD initFields_StreetAddressData()
   METHOD jinit_StreetAddressData_0()
ENDCLASS

CREATE CLASS StreetAddressData_jstatics
   VAR f_MAX INIT 255
   VAR f_MIN INIT 0
   VAR f_FORM INIT e"FORM"
   VAR f_STATES INIT e"STATES"
   VAR f_NUMBEROFADDRESSES INIT e"STREETADDRESS_NUMBEROFADDRESSES"
   VAR f_ID INIT e"STREETADDRESS_ID"
   VAR f_DEFAULT INIT e"STREETADDRESS_DEFAULT_ADDRESS"
   VAR f_ADDRESS INIT e"STREETADDRESS_ADDRESS"
   VAR f_NAME INIT e"STREETADDRESS_NAME"
   VAR f_STREET INIT e"STREETADDRESS_STREET"
   VAR f_CITY INIT e"STREETADDRESS_CITY"
   VAR f_STATE INIT e"STREETADDRESS_STATE"
   VAR f_CODE INIT e"STREETADDRESS_CODE"
   VAR f_COUNTRY INIT e"STREETADDRESS_COUNTRY"
   METHOD jclinit()
ENDCLASS

FUNCTION StreetAddressData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StreetAddressData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StreetAddressData_jstatics
   RETURN Self

METHOD initFields_StreetAddressData() CLASS StreetAddressData
   StreetAddressData_jcls()
   RETURN Self

    
METHOD jinit_StreetAddressData_0() CLASS StreetAddressData
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddressData()
   RETURN Self



