// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasketRequestHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_propertiesHashMap
   VAR f_pageContext
   VAR f_request
   VAR f_id
   VAR f_num
   VAR f_MAX INIT 0
   METHOD initFields_BasketRequestHelper()
   METHOD jinit_BasketRequestHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD addItemToBasket_0()
   METHOD removeItemFromBasket_0()
   METHOD adjustBasket_0()
ENDCLASS

CREATE CLASS BasketRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketRequestHelper_jstatics
   RETURN Self

METHOD initFields_BasketRequestHelper() CLASS BasketRequestHelper
   BasketRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_MAX := 200
   RETURN Self

    
METHOD jinit_BasketRequestHelper_2(l_propertiesHashMap, l_pageContext) CLASS BasketRequestHelper
   LOCAL l_storeName
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_BasketRequestHelper()
        Self:f_propertiesHashMap := l_propertiesHashMap
        Self:f_pageContext := l_pageContext
        Self:f_request := l_pageContext:getRequest_0()
        l_storeName := l_propertiesHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ELSE
            Self:f_storeFrontInterface := StoreFront():jinit_StoreFront_0()
        ENDIF
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_propertiesHashMap, l_pageContext )
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS BasketRequestHelper
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
        Self:f_num := Self:f_request:getParameter_1( BasketData_jcls():f_ITEMTOTALINBASKET )
    RETURN NIL

    
METHOD addItemToBasket_0() CLASS BasketRequestHelper
   LOCAL l_basket, jvrv, jvx := "", jvcN73014, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( Self:f_id != NIL ) .AND. ( Self:f_num != NIL ) )
                l_basket := Self:f_weblisketSession:getOrder_0():getBasket_0()
                IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_id ) == NIL )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
                l_basket:addItem_2( Self:f_id, ::f_num )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successfully added item to Basket", Self, e"addItemToBasket()" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73014
            IF ValType( jvcN73014 ) != "C"
                jvcN73014 := JR_Caught( jvcN73014 )
                IF JR_InstanceOf( jvcN73014, "Exception" )
                l_e := jvcN73014
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"addItemToBasket()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73014 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD removeItemFromBasket_0() CLASS BasketRequestHelper
   LOCAL l_basket, jvrv, jvx := "", jvcN73583, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_id != NIL )
                l_basket := Self:f_weblisketSession:getOrder_0():getBasket_0()
                l_basket:removeItem_1( Self:f_id )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successfully removed item from Basket", Self, e"removeItemFromBasket()" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73583
            IF ValType( jvcN73583 ) != "C"
                jvcN73583 := JR_Caught( jvcN73583 )
                IF JR_InstanceOf( jvcN73583, "Exception" )
                l_e := jvcN73583
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"removeItemFromBasket()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73583 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD adjustBasket_0() CLASS BasketRequestHelper
   LOCAL l_basket, jvrv, jvx := "", jvcN74035, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basket := Self:f_weblisketSession:getOrder_0():getBasket_0()
            IF ( ( Self:f_id != NIL ) .AND. ( Self:f_num != NIL ) )
                l_basket:adjustItem_2( Self:f_id, Self:f_num )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successfull Adjusted Basket", Self, e"adjustBasket()" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74035
            IF ValType( jvcN74035 ) != "C"
                jvcN74035 := JR_Caught( jvcN74035 )
                IF JR_InstanceOf( jvcN74035, "Exception" )
                l_e := jvcN74035
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"adjustBasket()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN74035 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



