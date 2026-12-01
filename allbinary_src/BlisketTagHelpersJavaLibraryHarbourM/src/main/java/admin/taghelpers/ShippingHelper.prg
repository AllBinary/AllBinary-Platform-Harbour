// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ShippingHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_propertiesHashMap
   VAR f_pageContext
   VAR f_request
   VAR f_shippingType
   METHOD initFields_ShippingHelper()
   METHOD jinit_ShippingHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD setShippingType_0()
ENDCLASS

CREATE CLASS ShippingHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingHelper_jstatics
   RETURN Self

METHOD initFields_ShippingHelper() CLASS ShippingHelper
   ShippingHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ShippingHelper_2(l_hashMap, l_pageContext) CLASS ShippingHelper
   LOCAL l_storeName
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_ShippingHelper()
        Self:f_pageContext := l_pageContext
        Self:f_request := l_pageContext:getRequest_0()
        l_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ENDIF
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS ShippingHelper
        Self:f_shippingType := Self:f_request:getParameter_1( ShippingMethodData_jcls():f_NAME )
    RETURN NIL

    
METHOD setShippingType_0() CLASS ShippingHelper
   LOCAL l_success, l_order, jvrv, jvx := "", jvcN71257, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Set Shipping Type"
            l_order := Self:f_weblisketSession:getOrder_0()
            l_order:setShippingMethod_1( Self:f_shippingType )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"setShippingType()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71257
            IF ValType( jvcN71257 ) != "C"
                jvcN71257 := JR_Caught( jvcN71257 )
                IF JR_InstanceOf( jvcN71257, "Exception" )
                l_e := jvcN71257
            l_error := e"Failed to view Shipping Type"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setShippingType()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71257 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



