// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS BasketTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_storeName
   VAR f_propertiesHashMap
   METHOD initFields_BasketTag()
   METHOD jinit_BasketTag_0()
   METHOD setCommand_1(l_command)
   METHOD setStoreName_1(l_value)
   METHOD isBasketEmpty_0()
   METHOD addItemToBasket_0()
   METHOD removeItemFromBasket_0()
   METHOD adjustBasket_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS BasketTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketTag_jstatics
   RETURN Self

METHOD initFields_BasketTag() CLASS BasketTag
   BasketTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasketTag_0() CLASS BasketTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_BasketTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS BasketTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS BasketTag
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD isBasketEmpty_0() CLASS BasketTag
   LOCAL l_anyType, l_method, l_emptyBoolean, jvrv, jvx := "", jvcN70781, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := BasketHelperFactory():jinit_BasketHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"isBasketEmpty", NIL )
            l_emptyBoolean := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_emptyBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70781
            IF ValType( jvcN70781 ) != "C"
                jvcN70781 := JR_Caught( jvcN70781 )
                IF JR_InstanceOf( jvcN70781, "LicensingException" )
                l_e := jvcN70781
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70781, "Exception" )
                l_e := jvcN70781
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isBasketEmpty()", l_e )
            ENDIF
            RETURN .T.
                ELSE
                    Break( jvcN70781 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addItemToBasket_0() CLASS BasketTag
   LOCAL l_anyType, l_method, l_emptyBoolean, jvrv, jvx := "", jvcN71253, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := BasketRequestHelperFactory():jinit_BasketRequestHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"addItemToBasket", NIL )
            l_emptyBoolean := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_emptyBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71253
            IF ValType( jvcN71253 ) != "C"
                jvcN71253 := JR_Caught( jvcN71253 )
                IF JR_InstanceOf( jvcN71253, "LicensingException" )
                l_e := jvcN71253
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71253, "Exception" )
                l_e := jvcN71253
            l_error := e"Failed to add item from Basket"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"addItemToBasket()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71253 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD removeItemFromBasket_0() CLASS BasketTag
   LOCAL l_anyType, l_method, l_emptyBoolean, jvrv, jvx := "", jvcN71756, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := BasketRequestHelperFactory():jinit_BasketRequestHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"removeItemFromBasket", NIL )
            l_emptyBoolean := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_emptyBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71756
            IF ValType( jvcN71756 ) != "C"
                jvcN71756 := JR_Caught( jvcN71756 )
                IF JR_InstanceOf( jvcN71756, "LicensingException" )
                l_e := jvcN71756
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71756, "Exception" )
                l_e := jvcN71756
            l_error := e"Failed to remove item from Basket"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"removeItemFromBasket()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71756 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD adjustBasket_0() CLASS BasketTag
   LOCAL l_anyType, l_method, l_emptyBoolean, jvrv, jvx := "", jvcN72259, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := BasketRequestHelperFactory():jinit_BasketRequestHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"adjustBasket", NIL )
            l_emptyBoolean := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_emptyBoolean:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72259
            IF ValType( jvcN72259 ) != "C"
                jvcN72259 := JR_Caught( jvcN72259 )
                IF JR_InstanceOf( jvcN72259, "LicensingException" )
                l_e := jvcN72259
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN72259, "Exception" )
                l_e := jvcN72259
            l_error := e"Failed to Adjust Basket"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"adjustBasket()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72259 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS BasketTag
   LOCAL jvrv, jvx := "", jvcN72762, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_command != NIL )
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                Self:f_propertiesHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                IF ( Self:f_command:compareTo_1( BasketData_jcls():f_INSERT ) == 0 )
                    IF ( ! ::addItemToBasket_0() )
                        Self:f_pageContext:getOut_0():println_1( e"Item is not currently being sold.<p/>" )
                    ENDIF
                ELSEIF ( Self:f_command:compareTo_1( BasketData_jcls():f_DELETE ) == 0 )
                    ::removeItemFromBasket_0()
                ELSEIF ( Self:f_command:compareTo_1( BasketData_jcls():f_ADJUST ) == 0 )
                    ::adjustBasket_0()
                ELSEIF ( Self:f_command:compareTo_1( BasketData_jcls():f_ISEMPTY ) == 0 )
                    IF ::isBasketEmpty_0()
                        jvrv := Self:f_EVAL_BODY_INCLUDE
                    jvx := "r"
                    Break( JR_Esc() )
                    ELSE
                        jvrv := JR_GetStatic( "BasketTag", "f_SKIP_BODY" )
                    jvx := "r"
                    Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "BasketTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72762
            IF ValType( jvcN72762 ) != "C"
                jvcN72762 := JR_Caught( jvcN72762 )
                IF JR_InstanceOf( jvcN72762, "LicensingException" )
                l_e := jvcN72762
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BasketTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN72762, "Exception" )
                l_e := jvcN72762
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BasketTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN72762 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



