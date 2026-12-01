// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlBean INHERIT AbSqlRow
   VAR f_logUtil
   VAR f_METHOD_GET_FIELD
   VAR f_METHOD_IS_SUBSET_OF_ENTRY
   METHOD initFields_AbSqlBean()
   METHOD jinit_AbSqlBean_1(l_databaseConnectionInfoInterface)
   METHOD getField_3(l_key, l_value, l_requestedField)
   METHOD getField_2(l_keysAndValues, l_requestedField)
   METHOD isSubsetOfEntry_3(l_key, l_value, l_columnsAndValues)
ENDCLASS

CREATE CLASS AbSqlBean_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlBean_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlBean_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlBean_jstatics
   RETURN Self

METHOD initFields_AbSqlBean() CLASS AbSqlBean
   AbSqlBean_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_METHOD_GET_FIELD := e"getField"
    ::f_METHOD_IS_SUBSET_OF_ENTRY := e"isSubsetOfEntry"
   RETURN Self

    
METHOD jinit_AbSqlBean_1(l_databaseConnectionInfoInterface) CLASS AbSqlBean
        ::AbSqlRow:jinit_AbSqlRow_1( l_databaseConnectionInfoInterface )
        ::initFields_AbSqlBean()
   RETURN Self

    
METHOD getField_3(l_key, l_value, l_requestedField) CLASS AbSqlBean
   LOCAL l_stringBuffer, l_sqlStatement, l_field, l_rset, jvrv, jvx := "", jvcN72028, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT )
        l_stringBuffer:append_1( l_requestedField )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        l_stringBuffer:append_1( l_key )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
        l_stringBuffer:append_1( l_value )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
        l_sqlStatement := l_stringBuffer:toString_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_field := Self:f_stringUtil:f_EMPTY_STRING
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            DO WHILE l_rset:next_0()
                l_field := l_rset:getString_1( l_requestedField )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL )
                    l_stringBuffer:append_1( l_sqlStatement )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_FIELD_VALUE )
                    l_stringBuffer:append_1( l_field )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET_FIELD )
                ENDIF
                jvrv := l_field
                jvx := "r"
                EXIT
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72028
            IF ValType( jvcN72028 ) != "C"
                jvcN72028 := JR_Caught( jvcN72028 )
                IF JR_InstanceOf( jvcN72028, "Exception" )
                l_e := jvcN72028
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, ::f_METHOD_GET_FIELD, l_e )
            ENDIF
            RETURN ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement )
                ELSE
                    Break( jvcN72028 )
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

    
METHOD getField_2(l_keysAndValues, l_requestedField) CLASS AbSqlBean
   LOCAL l_stringBuffer, l_field, l_set, l_keyArray, l_size, l_key, l_value, l_i, jvforN73327, l_sqlStatement, l_rset, jvrv, jvx := "", jvcN73068, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT )
        l_stringBuffer:append_1( l_requestedField )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_field := Self:f_stringUtil:f_EMPTY_STRING
            l_set := l_keysAndValues:keySet_0()
            l_keyArray := l_set:toArray_0()
            l_size := Len( l_keyArray )
            l_key := NIL
            l_value := NIL
            l_i := 0
            jvforN73327 := .T.
            DO WHILE IIF( jvforN73327, ( jvforN73327 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_key := l_keyArray[ l_i + 1 ]
                l_value := String_jcls():newString_1( l_keysAndValues:get_1( l_key ) )
                l_stringBuffer:append_1( l_key )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
                l_stringBuffer:append_1( l_value )
                l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
                IF ( l_i < JR_I32( l_size - 1 ) )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_AND )
                ENDIF
            ENDDO
            l_sqlStatement := l_stringBuffer:toString_0()
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            DO WHILE l_rset:next_0()
                l_field := l_rset:getString_1( l_requestedField )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_SQL_STATEMENT_LABEL )
                    l_stringBuffer:append_1( l_sqlStatement )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_FIELD_VALUE )
                    l_stringBuffer:append_1( l_field )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET_FIELD )
                ENDIF
                jvrv := l_field
                jvx := "r"
                EXIT
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73068
            IF ValType( jvcN73068 ) != "C"
                jvcN73068 := JR_Caught( jvcN73068 )
                IF JR_InstanceOf( jvcN73068, "Exception" )
                l_e := jvcN73068
            l_sqlStatement := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, ::f_METHOD_GET_FIELD, l_e )
            ENDIF
            RETURN ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement )
                ELSE
                    Break( jvcN73068 )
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

    
METHOD isSubsetOfEntry_3(l_key, l_value, l_columnsAndValues) CLASS AbSqlBean
   LOCAL l_stringBuffer, l_keyArray, l_size, l_i, jvforN74853, l_sqlStatement, l_rset, l_columnName, l_field, l_keyArray2, l_size2, jvforN75544, jvrv, jvx := "", jvcN74663, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_SELECT )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyArray := l_columnsAndValues:keySet_0():toArray_0()
            l_size := Len( l_keyArray )
            l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
            l_stringBuffer:append_1( l_key )
            l_i := 0
            jvforN74853 := .T.
            DO WHILE IIF( jvforN74853, ( jvforN74853 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
                l_stringBuffer:append_1( l_keyArray[ l_i + 1 ]:toString_0() )
            ENDDO
            l_stringBuffer:append_1( Self:f_sqlStrings:f_FROM )
            l_stringBuffer:append_1( ::getTableName_0() )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_WHERE )
            l_stringBuffer:append_1( l_key )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_EQUAL_QUOTE )
            l_stringBuffer:append_1( l_value )
            l_stringBuffer:append_1( Self:f_sqlStrings:f_CLOSE_QUOTE )
            l_sqlStatement := l_stringBuffer:toString_0()
            l_rset := ::executeSQLStatement_1( l_sqlStatement )
            l_columnName := NIL
            l_field := NIL
            DO WHILE l_rset:next_0()
                l_keyArray2 := l_columnsAndValues:keySet_0():toArray_0()
                l_size2 := Len( l_keyArray2 )
                l_i := 0
                jvforN75544 := .T.
                DO WHILE IIF( jvforN75544, ( jvforN75544 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size2 ) )
                    l_columnName := l_keyArray2[ l_i + 1 ]:toString_0()
                    l_field := l_rset:getObject_1( l_columnName ):toString_0()
                    IF ( l_field:compareTo_1( l_columnsAndValues:get_1( l_columnName ) ) != 0 )
                        jvrv := GLOBALS2_jcls():f_NOTASUBSET
                        jvx := "r"
                        EXIT
                    ENDIF
                ENDDO
                IF jvx == "r"
                    EXIT
                ENDIF
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ! JR_Eq( l_rset:getRow_0(), 1 ) )
                jvrv := GLOBALS2_jcls():f_NOTASUBSET
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := GLOBALS2_jcls():f_ISASUBSET
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN74663
            IF ValType( jvcN74663 ) != "C"
                jvcN74663 := JR_Caught( jvcN74663 )
                IF JR_InstanceOf( jvcN74663, "Exception" )
                l_e := jvcN74663
            l_sqlStatement := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, ::f_METHOD_IS_SUBSET_OF_ENTRY, l_e )
            ENDIF
            RETURN ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement )
                ELSE
                    Break( jvcN74663 )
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
    RETURN NIL



