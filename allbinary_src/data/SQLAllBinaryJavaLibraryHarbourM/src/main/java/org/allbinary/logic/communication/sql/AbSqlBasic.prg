// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlBasic INHERIT JObject
   VAR f_logUtil
   VAR f_sqlConnectionPool
   VAR f_databaseConnectionInfoInterface
   VAR f_connectAttemptCounter INIT 0
   VAR f_conn
   VAR f_stringUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_stdUtil
   VAR f_sqlTypeStrings
   VAR f_sqlStrings
   VAR f_INSERT
   VAR f_UPDATE
   VAR f_FAILED_SQL_STATEMENT
   VAR f_SUCCESS_SQL_STATEMENT
   VAR f_METHOD_EXECUTED_SQL_STATEMENT
   VAR f_METHOD_CREATE
   VAR f_DATABASE_CREATED_LABEL
   VAR f_DATABASE_CREATION_FAILED_LABEL
   VAR f_SQL_CONNECTION_FAILED
   VAR f_SQL_CONNECTION_RETRYING
   VAR f_SQL_CONNECTION_RETRY
   VAR f_METHOD_CREATE_CONNECTION
   VAR f_METHOD_INITIALIZE
   VAR f_LOAD_JDBC_DRIVER_FAILED_LABEL
   METHOD initFields_AbSqlBasic()
   METHOD jinit_AbSqlBasic_1(l_databaseConnectionInfoInterface)
   METHOD executeSQLStatement_1(l_statement)
   METHOD create_1(l_databaseName)
   METHOD createConnection_0()
   METHOD initialize_0()
   METHOD getDatabaseConnectionInfoInterface_0()
   METHOD setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface)
ENDCLASS

CREATE CLASS AbSqlBasic_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlBasic_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlBasic_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlBasic_jstatics
   RETURN Self

METHOD initFields_AbSqlBasic() CLASS AbSqlBasic
   AbSqlBasic_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_sqlConnectionPool := SqlConnectionPool_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_stdUtil := StdUtil_jcls():getInstance_0()
    ::f_sqlTypeStrings := SqlTypeStrings_jcls():getInstance_0()
    ::f_sqlStrings := SqlStrings_jcls():getInstance_0()
    ::f_INSERT := e"insert"
    ::f_UPDATE := e"update"
    ::f_FAILED_SQL_STATEMENT := e"Failed\nSQL Statement: "
    ::f_SUCCESS_SQL_STATEMENT := e"Success\nSQL Statement: "
    ::f_METHOD_EXECUTED_SQL_STATEMENT := e"executedSQLStatement"
    ::f_METHOD_CREATE := e"create"
    ::f_DATABASE_CREATED_LABEL := e"Database Created: "
    ::f_DATABASE_CREATION_FAILED_LABEL := e"Database Creation Failed: "
    ::f_SQL_CONNECTION_FAILED := e"SQL Connection Failed"
    ::f_SQL_CONNECTION_RETRYING := e"SQL Connection Retrying"
    ::f_SQL_CONNECTION_RETRY := e"SQL Connection Retry"
    ::f_METHOD_CREATE_CONNECTION := e"createConnection()"
    ::f_METHOD_INITIALIZE := e"initialize"
    ::f_LOAD_JDBC_DRIVER_FAILED_LABEL := e"Load JDBC Driver Failed: "
   RETURN Self

    
METHOD jinit_AbSqlBasic_1(l_databaseConnectionInfoInterface) CLASS AbSqlBasic
   ::JObject:jinit_JObject_0()
   ::initFields_AbSqlBasic()
        Self:f_databaseConnectionInfoInterface := l_databaseConnectionInfoInterface
        Self:f_connectAttemptCounter := 0
        Self:f_conn := NIL
   RETURN Self

    
METHOD executeSQLStatement_1(l_statement) CLASS AbSqlBasic
   LOCAL l_stmt, l_rset, l_tempConnection, jvrv, jvx := "", jvcN76138, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::initialize_0()
            l_stmt := Self:f_conn:createStatement_0()
            l_stmt:execute_1( l_statement )
            l_rset := l_stmt:getResultSet_0()
            l_stmt:close_0()
            l_tempConnection := Self:f_conn
            Self:f_conn := NIL
            Self:f_sqlConnectionPool:add_2( ::getDatabaseConnectionInfoInterface_0():getUrl_0(), l_tempConnection )
            jvrv := l_rset
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76138
            IF ValType( jvcN76138 ) != "C"
                jvcN76138 := JR_Caught( jvcN76138 )
                IF JR_InstanceOf( jvcN76138, "SQLException" )
                l_e := jvcN76138
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_statement ), Self, ::f_METHOD_EXECUTED_SQL_STATEMENT, l_e )
            ENDIF
            Self:f_conn:close_0()
            Self:f_conn := NIL
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76138 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_1(l_databaseName) CLASS AbSqlBasic
   LOCAL jvrv, jvx := "", jvcN76735, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::executeSQLStatement_1( ( Self:f_sqlStrings:f_CREATE_DATABASE + l_databaseName ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_DATABASE_CREATED_LABEL + l_databaseName ), Self, Self:f_METHOD_CREATE )
            ENDIF
            jvrv := ( l_databaseName + Self:f_sqlStrings:f_CREATE_RETURN )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76735
            IF ValType( jvcN76735 ) != "C"
                jvcN76735 := JR_Caught( jvcN76735 )
                IF JR_InstanceOf( jvcN76735, "Exception" )
                l_e := jvcN76735
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_DATABASE_CREATION_FAILED_LABEL + l_databaseName ), Self, Self:f_METHOD_CREATE, l_e )
            ENDIF
            RETURN ( Self:f_DATABASE_CREATION_FAILED_LABEL + l_databaseName )
                ELSE
                    Break( jvcN76735 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createConnection_0() CLASS AbSqlBasic
   LOCAL jvcN77209, l_se, jvcN77412, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_conn := Self:f_sqlConnectionPool:get_1( ::getDatabaseConnectionInfoInterface_0():getUrl_0() )
        RECOVER USING jvcN77209
            IF ValType( jvcN77209 ) != "C"
                jvcN77209 := JR_Caught( jvcN77209 )
                IF JR_InstanceOf( jvcN77209, "SQLException" )
                l_se := jvcN77209
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_SQL_CONNECTION_RETRYING, Self, ::f_METHOD_CREATE_CONNECTION, l_se )
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                JThread_jcls():currentThread_0():sleep_1( 2000 )
                IF ( Self:f_connectAttemptCounter < 10 )
                    Self:f_connectAttemptCounter++
                    ::initialize_0()
                ENDIF
            RECOVER USING jvcN77412
                IF ValType( jvcN77412 ) != "C"
                    jvcN77412 := JR_Caught( jvcN77412 )
                    IF JR_InstanceOf( jvcN77412, "Exception" )
                    l_e := jvcN77412
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                    Self:f_logUtil:put_4( ( Self:f_SQL_CONNECTION_RETRY + l_se:getMessage_0() ), Self, Self:f_METHOD_CREATE_CONNECTION, l_e )
                ENDIF
                    ELSE
                        Break( jvcN77412 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN77209 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD initialize_0() CLASS AbSqlBasic
   LOCAL l_loader, l_jdbcDriverClass, jvcN77770, l_e, jvcN77753, l_se
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            // {
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_loader := JThread_jcls():currentThread_0():getContextClassLoader_0()
                    l_jdbcDriverClass := l_loader:loadClass_1( ::getDatabaseConnectionInfoInterface_0():getJdbcDriver_0() )
                    l_jdbcDriverClass:newInstance_0()
                RECOVER USING jvcN77770
                    IF ValType( jvcN77770 ) != "C"
                        jvcN77770 := JR_Caught( jvcN77770 )
                        IF JR_InstanceOf( jvcN77770, "Exception" )
                        l_e := jvcN77770
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                        Self:f_logUtil:put_4( ( Self:f_LOAD_JDBC_DRIVER_FAILED_LABEL + ::getDatabaseConnectionInfoInterface_0():getJdbcDriver_0() ), Self, ::f_METHOD_INITIALIZE, l_e )
                    ENDIF
                        ELSE
                            Break( jvcN77770 )
                        ENDIF
                    ENDIF
                END SEQUENCE
            // }
            ::createConnection_0()
        RECOVER USING jvcN77753
            IF ValType( jvcN77753 ) != "C"
                jvcN77753 := JR_Caught( jvcN77753 )
                IF JR_InstanceOf( jvcN77753, "Exception" )
                l_se := jvcN77753
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_SQL_CONNECTION_FAILED, Self, Self:f_METHOD_INITIALIZE, l_se )
            ENDIF
                ELSE
                    Break( jvcN77753 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getDatabaseConnectionInfoInterface_0() CLASS AbSqlBasic
        RETURN Self:f_databaseConnectionInfoInterface

    
METHOD setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface) CLASS AbSqlBasic
        Self:f_databaseConnectionInfoInterface := l_databaseConnectionInfoInterface
    RETURN NIL



