// Generated Code Do Not Modify
// package views.generic.order
#include "hbclass.ch"

CREATE CLASS ValidationView INHERIT OrderView
   VAR f_logUtil
   METHOD initFields_ValidationView()
   METHOD jifaces()
   METHOD jinit_ValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS ValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationView_jstatics
   RETURN Self

METHOD initFields_ValidationView() CLASS ValidationView
   ValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ValidationView
   RETURN " ValidationComponentInterface " + ::OrderView:jifaces()

    
METHOD jinit_ValidationView_1(l_transformInfoInterface) CLASS ValidationView
        ::OrderView:jinit_OrderView_1( l_transformInfoInterface )
        ::initFields_ValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS ValidationView
   LOCAL l_valid, jvrv, jvx := "", l_orderItems, jvcN74198, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF ( JR_Eq( Self:f_order:isIdValid_0(), .F. ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                Self:f_orderHistory := OrderHistoryFactory_jcls():getInstance_1( Self:f_order:getId_0() )
                IF ( ( Self:f_orderHistory == NIL ) .OR. ( JR_Eq( Self:f_orderHistory:isValid_0(), .F. ) ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
                l_orderItems := OrderItemsEntity():jinit_OrderItemsEntity_0()
                Self:f_basketReview := l_orderItems:getBasketReview_1( Self:f_order:getId_0() )
                IF ( ( Self:f_basketReview == NIL ) .OR. ( JR_Eq( Self:f_basketReview:isValid_0(), .F. ) ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74198
            IF ValType( jvcN74198 ) != "C"
                jvcN74198 := JR_Caught( jvcN74198 )
                IF JR_InstanceOf( jvcN74198, "Exception" )
                l_e := jvcN74198
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN74198 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS ValidationView
   LOCAL l_stringBuffer, l_orderItems, jvrv, jvx := "", jvcN74891, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( JR_Eq( Self:f_order:isIdValid_0(), .F. ) )
                l_stringBuffer:append_1( Self:f_order:getIdValidationInfo_0() )
            ELSE
                Self:f_orderHistory := OrderHistoryFactory_jcls():getInstance_1( Self:f_order:getId_0() )
                IF ( ( Self:f_orderHistory == NIL ) .OR. ( JR_Eq( Self:f_orderHistory:isValid_0(), .F. ) ) )
                    l_stringBuffer:append_1( e"Order History data error for: " )
                    l_stringBuffer:append_1( Self:f_order:getId_0() )
                    l_stringBuffer:append_1( e"<br />" )
                ENDIF
                l_orderItems := OrderItemsEntity():jinit_OrderItemsEntity_0()
                Self:f_basketReview := l_orderItems:getBasketReview_1( Self:f_order:getId_0() )
                IF ( Self:f_basketReview == NIL )
                    l_stringBuffer:append_1( e"Order Items data error - does not exist for: " )
                    l_stringBuffer:append_1( Self:f_order:getId_0() )
                    l_stringBuffer:append_1( e"<br />" )
                ELSEIF ( JR_Eq( Self:f_basketReview:isValid_0(), .F. ) )
                    l_stringBuffer:append_1( e"Order Items data error - not valid for: " )
                    l_stringBuffer:append_1( Self:f_order:getId_0() )
                    l_stringBuffer:append_1( e"<br />" )
                ENDIF
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74891
            IF ValType( jvcN74891 ) != "C"
                jvcN74891 := JR_Caught( jvcN74891 )
                IF JR_InstanceOf( jvcN74891, "Exception" )
                l_e := jvcN74891
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN74891 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS ValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS ValidationView
        RETURN ::OrderView:getTransformInfoInterface_0()



