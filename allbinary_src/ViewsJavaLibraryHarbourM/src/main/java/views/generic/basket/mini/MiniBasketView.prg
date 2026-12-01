// Generated Code Do Not Modify
// package views.generic.basket.mini
#include "hbclass.ch"

CREATE CLASS MiniBasketView INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_MiniBasketView()
   METHOD jifaces()
   METHOD jinit_MiniBasketView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS MiniBasketView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MiniBasketView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MiniBasketView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MiniBasketView_jstatics
   RETURN Self

METHOD initFields_MiniBasketView() CLASS MiniBasketView
   MiniBasketView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MiniBasketView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_MiniBasketView_1(l_transformInfoInterface) CLASS MiniBasketView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_MiniBasketView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS MiniBasketView
   LOCAL l_basketInterface, l_basketNode, l_totalNumberNode, l_totalNumberTextNode, l_totalWeightNode, l_totalWeightTextNode, l_subTotalNode, l_subTotalTextNode, jvrv, jvx := "", jvcN70606, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basketInterface := ::getWeblisketSession_0():getOrder_0():getBasket_0()
            l_basketNode := l_document:createElement_1( BasketData_jcls():f_BASKET )
            l_totalNumberNode := l_document:createElement_1( SearchData_jcls():f_TOTAL_NUMBER_ITEMS )
            l_totalNumberTextNode := l_document:createTextNode_1( l_basketInterface:getNumberOfItems_0():toString_0() )
            l_totalNumberNode:appendChild_1( l_totalNumberTextNode )
            l_totalWeightNode := l_document:createElement_1( BasketData_jcls():f_TOTALWEIGHT )
            l_totalWeightTextNode := l_document:createTextNode_1( l_basketInterface:getTotalWeight_0():toString_0() )
            l_totalWeightNode:appendChild_1( l_totalWeightTextNode )
            l_subTotalNode := l_document:createElement_1( BasketData_jcls():f_SUBTOTAL )
            l_subTotalTextNode := l_document:createTextNode_1( l_basketInterface:getSubTotal_0():toString_0() )
            l_subTotalNode:appendChild_1( l_subTotalTextNode )
            l_basketNode:appendChild_1( l_totalNumberNode )
            l_basketNode:appendChild_1( l_totalWeightNode )
            l_basketNode:appendChild_1( l_subTotalNode )
            jvrv := l_basketNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70606
            IF ValType( jvcN70606 ) != "C"
                jvcN70606 := JR_Caught( jvcN70606 )
                IF JR_InstanceOf( jvcN70606, "Exception" )
                l_e := jvcN70606
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70606 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS MiniBasketView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS MiniBasketView
   LOCAL jvrv, jvx := "", jvcN71617, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71617
            IF ValType( jvcN71617 ) != "C"
                jvcN71617 := JR_Caught( jvcN71617 )
                IF JR_InstanceOf( jvcN71617, "Exception" )
                l_e := jvcN71617
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71617 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



