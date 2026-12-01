// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS UspsShippingModule INHERIT JObject
   VAR f_name
   VAR f_description
   METHOD initFields_UspsShippingModule()
   METHOD jifaces()
   METHOD jinit_UspsShippingModule_0()
   METHOD getCost_1(l_order)
   METHOD getDescription_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS UspsShippingModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UspsShippingModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UspsShippingModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UspsShippingModule_jstatics
   RETURN Self

METHOD initFields_UspsShippingModule() CLASS UspsShippingModule
   UspsShippingModule_jcls()
    ::f_name := e"USPS"
    ::f_description := e"Snail Mail"
   RETURN Self

METHOD jifaces() CLASS UspsShippingModule
   RETURN " ShippingInterface " + ::JObject:jifaces()

    
METHOD jinit_UspsShippingModule_0() CLASS UspsShippingModule
   ::JObject:jinit_JObject_0()
   ::initFields_UspsShippingModule()
   RETURN Self

    
METHOD getCost_1(l_order) CLASS UspsShippingModule
        RETURN Money():jinit_Money_0()

    
METHOD getDescription_0() CLASS UspsShippingModule
        RETURN Self:f_description

    
METHOD getName_0() CLASS UspsShippingModule
        RETURN Self:f_name



