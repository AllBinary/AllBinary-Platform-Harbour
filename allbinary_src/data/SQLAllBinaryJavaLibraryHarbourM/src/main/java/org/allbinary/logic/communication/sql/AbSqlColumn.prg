// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlColumn INHERIT AbSqlTable
   VAR f_logUtil
   VAR f_LARGEST_INT_VALUE_IN_COLUMN
   VAR f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN
   VAR f_METHOD_GET_COLUMN
   VAR f_METHOD_GET_COLUMN_WHERE
   VAR f_INVALID_RESULT
   METHOD initFields_AbSqlColumn()
   METHOD jinit_AbSqlColumn_1(l_databaseConnectionInfoInterface)
   METHOD getLargestIntegerInColumnWhere_3(l_columnName, l_key, l_value)
   METHOD getColumn_1(l_columnName)
   METHOD getColumnWhere_3(l_columnName, l_key, l_value)
ENDCLASS

CREATE CLASS AbSqlColumn_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlColumn_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlColumn_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlColumn_jstatics
   RETURN Self

METHOD initFields_AbSqlColumn() CLASS AbSqlColumn
   AbSqlColumn_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_LARGEST_INT_VALUE_IN_COLUMN := e"\nLargest Int Value in column: "
    ::f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN := e"getLargestIntegerInColumn"
    ::f_METHOD_GET_COLUMN := e"getColumn"
    ::f_METHOD_GET_COLUMN_WHERE := e"getColumnWhere"
    ::f_INVALID_RESULT := e"-1"
   RETURN Self

    
METHOD jinit_AbSqlColumn_1(l_databaseConnectionInfoInterface) CLASS AbSqlColumn
        ::AbSqlTable:jinit_AbSqlTable_1( l_databaseConnectionInfoInterface )
        ::initFields_AbSqlColumn()
   RETURN Self

    
METHOD getLargestIntegerInColumnWhere_3(l_columnName, l_key, l_value) CLASS AbSqlColumn
   LOCAL l_stringBuffer, l_sqlStatement, l_largest, l_rset, l_intValue, l_largestAsString, jvrv, jvx := "", jvcN71786, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT )
        l_stringBuffer:append_1( l_columnName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        l_stringBuffer:append_1( l_key )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
        l_stringBuffer:append_1( l_value )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
        l_sqlStatement := l_stringBuffer:toString_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_largest := 0
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            DO WHILE l_rset:next_0()
                l_intValue := l_rset:getInt_1( l_columnName )
                IF ( l_intValue > l_largest )
                    l_largest := l_intValue
                ENDIF
            ENDDO
            l_largestAsString := l_largest:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL )
                l_stringBuffer:append_1( l_sqlStatement )
                l_stringBuffer:append_1( Self:f_LARGEST_INT_VALUE_IN_COLUMN )
                l_stringBuffer:append_1( l_largestAsString )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN )
            ENDIF
            jvrv := l_largestAsString
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71786
            IF ValType( jvcN71786 ) != "C"
                jvcN71786 := JR_Caught( jvcN71786 )
                IF JR_InstanceOf( jvcN71786, "Exception" )
                l_e := jvcN71786
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, ::f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN, l_e )
            ENDIF
            RETURN Self:f_INVALID_RESULT
                ELSE
                    Break( jvcN71786 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getColumn_1(l_columnName) CLASS AbSqlColumn
   LOCAL l_column, l_stringBuffer, l_sqlStatement, l_rset, l_field, jvrv, jvx := "", jvcN72954, l_e
        l_column := BasicArrayListD():jinit_BasicArrayListD_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT )
        l_stringBuffer:append_1( l_columnName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_sqlStatement := l_stringBuffer:toString_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            DO WHILE l_rset:next_0()
                l_field := l_rset:getObject_1( l_columnName ):toString_0()
                l_column:add_1( l_field )
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL )
                l_stringBuffer:append_1( l_sqlStatement )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_COLUMN_VALUE )
                l_stringBuffer:append_1( l_column:toString_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET_COLUMN )
            ENDIF
            jvrv := l_column
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72954
            IF ValType( jvcN72954 ) != "C"
                jvcN72954 := JR_Caught( jvcN72954 )
                IF JR_InstanceOf( jvcN72954, "Exception" )
                l_e := jvcN72954
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, ::f_METHOD_GET_COLUMN, l_e )
            ENDIF
            RETURN l_column
                ELSE
                    Break( jvcN72954 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getColumnWhere_3(l_columnName, l_key, l_value) CLASS AbSqlColumn
   LOCAL l_stringBuffer, l_sqlStatement, l_column, l_rset, l_field, jvrv, jvx := "", jvcN74223, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT )
        l_stringBuffer:append_1( l_columnName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        l_stringBuffer:append_1( l_key )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
        l_stringBuffer:append_1( l_value )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
        l_sqlStatement := l_stringBuffer:toString_0()
        l_column := BasicArrayListD():jinit_BasicArrayListD_0()
        l_rset := NIL
        l_field := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            DO WHILE l_rset:next_0()
                l_field := l_rset:getObject_1( l_columnName ):toString_0()
                l_column:add_1( l_field )
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL )
                l_stringBuffer:append_1( l_sqlStatement )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_COLUMN_VALUE )
                l_stringBuffer:append_1( l_column:toString_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET_COLUMN_WHERE )
            ENDIF
            jvrv := l_column
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74223
            IF ValType( jvcN74223 ) != "C"
                jvcN74223 := JR_Caught( jvcN74223 )
                IF JR_InstanceOf( jvcN74223, "Exception" )
                l_e := jvcN74223
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_GET_COLUMN_WHERE, l_e )
            ENDIF
            RETURN l_column
                ELSE
                    Break( jvcN74223 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



