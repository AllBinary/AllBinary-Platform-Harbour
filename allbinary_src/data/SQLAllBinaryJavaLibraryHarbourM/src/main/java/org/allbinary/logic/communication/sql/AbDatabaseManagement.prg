// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbDatabaseManagement INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_sqlCommandLog
   VAR f_GRANT_ALL
   VAR f_DOT_STAR
   VAR f_TO
   VAR f_AT_LOCALHOST
   VAR f_IDENTIFIED_BY
   VAR f_WITH_GRANT_OPTION
   VAR f_FAILED
   VAR f_GET_HOST_NAME
   VAR f_METHOD_ADD_USER
   VAR f_METHOD_ADD_USERS
   VAR f_METHOD_ADD_DB
   VAR f_METHOD_ADD_DATABASES
   VAR f_METHOD_ADD_TABLES
   VAR f_UNABLE_TO_CREATE_USER
   VAR f_UNABLE_TO_CREATE_DATABASE
   VAR f_UNABLE_TO_CREATE_TABLES
   VAR f_ADD_TABLES_RESULTS_LABEL
   METHOD initFields_AbDatabaseManagement()
   MESSAGE jinit_AbDatabaseManagement_1_Dat_1df2b3f38e METHOD jm1(l_databaseConnectionInfoInterface)
   MESSAGE jinit_AbDatabaseManagement_1_DbC_60aabd86ae METHOD jm2(l_connectionInfo)
   METHOD getHostName_0()
   METHOD addDbUser_4(l_hostName, l_db, l_userName, l_password)
   METHOD addDbUser_3(l_db, l_userName, l_password)
   METHOD addDb_1(l_db)
   METHOD jinit_AbDatabaseManagement_1(a1)
ENDCLASS

CREATE CLASS AbDatabaseManagement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbDatabaseManagement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbDatabaseManagement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbDatabaseManagement_jstatics
   RETURN Self

METHOD initFields_AbDatabaseManagement() CLASS AbDatabaseManagement
   AbDatabaseManagement_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_sqlCommandLog := StringMaker():jinit_StringMaker_0()
    ::f_GRANT_ALL := e"GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
    ::f_DOT_STAR := e".*"
    ::f_TO := e" TO "
    ::f_AT_LOCALHOST := e"@localhost"
    ::f_IDENTIFIED_BY := e" IDENTIFIED BY '"
    ::f_WITH_GRANT_OPTION := e"' WITH GRANT OPTION"
    ::f_FAILED := e"Failed"
    ::f_GET_HOST_NAME := e"getHostName()"
    ::f_METHOD_ADD_USER := e"addUser()"
    ::f_METHOD_ADD_USERS := e"addUsers()"
    ::f_METHOD_ADD_DB := e"addDb()"
    ::f_METHOD_ADD_DATABASES := e"addDatabases()"
    ::f_METHOD_ADD_TABLES := e"addTables()"
    ::f_UNABLE_TO_CREATE_USER := e"Unable to Create User: "
    ::f_UNABLE_TO_CREATE_DATABASE := e"Unable to Create Database: "
    ::f_UNABLE_TO_CREATE_TABLES := e"Unable to Create Tables"
    ::f_ADD_TABLES_RESULTS_LABEL := e"Add Table Results: "
   RETURN Self

    
METHOD jm1(l_databaseConnectionInfoInterface) CLASS AbDatabaseManagement
        ::AbSqlBean:jinit_AbSqlBean_1( l_databaseConnectionInfoInterface )
        ::initFields_AbDatabaseManagement()
   RETURN Self

    
METHOD jm2(l_connectionInfo) CLASS AbDatabaseManagement
        ::AbSqlBean:jinit_AbSqlBean_1( l_connectionInfo )
        ::initFields_AbDatabaseManagement()
   RETURN Self

    
METHOD getHostName_0() CLASS AbDatabaseManagement
   LOCAL l_addr, jvrv, jvx := "", jvcN71339, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_addr := InetAddress_jcls():getLocalHost_0()
            jvrv := l_addr:getHostName_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71339
            IF ValType( jvcN71339 ) != "C"
                jvcN71339 := JR_Caught( jvcN71339 )
                IF JR_InstanceOf( jvcN71339, "Exception" )
                l_e := jvcN71339
            Self:f_logUtil:put_4( Self:f_FAILED, Self, ::f_GET_HOST_NAME, l_e )
            RETURN NIL
                ELSE
                    Break( jvcN71339 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDbUser_4(l_hostName, l_db, l_userName, l_password) CLASS AbDatabaseManagement
   LOCAL l_stringBuffer, l_sqlStatement
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_GRANT_ALL )
        l_stringBuffer:append_1( l_db )
        l_stringBuffer:append_1( Self:f_DOT_STAR )
        l_stringBuffer:append_1( Self:f_TO )
        l_stringBuffer:append_1( l_userName )
        l_stringBuffer:append_1( l_hostName )
        l_stringBuffer:append_1( Self:f_IDENTIFIED_BY )
        l_stringBuffer:append_1( l_password )
        l_stringBuffer:append_1( Self:f_WITH_GRANT_OPTION )
        l_sqlStatement := l_stringBuffer:toString_0()
        Self:f_sqlCommandLog:append_1( l_sqlStatement )
        Self:f_sqlCommandLog:append_1( Self:f_commonSeps:f_NEW_LINE )
        ::AbSqlBean:executeSQLStatement_1( l_sqlStatement )
        RETURN .T.

    
METHOD addDbUser_3(l_db, l_userName, l_password) CLASS AbDatabaseManagement
   LOCAL l_hostName, jvrv, jvx := "", jvcN72143, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDbUser_4( Self:f_AT_LOCALHOST, l_db, l_userName, l_password )
            l_hostName := ::getHostName_0()
            IF ( l_hostName != NIL )
                ::addDbUser_4( l_hostName, l_db, l_userName, l_password )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72143
            IF ValType( jvcN72143 ) != "C"
                jvcN72143 := JR_Caught( jvcN72143 )
                IF JR_InstanceOf( jvcN72143, "Exception" )
                l_e := jvcN72143
            Self:f_logUtil:put_4( ( Self:f_UNABLE_TO_CREATE_USER + l_userName ), Self, Self:f_METHOD_ADD_USER, l_e )
            RETURN .F.
                ELSE
                    Break( jvcN72143 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDb_1(l_db) CLASS AbDatabaseManagement
   LOCAL l_sqlStatement, jvrv, jvx := "", jvcN72522, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_sqlStatement := ( Self:f_sqlStrings:f_CREATE_DATABASE + l_db )
            Self:f_sqlCommandLog:append_1( l_sqlStatement )
            Self:f_sqlCommandLog:append_1( Self:f_commonSeps:f_NEW_LINE )
            ::AbSqlBean:executeSQLStatement_1( l_sqlStatement )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72522
            IF ValType( jvcN72522 ) != "C"
                jvcN72522 := JR_Caught( jvcN72522 )
                IF JR_InstanceOf( jvcN72522, "Exception" )
                l_e := jvcN72522
            Self:f_logUtil:put_4( ( Self:f_UNABLE_TO_CREATE_DATABASE + l_db ), Self, Self:f_METHOD_ADD_DB, l_e )
            RETURN .F.
                ELSE
                    Break( jvcN72522 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD jinit_AbDatabaseManagement_1(a1) CLASS AbDatabaseManagement
    IF JR_IsA(a1, "DatabaseConnectionInfoInterface")
        RETURN ::jinit_AbDatabaseManagement_1_Dat_1df2b3f38e(a1)
    ENDIF
    IF JR_IsA(a1, "DbConnectionInfo")
        RETURN ::jinit_AbDatabaseManagement_1_DbC_60aabd86ae(a1)
    ENDIF
    RETURN ::jinit_AbDatabaseManagement_1_Dat_1df2b3f38e(a1)


