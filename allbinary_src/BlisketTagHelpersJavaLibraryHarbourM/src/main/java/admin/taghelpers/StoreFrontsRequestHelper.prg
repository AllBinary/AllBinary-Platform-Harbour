// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_pageContext
   VAR f_request
   VAR f_weblisketSession
   VAR f_storeName
   VAR f_modifyingStoreFrontInterface
   VAR f_portion
   METHOD initFields_StoreFrontsRequestHelper()
   METHOD jinit_StoreFrontsRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD update_0()
   METHOD sendStoreCreatedEmails_0()
   METHOD install_0()
   METHOD insert_0()
   METHOD delete_0()
ENDCLASS

CREATE CLASS StoreFrontsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsRequestHelper_jstatics
   RETURN Self

METHOD initFields_StoreFrontsRequestHelper() CLASS StoreFrontsRequestHelper
   StoreFrontsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontsRequestHelper_2(l_hashMap, l_pageContext) CLASS StoreFrontsRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_StoreFrontsRequestHelper()
        Self:f_pageContext := l_pageContext
        Self:f_request := l_pageContext:getRequest_0()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS StoreFrontsRequestHelper
        Self:f_storeName := Self:f_weblisketSession:getStoreName_0()
        Self:f_modifyingStoreFrontInterface := StoreFront():jinit_StoreFront_1( Self:f_request )
    RETURN NIL

    
METHOD update_0() CLASS StoreFrontsRequestHelper
   LOCAL l_success, l_hashMapData, jvrv, jvx := "", jvcN73959, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Updated Successfully"
            l_hashMapData := Self:f_modifyingStoreFrontInterface:toHashMap_0()
            StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():update_1( l_hashMapData )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73959
            IF ValType( jvcN73959 ) != "C"
                jvcN73959 := JR_Caught( jvcN73959 )
                IF JR_InstanceOf( jvcN73959, "Exception" )
                l_e := jvcN73959
            l_error := e"Failed to update storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73959 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD sendStoreCreatedEmails_0() CLASS StoreFrontsRequestHelper
   LOCAL l_storeManagerEmailSubject, l_adminEmailSubject, l_stringBuffer, l_adminEmailTextBody, l_adminBasicEmailInfo, l_storeAdminBasicEmailInfo, l_storeAdminEmailInfo, l_adminEmailInfo, l_adminUserEmailEventHandler, l_storeAdminUserEmailEventHandler
        l_storeManagerEmailSubject := ( e"Store Manager Nofification For Store: " + Self:f_modifyingStoreFrontInterface:getName_0() )
        l_adminEmailSubject := ( e"Admin Notification For Store: " + Self:f_modifyingStoreFrontInterface:getName_0() )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Store Created: " )
        l_stringBuffer:append_1( Self:f_modifyingStoreFrontInterface:getName_0() )
        l_stringBuffer:append_1( e"\n\n" )
        l_stringBuffer:append_1( e"Click here for the Admin Interface:\n" )
        l_stringBuffer:append_1( Self:f_modifyingStoreFrontInterface:getCurrentHomeHostName_0() )
        l_stringBuffer:append_1( e"/admin/login.jsp\n\n" )
        l_stringBuffer:append_1( e"Goto Your Store:\n" )
        l_stringBuffer:append_1( Self:f_modifyingStoreFrontInterface:getCurrentHomeHostName_0() )
        l_stringBuffer:append_1( Self:f_modifyingStoreFrontInterface:getName_0() )
        l_stringBuffer:append_1( e"/index.jsp" )
        l_stringBuffer:append_1( e"\n\n" )
        l_stringBuffer:append_1( e"UserName: " )
        l_stringBuffer:append_1( Self:f_weblisketSession:getUserName_0() )
        l_adminEmailTextBody := l_stringBuffer:toString_0()
        l_adminBasicEmailInfo := AdminEmailInfo():jinit_AdminEmailInfo_2( l_adminEmailSubject, l_adminEmailTextBody )
        l_storeAdminBasicEmailInfo := StoreEmailInfo():jinit_StoreEmailInfo_3( Self:f_modifyingStoreFrontInterface, l_storeManagerEmailSubject, l_adminEmailTextBody )
        l_storeAdminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_storeAdminBasicEmailInfo )
        l_adminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_adminBasicEmailInfo )
        l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_STORECREATED )
        l_storeAdminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( UserEmailEventNameData_jcls():f_STORECREATED, Self:f_abeClientInformation, Self:f_modifyingStoreFrontInterface )
        l_storeAdminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_STORECREATED, l_storeAdminEmailInfo )
        l_adminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_STORECREATED, l_adminEmailInfo )
    RETURN NIL

    
METHOD install_0() CLASS StoreFrontsRequestHelper
   LOCAL l_stringBuffer, l_success, jvrv, jvx := "", jvcN75613, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Intall StoreFront Successfully: " )
            l_stringBuffer:appendint_1( Self:f_portion:getCurrent_0():intValue_0() )
            l_stringBuffer:append_1( e" of " )
            l_stringBuffer:appendint_1( Self:f_portion:getTotal_0():intValue_0() )
            l_success := l_stringBuffer:toString_0()
            Self:f_modifyingStoreFrontInterface:install_2( Self:f_portion:getCurrent_0():intValue_0(), Self:f_portion:getTotal_0():intValue_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"install()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75613
            IF ValType( jvcN75613 ) != "C"
                jvcN75613 := JR_Caught( jvcN75613 )
                IF JR_InstanceOf( jvcN75613, "Exception" )
                l_e := jvcN75613
            l_error := e"Failed to Install storefront"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"install()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75613 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS StoreFrontsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN76286, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Added Successfully"
            l_values := Self:f_modifyingStoreFrontInterface:toVector_0()
            StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76286
            IF ValType( jvcN76286 ) != "C"
                jvcN76286 := JR_Caught( jvcN76286 )
                IF JR_InstanceOf( jvcN76286, "Exception" )
                l_e := jvcN76286
            l_error := e"Failed to add storefront"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76286 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS StoreFrontsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN76767, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Delete Successfully"
            StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():delete_1( Self:f_storeName )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76767
            IF ValType( jvcN76767 ) != "C"
                jvcN76767 := JR_Caught( jvcN76767 )
                IF JR_InstanceOf( jvcN76767, "Exception" )
                l_e := jvcN76767
            l_error := e"Failed to delete storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76767 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



