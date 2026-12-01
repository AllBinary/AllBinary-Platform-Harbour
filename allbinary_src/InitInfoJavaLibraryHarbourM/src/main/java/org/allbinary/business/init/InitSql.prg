// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitSql INHERIT JObject
   VAR f_stringUtil
   VAR f_commonSeps
   VAR f_sqlTypeStrings
   VAR f_sqlStrings
   VAR f_stdUtil
   VAR f_INSERT
   VAR f_UPDATE
   VAR f_databaseConnectionInfoInterface
   VAR f_userid
   VAR f_password
   VAR f_tableName
   VAR f_conn
   VAR f_useridAndPassword INIT .F.
   VAR f_SUCCESS_SQL_STATEMENT
   VAR f_FAILED_SQL_STATEMENT
   VAR f_INIT_SQL
   VAR f_commonStrings
   VAR f_EQUAL_QUOTE
   VAR f_METHOD_GET_ROW
   VAR f_METHOD_UPDATE_WHERE
   VAR f_ROW_VALUE_LABEL
   VAR f_NO_RESULTS_IN_RESULT_SET
   VAR f_INSERT_END
   METHOD initFields_InitSql()
   METHOD jinit_InitSql_1(l_databaseConnectionInfoInterface)
   METHOD setTable_1(l_tableName)
   METHOD setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface)
   METHOD createTable_1(l_tableData)
   METHOD dropTable_0()
   METHOD getRow_1(l_keysAndValues)
   METHOD updateWhere_3(l_key, l_value, l_updatedKeyValuePairs)
   METHOD insert_1(l_values)
   METHOD getValue_1(l_value)
   METHOD executeSQLStatement_1(l_statement)
   METHOD createConnection_0()
   METHOD initialize_0()
   METHOD getDatabaseConnectionInfoInterface_0()
ENDCLASS

CREATE CLASS InitSql_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitSql_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitSql_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitSql_jstatics
   RETURN Self

METHOD initFields_InitSql() CLASS InitSql
   InitSql_jcls()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_sqlTypeStrings := SqlTypeStrings_jcls():getInstance_0()
    ::f_sqlStrings := SqlStrings_jcls():getInstance_0()
    ::f_stdUtil := StdUtil_jcls():getInstance_0()
    ::f_INSERT := e"insert"
    ::f_UPDATE := e"update"
    ::f_SUCCESS_SQL_STATEMENT := e"Success\nSQL Statement: "
    ::f_FAILED_SQL_STATEMENT := e"Failed\nSQL Statement: "
    ::f_INIT_SQL := e"InitSql"
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_EQUAL_QUOTE := e"=\""
    ::f_METHOD_GET_ROW := e"getRow()"
    ::f_METHOD_UPDATE_WHERE := e"updateWhere()"
    ::f_ROW_VALUE_LABEL := e"Row Value: "
    ::f_NO_RESULTS_IN_RESULT_SET := e"No Results in ResultSet"
    ::f_INSERT_END := e"')"
   RETURN Self

    
METHOD jinit_InitSql_1(l_databaseConnectionInfoInterface) CLASS InitSql
   ::JObject:jinit_JObject_0()
   ::initFields_InitSql()
        ::setDatabaseConnectionInfoInterface_1( l_databaseConnectionInfoInterface )
   RETURN Self

    
METHOD setTable_1(l_tableName) CLASS InitSql
        Self:f_tableName := l_tableName
    RETURN NIL

    
METHOD setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface) CLASS InitSql
        Self:f_databaseConnectionInfoInterface := l_databaseConnectionInfoInterface
    RETURN NIL

    
METHOD createTable_1(l_tableData) CLASS InitSql
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN75528, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Creating Table: " )
            l_stringBuffer:append_1( l_tableData )
            PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), ::f_INIT_SQL, e"createTable()" )
            ::executeSQLStatement_1( l_tableData )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75528
            IF ValType( jvcN75528 ) != "C"
                jvcN75528 := JR_Caught( jvcN75528 )
                IF JR_InstanceOf( jvcN75528, "Exception" )
                l_e := jvcN75528
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, ::f_INIT_SQL, e"createTable()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75528 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD dropTable_0() CLASS InitSql
   LOCAL l_sqlStatement, jvrv, jvx := "", jvcN76000, l_e
        l_sqlStatement := ( Self:f_sqlStrings:f_DROP_TABLE + Self:f_tableName )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::executeSQLStatement_1( l_sqlStatement )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76000
            IF ValType( jvcN76000 ) != "C"
                jvcN76000 := JR_Caught( jvcN76000 )
                IF JR_InstanceOf( jvcN76000, "Exception" )
                l_e := jvcN76000
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, ::f_INIT_SQL, e"dropTables()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76000 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRow_1(l_keysAndValues) CLASS InitSql
   LOCAL l_stringBuffer, l_result, l_set, l_keyArray, l_size, l_i, jvforN76560, l_key, l_value, l_sqlStatement, l_rset, l_resultSetMetaData, l_columnCount, l_index, jvforN77375, l_columnName, l_field, jvrv, jvx := "", jvcN76392, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT_ALL_FROM )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_result := NIL
            l_set := l_keysAndValues:keySet_0()
            l_keyArray := l_set:toArray_0()
            l_size := Len( l_keyArray )
            l_i := 0
            jvforN76560 := .T.
            DO WHILE IIF( jvforN76560, ( jvforN76560 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_key := l_keyArray[ l_i + 1 ]
                l_value := String_jcls():newString_1( l_keysAndValues:get_1( l_key ) )
                l_stringBuffer:append_1( l_key )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
                l_stringBuffer:append_1( ::getValue_1( l_value ) )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                IF ( l_i < JR_I32( l_size - 1 ) )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
                ENDIF
            ENDDO
            l_sqlStatement := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                PreLogUtil_jcls():put_3( ( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL + l_sqlStatement ), Self:f_INIT_SQL, Self:f_METHOD_GET_ROW )
            ENDIF
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_resultSetMetaData := l_rset:getMetaData_0()
            DO WHILE l_rset:next_0()
                l_result := ::f_stdUtil:createHashMap_0()
                l_columnCount := l_resultSetMetaData:getColumnCount_0()
                l_index := 1
                jvforN77375 := .T.
                DO WHILE IIF( jvforN77375, ( jvforN77375 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_columnCount ) )
                    l_columnName := l_resultSetMetaData:getColumnName_1( l_index )
                    l_field := l_rset:getString_1( l_columnName )
                    l_result:put_2( l_columnName, l_field )
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    PreLogUtil_jcls():put_3( ( Self:f_ROW_VALUE_LABEL + l_result:toString_0() ), Self:f_INIT_SQL, Self:f_METHOD_GET_ROW )
                ENDIF
                jvrv := l_result
                jvx := "r"
                EXIT
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():put_3( Self:f_NO_RESULTS_IN_RESULT_SET, Self:f_INIT_SQL, Self:f_METHOD_GET_ROW )
            ENDIF
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76392
            IF ValType( jvcN76392 ) != "C"
                jvcN76392 := JR_Caught( jvcN76392 )
                IF JR_InstanceOf( jvcN76392, "Exception" )
                l_e := jvcN76392
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( ( Self:f_FAILED_SQL_STATEMENT + JR_Str( l_stringBuffer ) ), Self:f_INIT_SQL, Self:f_METHOD_GET_ROW, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN76392 )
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

    
METHOD updateWhere_3(l_key, l_value, l_updatedKeyValuePairs) CLASS InitSql
   LOCAL l_stringBuffer, l_columnArray, l_size, l_i, jvforN78382, l_columnName, l_columnValue, l_sqlStatement, jvcN78279, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_UPDATE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SET )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_columnArray := l_updatedKeyValuePairs:keySet_0():toArray_0()
            l_size := Len( l_columnArray )
            l_i := 0
            jvforN78382 := .T.
            DO WHILE IIF( jvforN78382, ( jvforN78382 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_columnName := l_columnArray[ l_i + 1 ]:toString_0()
                l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
                l_stringBuffer:append_1( l_columnName )
                l_stringBuffer:append_1( Self:f_EQUAL_QUOTE )
                l_columnValue := l_updatedKeyValuePairs:get_1( l_columnName )
                IF ( l_columnValue == NIL )
                    l_columnValue := Self:f_stringUtil:f_EMPTY_STRING
                ELSE
                ENDIF
                l_stringBuffer:append_1( ::getValue_1( l_columnValue ) )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                IF ( l_i < JR_I32( l_size - 1 ) )
                    l_stringBuffer:append_1( Self:f_commonSeps:f_COMMA )
                ENDIF
            ENDDO
            l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
            l_stringBuffer:append_1( l_key )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
            l_stringBuffer:append_1( ::getValue_1( l_value ) )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
            l_sqlStatement := l_stringBuffer:toString_0()
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                PreLogUtil_jcls():put_3( ( Self:f_SUCCESS_SQL_STATEMENT + l_sqlStatement ), Self:f_INIT_SQL, ::f_METHOD_UPDATE_WHERE )
            ENDIF
        RECOVER USING jvcN78279
            IF ValType( jvcN78279 ) != "C"
                jvcN78279 := JR_Caught( jvcN78279 )
                IF JR_InstanceOf( jvcN78279, "Exception" )
                l_e := jvcN78279
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( ( Self:f_FAILED_SQL_STATEMENT + JR_Str( l_stringBuffer ) ), Self:f_INIT_SQL, ::f_METHOD_UPDATE_WHERE, l_e )
            ENDIF
                ELSE
                    Break( jvcN78279 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD insert_1(l_values) CLASS InitSql
   LOCAL l_stringBuffer, l_size, l_i, jvforN79791, l_value, l_sqlStatement, jvcN79737, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_INSERT_INTO )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_VALUES )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_size := l_values:size_0()
            l_i := 0
            jvforN79791 := .T.
            DO WHILE IIF( jvforN79791, ( jvforN79791 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < JR_I32( l_size - 1 ) ) )
                l_value := ::getValue_1( l_values:get_1( l_i ) )
                l_stringBuffer:append_1( l_value )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_SINGLE_QUOTE_COMMA_SEP )
            ENDDO
            l_value := ::getValue_1( l_values:get_1( JR_I32( l_values:size_0() - 1 ) ) )
            l_stringBuffer:append_1( l_value )
            l_stringBuffer:append_1( Self:f_INSERT_END )
            l_sqlStatement := l_stringBuffer:toString_0()
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                PreLogUtil_jcls():put_3( ( Self:f_SUCCESS_SQL_STATEMENT + l_sqlStatement ), Self:f_INIT_SQL, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN79737
            IF ValType( jvcN79737 ) != "C"
                jvcN79737 := JR_Caught( jvcN79737 )
                IF JR_InstanceOf( jvcN79737, "Exception" )
                l_e := jvcN79737
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer:toString_0() ), Self:f_INIT_SQL, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN79737 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getValue_1(l_value) CLASS InitSql
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_value )
            RETURN Self:f_stringUtil:f_EMPTY_STRING
        ELSE
            RETURN l_value
        ENDIF
    RETURN NIL

    
METHOD executeSQLStatement_1(l_statement) CLASS InitSql
   LOCAL l_stmt, l_rset, jvrv, jvx := "", jvcN80775, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_conn == NIL )
                ::initialize_0()
            ENDIF
            l_stmt := Self:f_conn:createStatement_0()
            l_stmt:execute_1( l_statement )
            l_rset := l_stmt:getResultSet_0()
            l_stmt:close_0()
            jvrv := l_rset
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN80775
            IF ValType( jvcN80775 ) != "C"
                jvcN80775 := JR_Caught( jvcN80775 )
                IF JR_InstanceOf( jvcN80775, "SQLException" )
                l_e := jvcN80775
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, ::f_INIT_SQL, e"executeSQLStatement()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN80775, "Exception" )
                l_e := jvcN80775
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, ::f_INIT_SQL, e"executeSQLStatement()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN80775 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createConnection_0() CLASS InitSql
   LOCAL jvcN81388, l_se
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_useridAndPassword == .T. )
                Self:f_conn := DriverManager_jcls():getConnection_3( Self:f_databaseConnectionInfoInterface:getUrl_0(), Self:f_userid, Self:f_password )
            ELSE
                Self:f_conn := DriverManager_jcls():getConnection_1( Self:f_databaseConnectionInfoInterface:getUrl_0() )
            ENDIF
        RECOVER USING jvcN81388
            IF ValType( jvcN81388 ) != "C"
                jvcN81388 := JR_Caught( jvcN81388 )
                IF JR_InstanceOf( jvcN81388, "SQLException" )
                l_se := jvcN81388
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, ::f_INIT_SQL, e"createConnection()", l_se )
            Break( JR_Throwable( l_se ) )
                ELSE
                    Break( jvcN81388 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD initialize_0() CLASS InitSql
   LOCAL l_jdbcDriver, jvcN81725, l_e, jvcN81717, l_se
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_jdbcDriver := Self:f_databaseConnectionInfoInterface:getJdbcDriver_0()
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Loading DbConnnectionInfo: " ):append_1( JR_GetClass( Self:f_databaseConnectionInfoInterface ):getName_0() ):append_1( e" Driver: " ):append_1( l_jdbcDriver ):toString_0(), Self:f_INIT_SQL, e"initialize()" )
                Class_jcls():forName_1( l_jdbcDriver ):newInstance_0()
            RECOVER USING jvcN81725
                IF ValType( jvcN81725 ) != "C"
                    jvcN81725 := JR_Caught( jvcN81725 )
                    IF JR_InstanceOf( jvcN81725, "Exception" )
                    l_e := jvcN81725
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                    PreLogUtil_jcls():putOE_4( ( e"LoadDriver Failed: " + Self:f_databaseConnectionInfoInterface:getJdbcDriver_0() ), Self:f_INIT_SQL, e"initialize()", l_e )
                ENDIF
                Break( JR_Throwable( l_e ) )
                    ELSE
                        Break( jvcN81725 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF ( ( Self:f_userid == NIL ) .AND. ( Self:f_password == NIL ) )
                Self:f_useridAndPassword := .T.
            ENDIF
            ::createConnection_0()
        RECOVER USING jvcN81717
            IF ValType( jvcN81717 ) != "C"
                jvcN81717 := JR_Caught( jvcN81717 )
                IF JR_InstanceOf( jvcN81717, "Exception" )
                l_se := jvcN81717
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, ::f_INIT_SQL, e"initialize()", l_se )
            ENDIF
            Break( JR_Throwable( l_se ) )
                ELSE
                    Break( jvcN81717 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getDatabaseConnectionInfoInterface_0() CLASS InitSql
        RETURN Self:f_databaseConnectionInfoInterface



