// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS UpsShippingModule INHERIT JObject
   VAR f_name
   VAR f_description
   METHOD initFields_UpsShippingModule()
   METHOD jifaces()
   METHOD jinit_UpsShippingModule_0()
   METHOD getCost_1(l_order)
   METHOD getDescription_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS UpsShippingModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpsShippingModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpsShippingModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpsShippingModule_jstatics
   RETURN Self

METHOD initFields_UpsShippingModule() CLASS UpsShippingModule
   UpsShippingModule_jcls()
    ::f_name := e"UPS"
    ::f_description := e"Brown Mail"
   RETURN Self

METHOD jifaces() CLASS UpsShippingModule
   RETURN " ShippingInterface " + ::JObject:jifaces()

    
METHOD jinit_UpsShippingModule_0() CLASS UpsShippingModule
   ::JObject:jinit_JObject_0()
   ::initFields_UpsShippingModule()
   RETURN Self

    
METHOD getCost_1(l_order) CLASS UpsShippingModule
        RETURN Money():jinit_Money_0()

    
METHOD getDescription_0() CLASS UpsShippingModule
        RETURN Self:f_description

    
METHOD getName_0() CLASS UpsShippingModule
        RETURN Self:f_name



