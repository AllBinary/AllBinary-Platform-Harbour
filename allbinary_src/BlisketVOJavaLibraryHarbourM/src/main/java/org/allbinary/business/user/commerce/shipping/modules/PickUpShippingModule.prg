// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS PickUpShippingModule INHERIT JObject
   VAR f_commonStrings
   VAR f_name
   VAR f_description
   METHOD initFields_PickUpShippingModule()
   METHOD jifaces()
   METHOD jinit_PickUpShippingModule_0()
   METHOD getCost_1(l_order)
   METHOD getDescription_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS PickUpShippingModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickUpShippingModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickUpShippingModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickUpShippingModule_jstatics
   RETURN Self

METHOD initFields_PickUpShippingModule() CLASS PickUpShippingModule
   PickUpShippingModule_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_name := e"No Shipping (For Pickup Orders Only)"
    ::f_description := e"This shipping method is for pickup orders only."
   RETURN Self

METHOD jifaces() CLASS PickUpShippingModule
   RETURN " ShippingInterface " + ::JObject:jifaces()

    
METHOD jinit_PickUpShippingModule_0() CLASS PickUpShippingModule
   ::JObject:jinit_JObject_0()
   ::initFields_PickUpShippingModule()
   RETURN Self

    
METHOD getCost_1(l_order) CLASS PickUpShippingModule
        RETURN Money():jinit_Money_0()

    
METHOD getDescription_0() CLASS PickUpShippingModule
        RETURN Self:f_description

    
METHOD getName_0() CLASS PickUpShippingModule
        RETURN Self:f_name



