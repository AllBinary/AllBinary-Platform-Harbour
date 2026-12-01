// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_weblisketSession
   VAR f_response
   VAR f_request
   VAR f_streetAddress
   VAR f_id
   VAR f_searchRequest
   METHOD initFields_InventoryHelper()
   METHOD jinit_InventoryHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD viewSummary_0()
   METHOD search_0()
ENDCLASS

CREATE CLASS InventoryHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryHelper_jstatics
   RETURN Self

METHOD initFields_InventoryHelper() CLASS InventoryHelper
   InventoryHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InventoryHelper_2(l_propertiesHashMap, l_pageContext) CLASS InventoryHelper
   LOCAL l_storeName, l_xslFile, l_storeFrontInterface, l_contentType, l_searchParams
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_InventoryHelper()
        Self:f_response := l_pageContext:getResponse_0()
        Self:f_request := l_pageContext:getRequest_0()
        l_storeName := l_propertiesHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        l_xslFile := l_propertiesHashMap:get_1( TransformInfoData_jcls():getInstance_0():f_TEMPLATEFILENAME )
        IF ( l_storeName != NIL )
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
            l_contentType := AcceptableResponseGenerator_jcls():getInstance_0():get_1( Self:f_request )
            l_searchParams := SearchParams():jinit_SearchParams_1( Self:f_request )
            Self:f_searchRequest := SearchRequest():jinit_SearchRequest_6( l_storeFrontInterface, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext )
        ENDIF
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS InventoryHelper
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
    RETURN NIL

    
METHOD viewSummary_0() CLASS InventoryHelper
   LOCAL l_inventoryViewSearchInterface, l_result, jvrv, jvx := "", jvcN73069, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inventoryViewSearchInterface := InventoryViewFactory_jcls():getInstance_1( Self:f_searchRequest )
            l_result := l_inventoryViewSearchInterface:getProduct_1( Self:f_id )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successfull Inventory View Summary", Self, e"viewSummary()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73069
            IF ValType( jvcN73069 ) != "C"
                jvcN73069 := JR_Caught( jvcN73069 )
                IF JR_InstanceOf( jvcN73069, "Exception" )
                l_e := jvcN73069
            l_error := e"Failed to View Summary"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"viewSummary()", l_e )
            ENDIF
            RETURN ( ( ( ( l_error + e"<br>" ) + e"Exception: " ) + JR_Str( l_e ) ) + e"<br>" )
                ELSE
                    Break( jvcN73069 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD search_0() CLASS InventoryHelper
   LOCAL l_stringUtil, l_keywords, jvrv, jvx := "", l_inventoryViewSearchInterface, l_result, jvcN73572, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringUtil := StringUtil_jcls():getInstance_0()
            l_keywords := Self:f_searchRequest:getParams_0():get_0():get_1( ::f_basicItemData:f_KEYWORDS )
            IF ( ( l_keywords == NIL ) .OR. ( l_keywords:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )
                jvrv := e"Please enter a keyword in the search field above the Search button."
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_inventoryViewSearchInterface := InventoryViewFactory_jcls():getInstance_1( Self:f_searchRequest )
            l_result := l_inventoryViewSearchInterface:searchSingleDynamicPage_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successful Inventory Dynamic Search", Self, e"searchSingleDynamicPage()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73572
            IF ValType( jvcN73572 ) != "C"
                jvcN73572 := JR_Caught( jvcN73572 )
                IF JR_InstanceOf( jvcN73572, "Exception" )
                l_e := jvcN73572
            l_error := e"Failed to search Inventory by keyword"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"searchSingleDynamicPage()", l_e )
            ENDIF
            RETURN ( ( ( ( l_error + e"<br>" ) + e"Exception: " ) + JR_Str( l_e ) ) + e"<br>" )
                ELSE
                    Break( jvcN73572 )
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



