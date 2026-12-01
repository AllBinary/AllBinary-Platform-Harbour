// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS InitDbCrypted INHERIT AbDatabaseManagement
   VAR f_logUtil
   VAR f_userDbInitInfo
   VAR f_inventoryDbInitInfo
   VAR f_historyDbInitInfo
   VAR f_staticpagesDbInitInfo
   VAR f_logDbInitInfo
   VAR f_SQL_FILE
   METHOD initFields_InitDbCrypted()
   METHOD jinit_InitDbCrypted_1(l_databaseConnectionInfoInterface)
   METHOD addUsers_0()
   METHOD addDatabases_0()
   METHOD addTables_0()
ENDCLASS

CREATE CLASS InitDbCrypted_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitDbCrypted_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitDbCrypted_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitDbCrypted_jstatics
   RETURN Self

METHOD initFields_InitDbCrypted() CLASS InitDbCrypted
   InitDbCrypted_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_SQL_FILE := e"initWeblisket.sql"
   RETURN Self

    
METHOD jinit_InitDbCrypted_1(l_databaseConnectionInfoInterface) CLASS InitDbCrypted
        ::AbDatabaseManagement:jinit_AbDatabaseManagement_1( l_databaseConnectionInfoInterface )
        ::initFields_InitDbCrypted()
   RETURN Self

    
METHOD addUsers_0() CLASS InitDbCrypted
   LOCAL l_CUSTOMERDB, l_CUSTOMERDBUSER, l_CUSTOMERDBPASSWORD, jvrv, jvx := "", l_INVENTORYDB, l_INVENTORYDBUSER, l_INVENTORYDBPASSWORD, l_HISTORYDB, l_HISTORYDBUSER, l_HISTORYDBPASSWORD, l_STATICPAGESDB, l_STATICPAGESDBUSER, l_STATICPAGESDBPASSWORD, l_LOGDB, l_LOGDBUSER, l_LOGDBPASSWORD, jvcN76054, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_METHOD_ADD_USERS )
            Self:f_userDbInitInfo := UserDbInitInfo():jinit_UserDbInitInfo_0()
            Self:f_inventoryDbInitInfo := InventoryDbInitInfo():jinit_InventoryDbInitInfo_0()
            Self:f_historyDbInitInfo := HistoryDbInitInfo():jinit_HistoryDbInitInfo_0()
            Self:f_staticpagesDbInitInfo := StaticPagesDbInitInfo():jinit_StaticPagesDbInitInfo_0()
            Self:f_logDbInitInfo := LogDbInitInfo():jinit_LogDbInitInfo_0()
            l_CUSTOMERDB := Self:f_userDbInitInfo:getName_0()
            l_CUSTOMERDBUSER := Self:f_userDbInitInfo:getUserName_0()
            l_CUSTOMERDBPASSWORD := Self:f_userDbInitInfo:getPassword_0()
            IF ( ! ::addDbUser_3( l_CUSTOMERDB, l_CUSTOMERDBUSER, l_CUSTOMERDBPASSWORD ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_USER ) + l_CUSTOMERDBUSER ), Self, Self:f_METHOD_ADD_USERS )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_INVENTORYDB := Self:f_inventoryDbInitInfo:getName_0()
            l_INVENTORYDBUSER := Self:f_inventoryDbInitInfo:getUserName_0()
            l_INVENTORYDBPASSWORD := Self:f_inventoryDbInitInfo:getPassword_0()
            IF ( ! ::addDbUser_3( l_INVENTORYDB, l_INVENTORYDBUSER, l_INVENTORYDBPASSWORD ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_USER ) + l_INVENTORYDBUSER ), Self, Self:f_METHOD_ADD_USERS )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_HISTORYDB := Self:f_historyDbInitInfo:getName_0()
            l_HISTORYDBUSER := Self:f_historyDbInitInfo:getUserName_0()
            l_HISTORYDBPASSWORD := Self:f_historyDbInitInfo:getPassword_0()
            IF ( ! ::addDbUser_3( l_HISTORYDB, l_HISTORYDBUSER, l_HISTORYDBPASSWORD ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_USER ) + l_HISTORYDBUSER ), Self, Self:f_METHOD_ADD_USERS )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_STATICPAGESDB := Self:f_staticpagesDbInitInfo:getName_0()
            l_STATICPAGESDBUSER := Self:f_staticpagesDbInitInfo:getUserName_0()
            l_STATICPAGESDBPASSWORD := Self:f_staticpagesDbInitInfo:getPassword_0()
            IF ( ! ::addDbUser_3( l_STATICPAGESDB, l_STATICPAGESDBUSER, l_STATICPAGESDBPASSWORD ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_USER ) + l_STATICPAGESDBUSER ), Self, Self:f_METHOD_ADD_USERS )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_LOGDB := Self:f_logDbInitInfo:getName_0()
            l_LOGDBUSER := Self:f_logDbInitInfo:getUserName_0()
            l_LOGDBPASSWORD := Self:f_logDbInitInfo:getPassword_0()
            IF ( ! ::addDbUser_3( l_LOGDB, l_LOGDBUSER, l_LOGDBPASSWORD ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_USER ) + l_LOGDBUSER ), Self, Self:f_METHOD_ADD_USERS )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_METHOD_ADD_USERS )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76054
            IF ValType( jvcN76054 ) != "C"
                jvcN76054 := JR_Caught( jvcN76054 )
                IF JR_InstanceOf( jvcN76054, "Exception" )
                l_e := jvcN76054
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_METHOD_ADD_USERS, l_e )
            RETURN .T.
                ELSE
                    Break( jvcN76054 )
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
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDatabases_0() CLASS InitDbCrypted
   LOCAL l_CUSTOMERDB, jvrv, jvx := "", l_INVENTORYDB, l_HISTORYDB, l_STATICPAGESDB, l_LOGDB, l_file, l_idOutData, jvcN77896, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_METHOD_ADD_DATABASES )
            Self:f_userDbInitInfo := UserDbInitInfo():jinit_UserDbInitInfo_0()
            Self:f_inventoryDbInitInfo := InventoryDbInitInfo():jinit_InventoryDbInitInfo_0()
            Self:f_historyDbInitInfo := HistoryDbInitInfo():jinit_HistoryDbInitInfo_0()
            Self:f_staticpagesDbInitInfo := StaticPagesDbInitInfo():jinit_StaticPagesDbInitInfo_0()
            Self:f_logDbInitInfo := LogDbInitInfo():jinit_LogDbInitInfo_0()
            l_CUSTOMERDB := Self:f_userDbInitInfo:getName_0()
            IF ( ! ::addDb_1( l_CUSTOMERDB ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_DATABASE ) + l_CUSTOMERDB ), Self, Self:f_METHOD_ADD_DATABASES )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_INVENTORYDB := Self:f_inventoryDbInitInfo:getName_0()
            IF ( ! ::addDb_1( l_INVENTORYDB ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_DATABASE ) + l_INVENTORYDB ), Self, Self:f_METHOD_ADD_DATABASES )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_HISTORYDB := Self:f_historyDbInitInfo:getName_0()
            IF ( ! ::addDb_1( l_HISTORYDB ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_DATABASE ) + l_HISTORYDB ), Self, Self:f_METHOD_ADD_DATABASES )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_STATICPAGESDB := Self:f_staticpagesDbInitInfo:getName_0()
            IF ( ! ::addDb_1( l_STATICPAGESDB ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_DATABASE ) + l_STATICPAGESDB ), Self, Self:f_METHOD_ADD_DATABASES )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_LOGDB := Self:f_logDbInitInfo:getName_0()
            IF ( ! ::addDb_1( l_LOGDB ) )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_UNABLE_TO_CREATE_DATABASE ) + l_LOGDB ), Self, Self:f_METHOD_ADD_DATABASES )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_file := FileFactory_jcls():getInstance_0():getInstance_1( Self:f_SQL_FILE )
            l_file:createNewFile_0()
            l_idOutData := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_file )
            l_idOutData:writeBytes_1( Self:f_sqlCommandLog:toString_0() )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77896
            IF ValType( jvcN77896 ) != "C"
                jvcN77896 := JR_Caught( jvcN77896 )
                IF JR_InstanceOf( jvcN77896, "Exception" )
                l_e := jvcN77896
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_METHOD_ADD_DATABASES, l_e )
            RETURN .T.
                ELSE
                    Break( jvcN77896 )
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
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addTables_0() CLASS InitDbCrypted
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN79328, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_METHOD_ADD_TABLES )
            l_stringBuffer:append_1( UserEntityFactory_jcls():getInstance_0():createTable_0() )
            l_stringBuffer:append_1( StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( BillingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_stringUtil:f_EMPTY_STRING ):createTable_0() )
            l_stringBuffer:append_1( ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_stringUtil:f_EMPTY_STRING ):createTable_0() )
            l_stringBuffer:append_1( PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( OrderHistoryEntityFactory_jcls():getInstance_0():createTable_0() )
            l_stringBuffer:append_1( OrderItemsEntityFactory_jcls():getInstance_0():createTable_0() )
            l_stringBuffer:append_1( TransactionEntityFactory_jcls():getInstance_0():getTransactionEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( TransactionResultEntityFactory_jcls():getInstance_0():getTransactionResultEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( PaymentGatewayEntityFactory_jcls():getInstance_0():createTable_0() )
            l_stringBuffer:append_1( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( InitInfoEntity():jinit_InitInfoEntity_0():createTable_0() )
            l_stringBuffer:append_1( LogTableEntityFactory_jcls():getInstance_0():getLogTableEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( StaticPagesEntityFactory_jcls():getInstance_0():getStaticPagesEntityInstance_0():createTable_0() )
            l_stringBuffer:append_1( TransformInfoEntityBuilder_jcls():getInstance_0():createTable_0() )
            Self:f_logUtil:putF_3( ( JR_Str( ::f_ADD_TABLES_RESULTS_LABEL ) + l_stringBuffer:toString_0() ), Self, Self:f_METHOD_ADD_TABLES )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN79328
            IF ValType( jvcN79328 ) != "C"
                jvcN79328 := JR_Caught( jvcN79328 )
                IF JR_InstanceOf( jvcN79328, "Exception" )
                l_e := jvcN79328
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_METHOD_ADD_TABLES, l_e )
            RETURN .F.
                ELSE
                    Break( jvcN79328 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



