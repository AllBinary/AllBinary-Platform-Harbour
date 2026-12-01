// Generated Code Do Not Modify
// package views.generic.order
#include "hbclass.ch"

CREATE CLASS OrderView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_order
   VAR f_orderHistory
   VAR f_basketReview
   METHOD initFields_OrderView()
   METHOD jifaces()
   METHOD jinit_OrderView_1(l_transformInfoInterface)
   METHOD getFormData_0()
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS OrderView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderView_jstatics
   RETURN Self

METHOD initFields_OrderView() CLASS OrderView
   OrderView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS OrderView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_OrderView_1(l_transformInfoInterface) CLASS OrderView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_OrderView()
        Self:f_request := ::getPageContext_0():getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS OrderView
   LOCAL l_id
        l_id := Self:f_request:getParameter_1( OrderData_jcls():f_ID )
        IF ( l_id == NIL )
            l_id := ::getWeblisketSession_0():getOrder_0():getId_0()
        ENDIF
        Self:f_order := Order():jinit_Order_1( Basket():jinit_Basket_0() )
        Self:f_order:setId_1( l_id )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS OrderView
   LOCAL l_orderHistoryNode, l_node, jvrv, jvx := "", jvcN72674, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_orderHistoryNode := Self:f_orderHistory:toXmlNode_1( l_document )
            l_node := l_document:createElement_1( Self:f_orderHistory:getPaymentMethod_0() )
            l_orderHistoryNode:appendChild_1( Self:f_basketReview:toXmlNode_1( l_document ) )
            l_node:appendChild_1( l_orderHistoryNode )
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72674
            IF ValType( jvcN72674 ) != "C"
                jvcN72674 := JR_Caught( jvcN72674 )
                IF JR_InstanceOf( jvcN72674, "Exception" )
                l_e := jvcN72674
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72674 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS OrderView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS OrderView
   LOCAL jvrv, jvx := "", jvcN73173, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73173
            IF ValType( jvcN73173 ) != "C"
                jvcN73173 := JR_Caught( jvcN73173 )
                IF JR_InstanceOf( jvcN73173, "Exception" )
                l_e := jvcN73173
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73173 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



