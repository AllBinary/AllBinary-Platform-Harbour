// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS FedExShippingModule INHERIT JObject
   VAR f_name
   VAR f_description
   METHOD initFields_FedExShippingModule()
   METHOD jifaces()
   METHOD jinit_FedExShippingModule_0()
   METHOD getCost_1(l_order)
   METHOD getDescription_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS FedExShippingModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FedExShippingModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FedExShippingModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FedExShippingModule_jstatics
   RETURN Self

METHOD initFields_FedExShippingModule() CLASS FedExShippingModule
   FedExShippingModule_jcls()
    ::f_name := e"FedEx"
    ::f_description := e"Fast Mail"
   RETURN Self

METHOD jifaces() CLASS FedExShippingModule
   RETURN " ShippingInterface " + ::JObject:jifaces()

    
METHOD jinit_FedExShippingModule_0() CLASS FedExShippingModule
   ::JObject:jinit_JObject_0()
   ::initFields_FedExShippingModule()
   RETURN Self

    
METHOD getCost_1(l_order) CLASS FedExShippingModule
        RETURN Money():jinit_Money_0()

    
METHOD getDescription_0() CLASS FedExShippingModule
        RETURN Self:f_description

    
METHOD getName_0() CLASS FedExShippingModule
        RETURN Self:f_name



