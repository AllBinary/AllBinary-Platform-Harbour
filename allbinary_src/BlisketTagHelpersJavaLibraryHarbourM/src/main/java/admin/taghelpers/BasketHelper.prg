// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasketHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_propertiesHashMap
   VAR f_pageContext
   VAR f_MAX INIT 0
   METHOD initFields_BasketHelper()
   METHOD jinit_BasketHelper_2(l_hashMap, l_pageContext)
   METHOD isBasketEmpty_0()
ENDCLASS

CREATE CLASS BasketHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketHelper_jstatics
   RETURN Self

METHOD initFields_BasketHelper() CLASS BasketHelper
   BasketHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_MAX := 200
   RETURN Self

    
METHOD jinit_BasketHelper_2(l_hashMap, l_pageContext) CLASS BasketHelper
   LOCAL l_storeName
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_BasketHelper()
        Self:f_propertiesHashMap := l_hashMap
        Self:f_pageContext := l_pageContext
        l_storeName := Self:f_propertiesHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ENDIF
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
   RETURN Self

    
METHOD isBasketEmpty_0() CLASS BasketHelper
   LOCAL l_basket, jvrv, jvx := "", jvcN71095, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basket := Self:f_weblisketSession:getOrder_0():getBasket_0()
            IF ( l_basket:getNumberOfItems_0():intValue_0() <= 0 )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN71095
            IF ValType( jvcN71095 ) != "C"
                jvcN71095 := JR_Caught( jvcN71095 )
                IF JR_InstanceOf( jvcN71095, "Exception" )
                l_e := jvcN71095
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"isBasketEmpty()", l_e )
            ENDIF
            RETURN .T.
                ELSE
                    Break( jvcN71095 )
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



