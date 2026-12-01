// Generated Code Do Not Modify
// package views.generic.payment
#include "hbclass.ch"

CREATE CLASS PaymentView INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_PaymentView()
   METHOD jifaces()
   METHOD jinit_PaymentView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS PaymentView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentView_jstatics
   RETURN Self

METHOD initFields_PaymentView() CLASS PaymentView
   PaymentView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PaymentView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_PaymentView_1(l_transformInfoInterface) CLASS PaymentView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_PaymentView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS PaymentView
   LOCAL l_paymentNode, l_paymentVector, l_size, l_index, jvforN71812, l_payment, jvrv, jvx := "", jvcN71591, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentNode := l_document:createElement_1( PaymentData_jcls():f_PAYMENT )
            l_document:appendChild_1( l_paymentNode )
            l_paymentVector := PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0():get_1( ::getWeblisketSession_0():getUserName_0() )
            l_size := l_paymentVector:size_0()
            l_index := 0
            jvforN71812 := .T.
            DO WHILE IIF( jvforN71812, ( jvforN71812 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_payment := l_paymentVector:get_1( l_index )
                l_paymentNode:appendChild_1( l_payment:toXmlNode_1( l_document ) )
            ENDDO
            jvrv := l_paymentNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71591
            IF ValType( jvcN71591 ) != "C"
                jvcN71591 := JR_Caught( jvcN71591 )
                IF JR_InstanceOf( jvcN71591, "Exception" )
                l_e := jvcN71591
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71591 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS PaymentView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS PaymentView
   LOCAL jvrv, jvx := "", jvcN72303, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72303
            IF ValType( jvcN72303 ) != "C"
                jvcN72303 := JR_Caught( jvcN72303 )
                IF JR_InstanceOf( jvcN72303, "Exception" )
                l_e := jvcN72303
            l_error := e"Failed to view Payment"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72303 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



