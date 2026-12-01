// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StaticPagesRequestHelper INHERIT AbContext
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_request
   VAR f_storeName
   VAR f_searchParams
   VAR f_xslFile
   METHOD initFields_StaticPagesRequestHelper()
   METHOD jifaces()
   METHOD jinit_StaticPagesRequestHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD email_0()
   METHOD generateStaticPages_0()
   METHOD makePublic_0()
ENDCLASS

CREATE CLASS StaticPagesRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesRequestHelper_jstatics
   RETURN Self

METHOD initFields_StaticPagesRequestHelper() CLASS StaticPagesRequestHelper
   StaticPagesRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StaticPagesRequestHelper
   RETURN " TagHelperInterface " + ::AbContext:jifaces()

    
METHOD jinit_StaticPagesRequestHelper_2(l_propertiesHashMap, l_pageContext) CLASS StaticPagesRequestHelper
        ::AbContext:jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        ::initFields_StaticPagesRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        Self:f_xslFile := l_propertiesHashMap:get_1( TransformInfoData_jcls():getInstance_0():f_TEMPLATEFILENAME )
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS StaticPagesRequestHelper
        Self:f_storeName := Self:f_request:getParameter_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        Self:f_searchParams := SearchParams():jinit_SearchParams_1( Self:f_request )
    RETURN NIL

    
METHOD email_0() CLASS StaticPagesRequestHelper
   LOCAL l_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody, l_adminBasicEmailInfo, l_storeAdminBasicEmailInfo, l_storeAdminEmailInfo, l_adminEmailInfo, l_adminUserEmailEventHandler, l_storeAdminUserEmailEventHandler, jvcN74099, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Generated Static Pages Notification Email", Self, e"email" )
            ENDIF
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( Self:f_storeName )
            l_adminEmailSubject := e"Generated Static Pages Email Notification"
            l_adminEmailTextBody := ( e"Generated static pages for store: " + Self:f_storeName )
            l_adminBasicEmailInfo := AdminEmailInfo():jinit_AdminEmailInfo_2( l_adminEmailSubject, l_adminEmailTextBody )
            l_storeAdminBasicEmailInfo := StoreEmailInfo():jinit_StoreEmailInfo_3( l_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody )
            l_storeAdminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_storeAdminBasicEmailInfo )
            l_adminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_adminBasicEmailInfo )
            l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_STOREGENERATINGSTATICPAGES )
            l_storeAdminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( UserEmailEventNameData_jcls():f_STOREGENERATINGSTATICPAGES, Self:f_abeClientInformation, l_storeFrontInterface )
            l_storeAdminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_STOREGENERATINGSTATICPAGES, l_storeAdminEmailInfo )
            l_adminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_STOREGENERATINGSTATICPAGES, l_adminEmailInfo )
        RECOVER USING jvcN74099
            IF ValType( jvcN74099 ) != "C"
                jvcN74099 := JR_Caught( jvcN74099 )
                IF JR_InstanceOf( jvcN74099, "Exception" )
                l_e := jvcN74099
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"email", l_e )
            ENDIF
                ELSE
                    Break( jvcN74099 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD generateStaticPages_0() CLASS StaticPagesRequestHelper
   LOCAL l_contentType, l_searchRequest, l_success, jvrv, jvx := "", jvcN75050, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_contentType := AcceptableResponseGenerator_jcls():getInstance_0():get_1( Self:f_request )
            l_searchRequest := SearchRequest():jinit_SearchRequest_6( NIL, Self:f_searchParams, Self:f_xslFile, l_contentType, ::getPropertiesHashMap_0(), ::getPageContext_0() )
            l_success := ProductListingFactory_jcls():getInstance_1( l_searchRequest ):generateAll_1( Self:f_storeName )
            ::email_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"generateStaticPages()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75050
            IF ValType( jvcN75050 ) != "C"
                jvcN75050 := JR_Caught( jvcN75050 )
                IF JR_InstanceOf( jvcN75050, "Exception" )
                l_e := jvcN75050
            l_error := e"Failed to generate staticpages table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateStaticPages()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75050 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD makePublic_0() CLASS StaticPagesRequestHelper
   LOCAL l_storeFrontInterface, l_fromAbPath, l_toAbPath, l_success, jvrv, jvx := "", jvcN75660, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( Self:f_storeName )
            l_fromAbPath := AbPath():jinit_AbPath_2( ( l_storeFrontInterface:getTestHtmlPath_0() + l_storeFrontInterface:getStaticPath_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_toAbPath := AbPath():jinit_AbPath_2( ( ( ( URLGLOBALS_jcls():getWebappPath_0() + l_storeFrontInterface:getName_0() ) + AbPathData_jcls():getInstance_0():f_SEPARATOR ) + l_storeFrontInterface:getStaticPath_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            FileUtil_jcls():getInstance_0():copy_2( l_fromAbPath, l_toAbPath )
            l_success := e"Made Public"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"makePublic()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75660
            IF ValType( jvcN75660 ) != "C"
                jvcN75660 := JR_Caught( jvcN75660 )
                IF JR_InstanceOf( jvcN75660, "Exception" )
                l_e := jvcN75660
            l_error := e"Failed to makePublic"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"makePublic()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75660 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



