// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS BasicPaymentType INHERIT JObject
   VAR f_name
   VAR f_value
   VAR f_paymentGatewayInterfaceFactoryInterface
   VAR f_paymentGatewayDomNodeFactoryInterface
   METHOD initFields_BasicPaymentType()
   METHOD jinit_BasicPaymentType_1(l_paymentMethod)
   METHOD jinit_BasicPaymentType_3(l_paymentMethod, l_paymentGatewayInterfaceFactoryInterface, l_paymentGatewayDomNodeFactoryInterface)
   METHOD init_1(l_paymentMethod)
   METHOD getName_0()
   METHOD getValue_0()
   METHOD getPaymentGatewayInterfaceFactoryInterface_0()
   METHOD getPaymentGatewayDomNodeFactoryInterface_0()
   METHOD getKey_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicPaymentType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicPaymentType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPaymentType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPaymentType_jstatics
   RETURN Self

METHOD initFields_BasicPaymentType() CLASS BasicPaymentType
   BasicPaymentType_jcls()
   RETURN Self

    
METHOD jinit_BasicPaymentType_1(l_paymentMethod) CLASS BasicPaymentType
   ::JObject:jinit_JObject_0()
   ::initFields_BasicPaymentType()
        ::init_1( l_paymentMethod )
   RETURN Self

    
METHOD jinit_BasicPaymentType_3(l_paymentMethod, l_paymentGatewayInterfaceFactoryInterface, l_paymentGatewayDomNodeFactoryInterface) CLASS BasicPaymentType
   ::JObject:jinit_JObject_0()
   ::initFields_BasicPaymentType()
        ::init_1( l_paymentMethod )
        Self:f_paymentGatewayInterfaceFactoryInterface := l_paymentGatewayInterfaceFactoryInterface
        Self:f_paymentGatewayDomNodeFactoryInterface := l_paymentGatewayDomNodeFactoryInterface
   RETURN Self

    
METHOD init_1(l_paymentMethod) CLASS BasicPaymentType
   LOCAL l_hashMap, l_UNDERSCORE, l_replace
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_UNDERSCORE := e"_"
        l_hashMap:put_2( CommonSeps_jcls():getInstance_0():f_SPACE, l_UNDERSCORE )
        l_hashMap:put_2( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP, l_UNDERSCORE )
        l_hashMap:put_2( e"-", l_UNDERSCORE )
        l_replace := Replace():jinit_Replace_1( l_hashMap )
        Self:f_name := l_replace:all_1( l_paymentMethod )
        Self:f_value := l_paymentMethod
        BasicPaymentTypeUtil_jcls():getInstance_0():add_1( Self )
    RETURN NIL

    
METHOD getName_0() CLASS BasicPaymentType
        RETURN Self:f_name

    
METHOD getValue_0() CLASS BasicPaymentType
        RETURN Self:f_value

    
METHOD getPaymentGatewayInterfaceFactoryInterface_0() CLASS BasicPaymentType
        IF ( Self:f_paymentGatewayInterfaceFactoryInterface == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"PaymentGatewayInterfaceFactoryInterface is Null" ) ) )
        ENDIF
        RETURN Self:f_paymentGatewayInterfaceFactoryInterface

    
METHOD getPaymentGatewayDomNodeFactoryInterface_0() CLASS BasicPaymentType
        IF ( Self:f_paymentGatewayDomNodeFactoryInterface == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"PaymentGatewayDomNodeFactoryInterface is Null" ) ) )
        ENDIF
        RETURN Self:f_paymentGatewayDomNodeFactoryInterface

    
METHOD getKey_0() CLASS BasicPaymentType
        RETURN ::getName_0()

    
METHOD toVector_0() CLASS BasicPaymentType
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( Self:f_name )
        l_vector:add_1( Self:f_value )
        RETURN l_vector

    
METHOD toHashMap_0() CLASS BasicPaymentType
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( PaymentGatewayData_jcls():f_NAME:toString_0(), Self:f_name )
        l_hashMap:put_2( PaymentGatewayData_jcls():f_VALUE:toString_0(), Self:f_value )
        RETURN l_hashMap

    
METHOD toString_0() CLASS BasicPaymentType
        RETURN Self:f_name



