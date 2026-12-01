// Generated Code Do Not Modify
// package views.admin.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayViewAbstract INHERIT TransformInfoHttpComposite
   VAR f_paymentGatewayPrimaryKey
   MESSAGE initFields_PaymentGatewayViewAbstract METHOD jm1()
   METHOD jinit_PaymentGatewayViewAbstract_1(l_transformInfoInterface)
   METHOD getFormData_1(l_request)
   METHOD getPaymentGatewayPrimaryKey_0()
   METHOD setPaymentGatewayPrimaryKey_1(l_paymentGatewayPrimaryKey)
ENDCLASS

CREATE CLASS PaymentGatewayViewAbstract_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayViewAbstract_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayViewAbstract_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayViewAbstract_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayViewAbstract
   PaymentGatewayViewAbstract_jcls()
   RETURN Self

    
METHOD jinit_PaymentGatewayViewAbstract_1(l_transformInfoInterface) CLASS PaymentGatewayViewAbstract
        ::TransformInfoHttpComposite:jinit_TransformInfoHttpComposite_1( l_transformInfoInterface )
        ::initFields_PaymentGatewayViewAbstract()
        ::getFormData_1( ::getPageContext_0():getRequest_0() )
   RETURN Self

    
METHOD getFormData_1(l_request) CLASS PaymentGatewayViewAbstract
   LOCAL l_storeName, l_gatewayName
        l_storeName := ::getWeblisketSession_0():getStoreName_0()
        l_gatewayName := l_request:getParameter_1( PaymentGatewayData_jcls():f_NAME:toString_0() )
        ::setPaymentGatewayPrimaryKey_1( PaymentGatewayPrimaryKey():jinit_PaymentGatewayPrimaryKey_2( l_storeName, l_gatewayName ) )
    RETURN NIL

    
METHOD getPaymentGatewayPrimaryKey_0() CLASS PaymentGatewayViewAbstract
        RETURN Self:f_paymentGatewayPrimaryKey

    
METHOD setPaymentGatewayPrimaryKey_1(l_paymentGatewayPrimaryKey) CLASS PaymentGatewayViewAbstract
        Self:f_paymentGatewayPrimaryKey := l_paymentGatewayPrimaryKey
    RETURN NIL



