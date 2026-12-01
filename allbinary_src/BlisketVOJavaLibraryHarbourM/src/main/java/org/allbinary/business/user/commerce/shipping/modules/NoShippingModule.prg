// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS NoShippingModule INHERIT JObject
   VAR f_commonStrings
   VAR f_name
   VAR f_description
   METHOD initFields_NoShippingModule()
   METHOD jifaces()
   METHOD jinit_NoShippingModule_0()
   METHOD getCost_1(l_order)
   METHOD getDescription_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS NoShippingModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoShippingModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoShippingModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoShippingModule_jstatics
   RETURN Self

METHOD initFields_NoShippingModule() CLASS NoShippingModule
   NoShippingModule_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_name := e"No Shipping"
    ::f_description := e"This shipping method is for items that are not shipped."
   RETURN Self

METHOD jifaces() CLASS NoShippingModule
   RETURN " ShippingInterface " + ::JObject:jifaces()

    
METHOD jinit_NoShippingModule_0() CLASS NoShippingModule
   ::JObject:jinit_JObject_0()
   ::initFields_NoShippingModule()
   RETURN Self

    
METHOD getCost_1(l_order) CLASS NoShippingModule
        RETURN Money():jinit_Money_0()

    
METHOD getDescription_0() CLASS NoShippingModule
        RETURN Self:f_description

    
METHOD getName_0() CLASS NoShippingModule
        RETURN Self:f_name



