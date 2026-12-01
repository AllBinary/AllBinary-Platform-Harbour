// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping.modules
#include "hbclass.ch"

CREATE CLASS BasicWeightShippingModule INHERIT JObject
   VAR f_commonStrings
   VAR f_name
   VAR f_description
   METHOD initFields_BasicWeightShippingModule()
   METHOD jifaces()
   METHOD jinit_BasicWeightShippingModule_0()
   METHOD getCost_1(l_order)
   METHOD getDescription_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS BasicWeightShippingModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWeightShippingModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWeightShippingModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWeightShippingModule_jstatics
   RETURN Self

METHOD initFields_BasicWeightShippingModule() CLASS BasicWeightShippingModule
   BasicWeightShippingModule_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_name := e"Basic Shipping (5 to 7 working days)"
    ::f_description := e"We will soon provide a variety of shipping methods."
   RETURN Self

METHOD jifaces() CLASS BasicWeightShippingModule
   RETURN " ShippingInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicWeightShippingModule_0() CLASS BasicWeightShippingModule
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWeightShippingModule()
   RETURN Self

    
METHOD getCost_1(l_order) CLASS BasicWeightShippingModule
   LOCAL l_basket, l_money
        l_basket := l_order:getBasket_0()
        l_money := Money():jinit_Money_0()
        l_money:add_1( l_basket:getTotalWeight_0() )
        l_money:multiply_1( 1 )
        l_money:add_1( e"3.50" )
        RETURN l_money

    
METHOD getDescription_0() CLASS BasicWeightShippingModule
        RETURN Self:f_description

    
METHOD getName_0() CLASS BasicWeightShippingModule
        RETURN Self:f_name



