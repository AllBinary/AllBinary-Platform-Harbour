// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS PaymentType INHERIT JObject
   VAR f_basicPaymentType
   VAR f_paymentTransactionInterfaceFac_eeed0fae72
   VAR f_paymentProcessorInterfaceFactoryInterface
   METHOD initFields_PaymentType()
   METHOD jinit_PaymentType_1(l_basicPaymentType)
   METHOD jinit_PaymentType_3(l_basicPaymentType, l_paymentTransactionInterfaceFac_fc8cd43d78, l_paymentProcessorInterfaceFactoryInterface)
   METHOD getPaymentTransactionInterfaceFa_c6ba7d0270()
   METHOD getPaymentProcessorInterfaceFact_04f3bc097c()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD getBasicPaymentType_0()
ENDCLASS

CREATE CLASS PaymentType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentType_jstatics
   RETURN Self

METHOD initFields_PaymentType() CLASS PaymentType
   PaymentType_jcls()
   RETURN Self

    
METHOD jinit_PaymentType_1(l_basicPaymentType) CLASS PaymentType
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentType()
        Self:f_basicPaymentType := l_basicPaymentType
        Self:f_paymentTransactionInterfaceFac_eeed0fae72 := NIL
        Self:f_paymentProcessorInterfaceFactoryInterface := NIL
        PaymentTypeUtil_jcls():getInstance_0():add_1( Self )
   RETURN Self

    
METHOD jinit_PaymentType_3(l_basicPaymentType, l_paymentTransactionInterfaceFac_fc8cd43d78, l_paymentProcessorInterfaceFactoryInterface) CLASS PaymentType
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentType()
        Self:f_basicPaymentType := l_basicPaymentType
        Self:f_paymentTransactionInterfaceFac_eeed0fae72 := l_paymentTransactionInterfaceFac_fc8cd43d78
        Self:f_paymentProcessorInterfaceFactoryInterface := l_paymentProcessorInterfaceFactoryInterface
        PaymentTypeUtil_jcls():getInstance_0():add_1( Self )
   RETURN Self

    
METHOD getPaymentTransactionInterfaceFa_c6ba7d0270() CLASS PaymentType
        IF ( Self:f_paymentTransactionInterfaceFac_eeed0fae72 == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"PaymentTransactionInterfaceFactoryInterface is Null" ) ) )
        ENDIF
        RETURN Self:f_paymentTransactionInterfaceFac_eeed0fae72

    
METHOD getPaymentProcessorInterfaceFact_04f3bc097c() CLASS PaymentType
        IF ( Self:f_paymentProcessorInterfaceFactoryInterface == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"PaymentProcessorInterfaceFactoryInterface is Null" ) ) )
        ENDIF
        RETURN Self:f_paymentProcessorInterfaceFactoryInterface

    
METHOD toVector_0() CLASS PaymentType
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:addAllList_1( ::getBasicPaymentType_0():toVector_0() )
        IF ( Self:f_paymentTransactionInterfaceFac_eeed0fae72 != NIL )
            l_vector:add_1( JR_GetClass( Self:f_paymentTransactionInterfaceFac_eeed0fae72 ):getName_0() )
        ENDIF
        IF ( Self:f_paymentProcessorInterfaceFactoryInterface != NIL )
            l_vector:add_1( JR_GetClass( Self:f_paymentProcessorInterfaceFactoryInterface ):getName_0() )
        ENDIF
        RETURN l_vector

    
METHOD toHashMap_0() CLASS PaymentType
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:putAll_1( ::getBasicPaymentType_0():toHashMap_0() )
        IF ( Self:f_paymentTransactionInterfaceFac_eeed0fae72 != NIL )
            l_hashMap:put_2( PaymentGatewayData_jcls():f_PAYMENTTRANSACTIONINTERFACEFAC_cad4cdca52:toString_0(), JR_GetClass( Self:f_paymentTransactionInterfaceFac_eeed0fae72 ):getName_0() )
        ENDIF
        IF ( Self:f_paymentProcessorInterfaceFactoryInterface != NIL )
            l_hashMap:put_2( PaymentGatewayData_jcls():f_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE:toString_0(), JR_GetClass( Self:f_paymentProcessorInterfaceFactoryInterface ):getName_0() )
        ENDIF
        RETURN l_hashMap

    
METHOD getBasicPaymentType_0() CLASS PaymentType
        RETURN Self:f_basicPaymentType



