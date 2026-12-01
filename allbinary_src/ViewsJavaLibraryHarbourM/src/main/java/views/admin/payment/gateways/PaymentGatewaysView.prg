// Generated Code Do Not Modify
// package views.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS PaymentGatewaysView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_paymentGatewayVector
   METHOD initFields_PaymentGatewaysView()
   METHOD jifaces()
   METHOD jinit_PaymentGatewaysView_2(l_transformInfoInterface, l_gatewayVector)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS PaymentGatewaysView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewaysView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewaysView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewaysView_jstatics
   RETURN Self

METHOD initFields_PaymentGatewaysView() CLASS PaymentGatewaysView
   PaymentGatewaysView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewaysView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_PaymentGatewaysView_2(l_transformInfoInterface, l_gatewayVector) CLASS PaymentGatewaysView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_PaymentGatewaysView()
        Self:f_paymentGatewayVector := l_gatewayVector
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS PaymentGatewaysView
   LOCAL l_storeName, l_paymentGatewaysNode, l_size, l_index, jvforN71324, l_paymentType, l_hashMap, l_paymentGatewayNode, jvrv, jvx := "", jvcN71166, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeName := ::getTransformInfoInterface_0():getStoreName_0()
            l_paymentGatewaysNode := l_document:createElement_1( PaymentGatewaysData_jcls():f_NAME )
            l_size := Self:f_paymentGatewayVector:size_0()
            l_index := 0
            jvforN71324 := .T.
            DO WHILE IIF( jvforN71324, ( jvforN71324 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_paymentType := Self:f_paymentGatewayVector:get_1( l_index )
                l_hashMap := l_paymentType:toHashMap_0()
                l_hashMap:put_2( EntryData_jcls():getInstance_0():f_DEFAULT, PaymentTypeUtil_jcls():getInstance_0():getDefault_1( l_storeName ):getBasicPaymentType_0():getName_0() )
                l_paymentGatewayNode := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, PaymentGatewayData_jcls():f_NAME:toString_0(), l_hashMap )
                l_paymentGatewaysNode:appendChild_1( l_paymentGatewayNode )
            ENDDO
            jvrv := l_paymentGatewaysNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71166
            IF ValType( jvcN71166 ) != "C"
                jvcN71166 := JR_Caught( jvcN71166 )
                IF JR_InstanceOf( jvcN71166, "Exception" )
                l_e := jvcN71166
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71166 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS PaymentGatewaysView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS PaymentGatewaysView
   LOCAL jvrv, jvx := "", jvcN72030, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72030
            IF ValType( jvcN72030 ) != "C"
                jvcN72030 := JR_Caught( jvcN72030 )
                IF JR_InstanceOf( jvcN72030, "Exception" )
                l_e := jvcN72030
            l_error := e"Failed to view payment gateways"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72030 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



