// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS QuoteHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_portion
   METHOD initFields_QuoteHelper()
   METHOD jinit_QuoteHelper_2(l_hashMap, l_pageContext)
   METHOD emailUser_1(l_quoteRequest)
   METHOD emailAdmins_1(l_quoteRequest)
   METHOD email_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS QuoteHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteHelper_jstatics
   RETURN Self

METHOD initFields_QuoteHelper() CLASS QuoteHelper
   QuoteHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_QuoteHelper_2(l_hashMap, l_pageContext) CLASS QuoteHelper
   LOCAL l_storeName
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_QuoteHelper()
        l_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ELSE
            Self:f_storeFrontInterface := StoreFront():jinit_StoreFront_0()
        ENDIF
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD emailUser_1(l_quoteRequest) CLASS QuoteHelper
   LOCAL l_user, l_userEmailSubject, l_stringBuffer, l_userEmailTextBody, l_basicEmailInfo, l_emailInfo, l_userEmailEventHandler
        l_user := UserEntityFactory_jcls():getInstance_0():getUser_1( l_quoteRequest:getUserName_0() )
        l_userEmailSubject := e"Quote Request Receipt"
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"This is just a verification email. " )
        l_stringBuffer:append_1( e"We usually respond to quote request within 24 hours." )
        l_stringBuffer:append_1( e"\n\nThank You For Your Business." )
        l_userEmailTextBody := l_stringBuffer:toString_0()
        l_basicEmailInfo := StoreEmailInfo():jinit_StoreEmailInfo_3( Self:f_storeFrontInterface, l_userEmailSubject, l_userEmailTextBody )
        l_emailInfo := EmailInfo():jinit_EmailInfo_1( l_basicEmailInfo )
        l_userEmailEventHandler := UserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_QUOTEREQUEST, l_user )
        l_userEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_QUOTEREQUEST, l_emailInfo )
    RETURN NIL

    
METHOD emailAdmins_1(l_quoteRequest) CLASS QuoteHelper
   LOCAL l_adminEmailSubject, l_stringBuffer, l_adminEmailTextBody, l_basicEmailInfo, l_emailInfo, l_storeAdminUserEmailEventHandler, l_adminUserEmailEventHandler
        l_adminEmailSubject := e"Quote Request"
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"\nUserName: " )
        l_stringBuffer:append_1( l_quoteRequest:getUserName_0() )
        l_stringBuffer:append_1( e"\nProject Info: \n" )
        l_stringBuffer:append_1( l_quoteRequest:getProjectInfo_0() )
        l_stringBuffer:append_1( e"\nUser Comments: \n" )
        l_stringBuffer:append_1( l_quoteRequest:getUserComments_0() )
        l_stringBuffer:append_1( e"\nBudget: \n" )
        l_stringBuffer:append_1( l_quoteRequest:getBudget_0() )
        l_stringBuffer:append_1( e"\nTime Frame: \n" )
        l_stringBuffer:append_1( l_quoteRequest:getTimeFrame_0() )
        l_stringBuffer:append_1( e"\nComments: \n" )
        l_stringBuffer:append_1( l_quoteRequest:getComments_0() )
        l_adminEmailTextBody := l_stringBuffer:toString_0()
        l_basicEmailInfo := StoreEmailInfo():jinit_StoreEmailInfo_3( Self:f_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody )
        l_emailInfo := EmailInfo():jinit_EmailInfo_1( l_basicEmailInfo )
        l_storeAdminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_QUOTEREQUEST )
        l_adminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( UserEmailEventNameData_jcls():f_QUOTEREQUEST, Self:f_abeClientInformation, Self:f_storeFrontInterface )
        l_storeAdminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_QUOTEREQUEST, l_emailInfo )
        l_adminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_QUOTEREQUEST, l_emailInfo )
    RETURN NIL

    
METHOD email_0() CLASS QuoteHelper
   LOCAL l_quoteRequestEntity, l_userName, l_vector, l_id, l_size, l_index, jvforN79504, l_nextId, l_quoteRequest, jvrv, jvx := "", jvcN79247, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_quoteRequestEntity := QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0()
            l_userName := Self:f_weblisketSession:getUserName_0()
            l_vector := l_quoteRequestEntity:getIds_1( l_userName )
            l_id := 0
            l_size := l_vector:size_0()
            l_index := 0
            jvforN79504 := .T.
            DO WHILE IIF( jvforN79504, ( jvforN79504 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_nextId := (l_vector:get_1( l_index )):intValue_0()
                IF ( l_id < l_nextId )
                    l_id := l_nextId
                ENDIF
            ENDDO
            l_quoteRequest := l_quoteRequestEntity:get_2( l_userName, l_id )
            IF ( l_quoteRequest != NIL )
                ::emailUser_1( l_quoteRequest )
                ::emailAdmins_1( l_quoteRequest )
                jvrv := e"Thank You For Your Business.<p/>"
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No Quote Request" ) ) )
            ENDIF
        RECOVER USING jvcN79247
            IF ValType( jvcN79247 ) != "C"
                jvcN79247 := JR_Caught( jvcN79247 )
                IF JR_InstanceOf( jvcN79247, "Exception" )
                l_e := jvcN79247
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"email", l_e )
            ENDIF
            RETURN e"Thank You For Your Business.<p>"
                ELSE
                    Break( jvcN79247 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS QuoteHelper
   LOCAL l_success, jvrv, jvx := "", jvcN80094, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN80094
            IF ValType( jvcN80094 ) != "C"
                jvcN80094 := JR_Caught( jvcN80094 )
                IF JR_InstanceOf( jvcN80094, "Exception" )
                l_e := jvcN80094
            l_error := e"Failed to drop QuoteRequest table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN80094 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS QuoteHelper
   LOCAL l_success, jvrv, jvx := "", jvcN80536, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN80536
            IF ValType( jvcN80536 ) != "C"
                jvcN80536 := JR_Caught( jvcN80536 )
                IF JR_InstanceOf( jvcN80536, "Exception" )
                l_e := jvcN80536
            l_error := e"Failed to create new QuoteRequest table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN80536 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS QuoteHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN80948, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0(), ::f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN80948
            IF ValType( jvcN80948 ) != "C"
                jvcN80948 := JR_Caught( jvcN80948 )
                IF JR_InstanceOf( jvcN80948, "Exception" )
                l_e := jvcN80948
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN80948 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS QuoteHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN81432, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN81432
            IF ValType( jvcN81432 ) != "C"
                jvcN81432 := JR_Caught( jvcN81432 )
                IF JR_InstanceOf( jvcN81432, "Exception" )
                l_e := jvcN81432
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN81432 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



