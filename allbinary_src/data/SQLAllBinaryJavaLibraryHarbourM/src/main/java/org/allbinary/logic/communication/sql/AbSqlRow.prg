// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlRow INHERIT AbSqlColumn
   VAR f_logUtil
   VAR f_EQUAL_QUOTE
   VAR f_ESCAPE_QUOTES
   VAR f_GET_ROW
   VAR f_METHOD_GET_ROW
   VAR f_METHOD_GET_ROWS
   VAR f_METHOD_GET_ALL_ROWS
   VAR f_METHOD_UPDATE_WHERE
   VAR f_METHOD_GET_ROWS_WHERE_BETWEEN
   VAR f_METHOD_DELETE_WHERE
   VAR f_ROW_VALUE_LABEL
   VAR f_ROW_VALUES_LABEL
   VAR f_NO_RESULTS_IN_RESULT_SET
   VAR f_COLUMN_NAME_LABEL
   VAR f_INSERT_END
   METHOD initFields_AbSqlRow()
   METHOD jinit_AbSqlRow_1(l_databaseConnectionInfoInterface)
   METHOD getValue_1(l_value)
   METHOD updateWhere_3(l_key, l_value, l_updatedKeyValuePairs)
   METHOD updateWhere_2(l_whereKeyValuePairs, l_updatedKeyValuePairs)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD deleteWhere_1(l_keysAndValues)
   METHOD insert_1(l_values)
   METHOD getRow_1(l_keysAndValues)
   METHOD getRows_1(l_keysAndValues)
   METHOD getRows_2(l_keysAndValues, l_more)
   METHOD getAllRows_0()
   METHOD getRowsWhereBetween_4(l_whereKeyValuePairs, l_betweenColumn, l_smallest, l_largest)
   METHOD getRowsWhereBetween_3(l_betweenColumn, l_smallest, l_largest)
ENDCLASS

CREATE CLASS AbSqlRow_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlRow_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlRow_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlRow_jstatics
   RETURN Self

METHOD initFields_AbSqlRow() CLASS AbSqlRow
   AbSqlRow_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_EQUAL_QUOTE := e"=\""
    ::f_ESCAPE_QUOTES := e"\\\""
    ::f_GET_ROW := e"Row Value: "
    ::f_METHOD_GET_ROW := e"getRow()"
    ::f_METHOD_GET_ROWS := e"getRows()"
    ::f_METHOD_GET_ALL_ROWS := e"getAllRows()"
    ::f_METHOD_UPDATE_WHERE := e"updateWhere()"
    ::f_METHOD_GET_ROWS_WHERE_BETWEEN := e"getRowsWhereBetween()"
    ::f_METHOD_DELETE_WHERE := e"deleteWhere()"
    ::f_ROW_VALUE_LABEL := e"Row Value: "
    ::f_ROW_VALUES_LABEL := e"Row Values: "
    ::f_NO_RESULTS_IN_RESULT_SET := e"No Results in ResultSet"
    ::f_COLUMN_NAME_LABEL := e"columnName: "
    ::f_INSERT_END := e"')"
   RETURN Self

    
METHOD jinit_AbSqlRow_1(l_databaseConnectionInfoInterface) CLASS AbSqlRow
        ::AbSqlColumn:jinit_AbSqlColumn_1( l_databaseConnectionInfoInterface )
        ::initFields_AbSqlRow()
   RETURN Self

    
METHOD getValue_1(l_value) CLASS AbSqlRow
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_value )
            RETURN Self:f_stringUtil:f_EMPTY_STRING
        ELSE
            RETURN l_value
        ENDIF
    RETURN NIL

    
METHOD updateWhere_3(l_key, l_value, l_updatedKeyValuePairs) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_keyArray, l_size, l_i, jvforN72693, l_columnName, l_columnValue, l_sqlStatement, jvcN72576, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_UPDATE )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SET )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyArray := l_updatedKeyValuePairs:keySet_0():toArray_0()
            l_size := Len( l_keyArray )
            l_i := 0
            jvforN72693 := .T.
            DO WHILE IIF( jvforN72693, ( jvforN72693 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_columnName := l_keyArray[ l_i + 1 ]:toString_0()
                l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
                l_stringBuffer:append_1( l_columnName )
                l_stringBuffer:append_1( Self:f_EQUAL_QUOTE )
                l_columnValue := l_updatedKeyValuePairs:get_1( l_columnName )
                IF ( l_columnValue == NIL )
                    l_columnValue := Self:f_stringUtil:f_EMPTY_STRING
                ELSE
                    l_columnValue := Replace():jinit_Replace_2( Self:f_sqlStrings:f_CLOSE_QUOTE, Self:f_ESCAPE_QUOTES ):all_1( l_columnValue )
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
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_SUCCESS_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_UPDATE_WHERE )
            ENDIF
        RECOVER USING jvcN72576
            IF ValType( jvcN72576 ) != "C"
                jvcN72576 := JR_Caught( jvcN72576 )
                IF JR_InstanceOf( jvcN72576, "Exception" )
                l_e := jvcN72576
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, ::f_METHOD_UPDATE_WHERE, l_e )
            ENDIF
                ELSE
                    Break( jvcN72576 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateWhere_2(l_whereKeyValuePairs, l_updatedKeyValuePairs) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_keyArray, l_size, l_i, jvforN74278, l_columnName, l_columnValue, l_set, l_keyArray2, l_size2, jvforN75227, l_key, l_value, l_sqlStatement, jvcN74161, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_UPDATE )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SET )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyArray := l_updatedKeyValuePairs:keySet_0():toArray_0()
            l_size := Len( l_keyArray )
            l_i := 0
            jvforN74278 := .T.
            DO WHILE IIF( jvforN74278, ( jvforN74278 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_columnName := l_keyArray[ l_i + 1 ]:toString_0()
                l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
                l_stringBuffer:append_1( l_columnName )
                l_stringBuffer:append_1( Self:f_EQUAL_QUOTE )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_COLUMN_NAME_LABEL + l_columnName ), Self, Self:f_METHOD_UPDATE_WHERE )
                ENDIF
                l_columnValue := l_updatedKeyValuePairs:get_1( l_columnName )
                IF ( l_columnValue == NIL )
                    l_columnValue := Self:f_stringUtil:f_EMPTY_STRING
                ELSE
                    l_columnValue := Replace():jinit_Replace_2( Self:f_sqlStrings:f_CLOSE_QUOTE, Self:f_ESCAPE_QUOTES ):all_1( l_columnValue )
                ENDIF
                l_stringBuffer:append_1( ::getValue_1( l_columnValue ) )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                IF ( l_i < JR_I32( l_size - 1 ) )
                    l_stringBuffer:append_1( Self:f_commonSeps:f_COMMA )
                ENDIF
            ENDDO
            l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
            l_set := l_whereKeyValuePairs:keySet_0()
            l_keyArray2 := l_set:toArray_0()
            l_size2 := Len( l_keyArray2 )
            l_i := 0
            jvforN75227 := .T.
            DO WHILE IIF( jvforN75227, ( jvforN75227 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size2 ) )
                l_key := l_keyArray2[ l_i + 1 ]
                l_value := l_whereKeyValuePairs:get_1( l_key )
                // {
                    l_stringBuffer:append_1( l_key )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
                    l_stringBuffer:append_1( ::getValue_1( l_value ) )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                    IF ( l_i < JR_I32( l_size2 - 1 ) )
                        l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
                    ENDIF
                // }
            ENDDO
            l_sqlStatement := l_stringBuffer:toString_0()
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_SUCCESS_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_UPDATE_WHERE )
            ENDIF
        RECOVER USING jvcN74161
            IF ValType( jvcN74161 ) != "C"
                jvcN74161 := JR_Caught( jvcN74161 )
                IF JR_InstanceOf( jvcN74161, "Exception" )
                l_e := jvcN74161
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, ::f_METHOD_UPDATE_WHERE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74161 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD deleteWhere_2(l_key, l_value) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_sqlStatement, jvcN76517, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_DELETE )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        l_stringBuffer:append_1( l_key )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
        l_stringBuffer:append_1( l_value )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_sqlStatement := l_stringBuffer:toString_0()
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_SUCCESS_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_DELETE_WHERE )
            ENDIF
        RECOVER USING jvcN76517
            IF ValType( jvcN76517 ) != "C"
                jvcN76517 := JR_Caught( jvcN76517 )
                IF JR_InstanceOf( jvcN76517, "Exception" )
                l_e := jvcN76517
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_stringBuffer:toString_0() ), Self, Self:f_METHOD_DELETE_WHERE, l_e )
            ENDIF
                ELSE
                    Break( jvcN76517 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD deleteWhere_1(l_keysAndValues) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_set, l_keyArray, l_size, l_i, jvforN77349, l_key, l_value, l_sqlStatement, jvcN77190, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_DELETE )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_set := l_keysAndValues:keySet_0()
            l_keyArray := l_set:toArray_0()
            l_size := Len( l_keyArray )
            l_i := 0
            jvforN77349 := .T.
            DO WHILE IIF( jvforN77349, ( jvforN77349 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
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
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_SUCCESS_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_DELETE_WHERE )
            ENDIF
        RECOVER USING jvcN77190
            IF ValType( jvcN77190 ) != "C"
                jvcN77190 := JR_Caught( jvcN77190 )
                IF JR_InstanceOf( jvcN77190, "Exception" )
                l_e := jvcN77190
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_stringBuffer:toString_0() ), Self, Self:f_METHOD_DELETE_WHERE, l_e )
            ENDIF
                ELSE
                    Break( jvcN77190 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD insert_1(l_values) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_i, jvforN78413, l_value, l_sqlStatement, jvcN78405, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_INSERT_INTO )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_VALUES )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_i := 0
            jvforN78413 := .T.
            DO WHILE IIF( jvforN78413, ( jvforN78413 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < JR_I32( l_values:size_0() - 1 ) ) )
                l_value := ::getValue_1( l_values:get_1( l_i ) )
                l_value := Replace():jinit_Replace_2( Self:f_sqlStrings:f_ESCAPE, Self:f_sqlStrings:f_DOUBLE_ESCAPE ):all_1( l_value )
                l_stringBuffer:append_1( l_value )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_SINGLE_QUOTE_COMMA_SEP )
            ENDDO
            l_value := ::getValue_1( l_values:get_1( JR_I32( l_values:size_0() - 1 ) ) )
            l_value := Replace():jinit_Replace_2( Self:f_sqlStrings:f_ESCAPE, Self:f_sqlStrings:f_DOUBLE_ESCAPE ):all_1( l_value )
            l_stringBuffer:append_1( l_value )
            l_stringBuffer:append_1( Self:f_INSERT_END )
            l_sqlStatement := l_stringBuffer:toString_0()
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_SUCCESS_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_INSERT )
            ENDIF
        RECOVER USING jvcN78405
            IF ValType( jvcN78405 ) != "C"
                jvcN78405 := JR_Caught( jvcN78405 )
                IF JR_InstanceOf( jvcN78405, "Exception" )
                l_e := jvcN78405
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_stringBuffer:toString_0() ), Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN78405 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getRow_1(l_keysAndValues) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_result, l_set, l_keyArray, l_size, l_index, jvforN79771, l_key, l_value, l_sqlStatement, l_rset, l_resultSetMetaData, l_columnCount, jvforN80619, l_columnName, l_field, jvrv, jvx := "", jvcN79582, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT_ALL_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_result := NIL
            l_set := l_keysAndValues:keySet_0()
            l_keyArray := l_set:toArray_0()
            l_size := Len( l_keyArray )
            l_index := 0
            jvforN79771 := .T.
            DO WHILE IIF( jvforN79771, ( jvforN79771 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_key := l_keyArray[ l_index + 1 ]
                l_value := String_jcls():newString_1( l_keysAndValues:get_1( l_key ) )
                l_stringBuffer:append_1( l_key )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
                l_stringBuffer:append_1( ::getValue_1( l_value ) )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                IF ( l_index < JR_I32( l_size - 1 ) )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
                ENDIF
            ENDDO
            l_sqlStatement := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL + l_sqlStatement ), Self, Self:f_METHOD_GET_ROW )
            ENDIF
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_resultSetMetaData := l_rset:getMetaData_0()
            DO WHILE l_rset:next_0()
                l_result := Self:f_stdUtil:createHashMap_0()
                l_columnCount := l_resultSetMetaData:getColumnCount_0()
                l_index := 1
                jvforN80619 := .T.
                DO WHILE IIF( jvforN80619, ( jvforN80619 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_columnCount ) )
                    l_columnName := l_resultSetMetaData:getColumnName_1( l_index )
                    l_field := l_rset:getString_1( l_columnName )
                    l_result:put_2( l_columnName, l_field )
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_ROW_VALUE_LABEL + l_result:toString_0() ), Self, Self:f_METHOD_GET_ROW )
                ENDIF
                jvrv := l_result
                jvx := "r"
                EXIT
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:putF_3( Self:f_NO_RESULTS_IN_RESULT_SET, Self, Self:f_METHOD_GET_ROW )
            ENDIF
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN79582
            IF ValType( jvcN79582 ) != "C"
                jvcN79582 := JR_Caught( jvcN79582 )
                IF JR_InstanceOf( jvcN79582, "Exception" )
                l_e := jvcN79582
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, Self:f_METHOD_GET_ROW, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN79582 )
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

    
METHOD getRows_1(l_keysAndValues) CLASS AbSqlRow
        RETURN ::getRows_2( l_keysAndValues, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD getRows_2(l_keysAndValues, l_more) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_rows, l_set, l_keyArray, l_size, l_index, jvforN81835, l_key, l_value, l_sqlStatement, l_rset, l_resultSetMetaData, l_result, l_columnCount, jvforN82738, l_columnName, l_field, l_resultAsString, jvrv, jvx := "", jvcN81630, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT_ALL_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_rows := BasicArrayListD():jinit_BasicArrayListD_0()
            l_set := l_keysAndValues:keySet_0()
            l_keyArray := l_set:toArray_0()
            l_size := Len( l_keyArray )
            l_index := 0
            jvforN81835 := .T.
            DO WHILE IIF( jvforN81835, ( jvforN81835 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_key := l_keyArray[ l_index + 1 ]
                l_value := String_jcls():newString_1( l_keysAndValues:get_1( l_key ) )
                l_stringBuffer:append_1( l_key )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
                l_stringBuffer:append_1( ::getValue_1( l_value ) )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                IF ( l_index < JR_I32( l_size - 1 ) )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
                ENDIF
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL + JR_Str( l_stringBuffer ) ), Self, Self:f_METHOD_GET_ROWS )
            ENDIF
            l_stringBuffer:append_1( l_more )
            l_sqlStatement := l_stringBuffer:toString_0()
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_resultSetMetaData := l_rset:getMetaData_0()
            DO WHILE l_rset:next_0()
                l_result := Self:f_stdUtil:createHashMap_0()
                l_columnCount := l_resultSetMetaData:getColumnCount_0()
                l_index := 1
                jvforN82738 := .T.
                DO WHILE IIF( jvforN82738, ( jvforN82738 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_columnCount ) )
                    l_columnName := l_resultSetMetaData:getColumnName_1( l_index )
                    l_field := l_rset:getString_1( l_columnName )
                    l_result:put_2( l_columnName, l_field )
                ENDDO
                l_resultAsString := l_result:toString_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_GET_ROW + l_resultAsString ), Self, Self:f_METHOD_GET_ROWS )
                ENDIF
                l_rows:add_1( l_result )
            ENDDO
            jvrv := l_rows
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN81630
            IF ValType( jvcN81630 ) != "C"
                jvcN81630 := JR_Caught( jvcN81630 )
                IF JR_InstanceOf( jvcN81630, "Exception" )
                l_e := jvcN81630
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, Self:f_METHOD_GET_ROWS, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN81630 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getAllRows_0() CLASS AbSqlRow
   LOCAL l_stringBuffer, l_rows, l_sqlStatement, l_rset, l_resultSetMetaData, l_result, l_columnCount, l_index, jvforN84042, l_columnName, l_field, jvrv, jvx := "", jvcN83594, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT_ALL_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL + JR_Str( l_stringBuffer ) ), Self, Self:f_METHOD_GET_ALL_ROWS )
            ENDIF
            l_rows := BasicArrayListD():jinit_BasicArrayListD_0()
            l_sqlStatement := l_stringBuffer:toString_0()
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_resultSetMetaData := l_rset:getMetaData_0()
            DO WHILE l_rset:next_0()
                l_result := Self:f_stdUtil:createHashMap_0()
                l_columnCount := l_resultSetMetaData:getColumnCount_0()
                l_index := 1
                jvforN84042 := .T.
                DO WHILE IIF( jvforN84042, ( jvforN84042 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_columnCount ) )
                    l_columnName := l_resultSetMetaData:getColumnName_1( l_index )
                    l_field := l_rset:getString_1( l_columnName )
                    l_result:put_2( l_columnName, l_field )
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_ROW_VALUES_LABEL + l_result:toString_0() ), Self, Self:f_METHOD_GET_ALL_ROWS )
                ENDIF
                l_rows:add_1( l_result )
            ENDDO
            jvrv := l_rows
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN83594
            IF ValType( jvcN83594 ) != "C"
                jvcN83594 := JR_Caught( jvcN83594 )
                IF JR_InstanceOf( jvcN83594, "Exception" )
                l_e := jvcN83594
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, Self:f_METHOD_GET_ALL_ROWS, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN83594 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRowsWhereBetween_4(l_whereKeyValuePairs, l_betweenColumn, l_smallest, l_largest) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_rows, l_set, l_key, l_value, l_keyArray, l_size, l_index, jvforN85102, l_sqlStatement, l_rset, l_resultSetMetaData, l_result, l_columnNames, l_columnCount, l_columnName, l_field, jvforN86344, jvrv, jvx := "", jvcN84801, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT_ALL_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_rows := BasicArrayListD():jinit_BasicArrayListD_0()
            l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
            l_set := l_whereKeyValuePairs:keySet_0()
            l_key := NIL
            l_value := NIL
            l_keyArray := l_set:toArray_0()
            l_size := Len( l_keyArray )
            l_index := 0
            jvforN85102 := .T.
            DO WHILE IIF( jvforN85102, ( jvforN85102 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_key := l_keyArray[ l_index + 1 ]
                l_value := l_whereKeyValuePairs:get_1( l_key )
                l_stringBuffer:append_1( l_key )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
                l_stringBuffer:append_1( ::getValue_1( l_value ) )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
            ENDDO
            l_stringBuffer:append_1( l_betweenColumn )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_MORE_THAN_QUOTE )
            l_stringBuffer:append_1( l_smallest )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
            l_stringBuffer:append_1( l_betweenColumn )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_LESS_THAN_QUOTE )
            l_stringBuffer:append_1( l_largest )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
            l_sqlStatement := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL + l_sqlStatement ), Self, Self:f_METHOD_GET_ROWS_WHERE_BETWEEN )
            ENDIF
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_resultSetMetaData := l_rset:getMetaData_0()
            l_result := NIL
            l_columnNames := NIL
            l_columnCount := 0
            l_columnName := NIL
            l_field := NIL
            DO WHILE l_rset:next_0()
                l_result := Self:f_stdUtil:createHashMap_0()
                l_columnNames := BasicArrayListD():jinit_BasicArrayListD_0()
                l_columnCount := l_resultSetMetaData:getColumnCount_0()
                l_index := 1
                jvforN86344 := .T.
                DO WHILE IIF( jvforN86344, ( jvforN86344 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_columnCount ) )
                    l_columnName := l_resultSetMetaData:getColumnName_1( l_index )
                    l_field := l_rset:getString_1( l_columnName )
                    l_result:put_2( l_columnName, l_field )
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_ROW_VALUE_LABEL + l_result:toString_0() ), Self, Self:f_METHOD_GET_ROWS_WHERE_BETWEEN )
                ENDIF
                l_rows:add_1( l_result )
            ENDDO
            jvrv := l_rows
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN84801
            IF ValType( jvcN84801 ) != "C"
                jvcN84801 := JR_Caught( jvcN84801 )
                IF JR_InstanceOf( jvcN84801, "Exception" )
                l_e := jvcN84801
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, ::f_METHOD_GET_ROWS_WHERE_BETWEEN, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN84801 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getRowsWhereBetween_3(l_betweenColumn, l_smallest, l_largest) CLASS AbSqlRow
   LOCAL l_stringBuffer, l_rows, l_sqlStatement, l_rset, l_resultSetMetaData, l_columnName, l_field, l_result, l_columnNames, l_columnCount, l_index, jvforN88126, jvrv, jvx := "", jvcN87169, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT_ALL_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_rows := BasicArrayListD():jinit_BasicArrayListD_0()
            l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
            l_stringBuffer:append_1( l_betweenColumn )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_MORE_THAN_QUOTE )
            l_stringBuffer:append_1( l_smallest )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
            l_stringBuffer:append_1( l_betweenColumn )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_LESS_THAN_QUOTE )
            l_stringBuffer:append_1( l_largest )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
            l_sqlStatement := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL + l_sqlStatement ), Self, Self:f_METHOD_GET_ROWS_WHERE_BETWEEN )
            ENDIF
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_resultSetMetaData := l_rset:getMetaData_0()
            l_columnName := NIL
            l_field := NIL
            l_result := NIL
            l_columnNames := NIL
            l_columnCount := 0
            DO WHILE l_rset:next_0()
                l_result := Self:f_stdUtil:createHashMap_0()
                l_columnNames := BasicArrayListD():jinit_BasicArrayListD_0()
                l_columnCount := l_resultSetMetaData:getColumnCount_0()
                l_index := 1
                jvforN88126 := .T.
                DO WHILE IIF( jvforN88126, ( jvforN88126 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_columnCount ) )
                    l_columnName := l_resultSetMetaData:getColumnName_1( l_index )
                    l_field := l_rset:getString_1( l_columnName )
                    l_result:put_2( l_columnName, l_field )
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_ROW_VALUE_LABEL + l_result:toString_0() ), Self, Self:f_METHOD_GET_ROWS_WHERE_BETWEEN )
                ENDIF
                l_rows:add_1( l_result )
            ENDDO
            jvrv := l_rows
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN87169
            IF ValType( jvcN87169 ) != "C"
                jvcN87169 := JR_Caught( jvcN87169 )
                IF JR_InstanceOf( jvcN87169, "Exception" )
                l_e := jvcN87169
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( Self:f_FAILED_SQL_STATEMENT + l_stringBuffer ), Self, ::f_METHOD_GET_ROWS_WHERE_BETWEEN, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN87169 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



