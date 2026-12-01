// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayPageData INHERIT JObject
   VAR f_MAKEPAYMENT
   VAR f_CHECKOUT
   VAR f_SHIPPING
   VAR f_SHIPPINGADDRESS
   VAR f_SHIPPINGADDRESSACTION
   VAR f_BILLINGADDRESS
   VAR f_PAYMENT
   VAR f_AUTHORIZE
   VAR f_FINISH
   METHOD initFields_PaymentGatewayPageData()
   METHOD jinit_PaymentGatewayPageData_2(l_location, l_paymentMethod)
ENDCLASS

CREATE CLASS PaymentGatewayPageData_jstatics
   VAR f_EXTENSION INIT e".jsp"
   VAR f_NAME
   VAR f_FORWARDMAKEPAYMENT INIT e"MakePayment.jsp"
   VAR f_PAYMENTOPTIONS
   VAR f_STARTCHECKOUT
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayPageData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayPageData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayPageData_jstatics
    ::f_NAME := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_PAYMENTOPTIONS := ( e"PaymentOptions" + PaymentGatewayPageData_jcls():f_EXTENSION )
    ::f_STARTCHECKOUT := ( e"StartCheckout" + PaymentGatewayPageData_jcls():f_EXTENSION )
   RETURN Self

METHOD initFields_PaymentGatewayPageData() CLASS PaymentGatewayPageData
   PaymentGatewayPageData_jcls()
   RETURN Self

    
METHOD jinit_PaymentGatewayPageData_2(l_location, l_paymentMethod) CLASS PaymentGatewayPageData
   LOCAL l_paymentMethodString, l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayPageData()
        l_paymentMethodString := ( PaymentGatewayPageData_jcls():f_NAME + l_paymentMethod )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_location )
        l_stringBuffer:append_1( e"MakePayment" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_MAKEPAYMENT := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"Checkout" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_CHECKOUT := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"Shipping" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_SHIPPING := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"ShippingAddress" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_SHIPPINGADDRESS := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"ShippingAddressAction" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_SHIPPINGADDRESSACTION := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"BillingAddress" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_BILLINGADDRESS := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"Payment" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_PAYMENT := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"Authorize" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_AUTHORIZE := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_paymentMethodString )
        l_stringBuffer:append_1( e"PaymentFinish" )
        l_stringBuffer:append_1( PaymentGatewayPageData_jcls():f_EXTENSION )
        ::f_FINISH := l_stringBuffer:toString_0()
   RETURN Self



