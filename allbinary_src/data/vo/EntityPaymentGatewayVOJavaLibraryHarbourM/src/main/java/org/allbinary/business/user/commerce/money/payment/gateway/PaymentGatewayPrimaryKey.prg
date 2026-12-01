// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayPrimaryKey INHERIT JObject
   VAR f_storeName
   VAR f_name
   METHOD initFields_PaymentGatewayPrimaryKey()
   METHOD jifaces()
   METHOD jinit_PaymentGatewayPrimaryKey_2(l_storeName, l_gatewayName)
   METHOD getStoreName_0()
   METHOD setStoreName_1(l_storeName)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PaymentGatewayPrimaryKey_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayPrimaryKey_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayPrimaryKey_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayPrimaryKey_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayPrimaryKey() CLASS PaymentGatewayPrimaryKey
   PaymentGatewayPrimaryKey_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayPrimaryKey
   RETURN " Serializable " + ::JObject:jifaces()

    
METHOD jinit_PaymentGatewayPrimaryKey_2(l_storeName, l_gatewayName) CLASS PaymentGatewayPrimaryKey
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayPrimaryKey()
        ::setStoreName_1( l_storeName )
        ::setName_1( l_gatewayName )
   RETURN Self

    
METHOD getStoreName_0() CLASS PaymentGatewayPrimaryKey
        RETURN Self:f_storeName

    
METHOD setStoreName_1(l_storeName) CLASS PaymentGatewayPrimaryKey
        Self:f_storeName := l_storeName
    RETURN NIL

    
METHOD getName_0() CLASS PaymentGatewayPrimaryKey
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS PaymentGatewayPrimaryKey
        Self:f_name := l_name
    RETURN NIL

    
METHOD toString_0() CLASS PaymentGatewayPrimaryKey
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_ClassOf( "PaymentGatewayPrimaryKey" ):getName_0() )
        l_stringBuffer:append_1( JR_ClassOf( "StoreFront" ):getName_0() )
        l_stringBuffer:append_1( e" =" )
        l_stringBuffer:append_1( ::getStoreName_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( JR_ClassOf( "PaymentGateway" ):getName_0() )
        l_stringBuffer:append_1( e"=" )
        l_stringBuffer:append_1( ::getName_0() )
        RETURN l_stringBuffer:toString_0()



