// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlTable INHERIT AbSqlBasic
   VAR f_logUtil
   VAR f_tableName
   VAR f_METHOD_CREATED_TABLE
   VAR f_METHOD_DROP_TABLE
   VAR f_TABLE_CREATION_SUCCESS
   VAR f_DROPPED_SUCCESS
   METHOD initFields_AbSqlTable()
   METHOD jinit_AbSqlTable_1(l_databaseConnectionInfoInterface)
   METHOD setTableName_1(l_tableName)
   METHOD getTableName_0()
   METHOD createTable_1(l_data)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS AbSqlTable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlTable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlTable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlTable_jstatics
   RETURN Self

METHOD initFields_AbSqlTable() CLASS AbSqlTable
   AbSqlTable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_METHOD_CREATED_TABLE := e"createTable()"
    ::f_METHOD_DROP_TABLE := e"dropTable()"
    ::f_TABLE_CREATION_SUCCESS := e"Table Creation Successful: "
    ::f_DROPPED_SUCCESS := e" Dropped Successfully"
   RETURN Self

    
METHOD jinit_AbSqlTable_1(l_databaseConnectionInfoInterface) CLASS AbSqlTable
        ::AbSqlBasic:jinit_AbSqlBasic_1( l_databaseConnectionInfoInterface )
        ::initFields_AbSqlTable()
   RETURN Self

    
METHOD setTableName_1(l_tableName) CLASS AbSqlTable
        Self:f_tableName := l_tableName
    RETURN NIL

    
METHOD getTableName_0() CLASS AbSqlTable
        RETURN Self:f_tableName

    
METHOD createTable_1(l_data) CLASS AbSqlTable
   LOCAL jvrv, jvx := "", jvcN70954, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::executeSQLStatement_1( l_data )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( ( ( Self:f_TABLE_CREATION_SUCCESS + Self:f_tableName ) + e" with statement: " ) + l_data ), Self, Self:f_METHOD_CREATED_TABLE )
            ENDIF
            jvrv := ( Self:f_tableName + Self:f_sqlStrings:f_CREATE_RETURN )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70954
            IF ValType( jvcN70954 ) != "C"
                jvcN70954 := JR_Caught( jvcN70954 )
                IF JR_InstanceOf( jvcN70954, "Exception" )
                l_e := jvcN70954
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( ( ( e"Table Creation Failed: " + Self:f_tableName ) + e" with statement: " ) + l_data ), Self, Self:f_METHOD_CREATED_TABLE, l_e )
            ENDIF
            RETURN ( ( e"Failed to Create " + Self:f_tableName ) + e" table." )
                ELSE
                    Break( jvcN70954 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD dropTable_0() CLASS AbSqlTable
   LOCAL l_sqlStatement, jvrv, jvx := "", jvcN71514, l_e
        l_sqlStatement := ( Self:f_sqlStrings:f_DROP_TABLE + Self:f_tableName )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::executeSQLStatement_1( l_sqlStatement )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( JR_Str( Self:f_SUCCESS_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_DROP_TABLE )
            ENDIF
            jvrv := ( ::f_tableName + Self:f_DROPPED_SUCCESS )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71514
            IF ValType( jvcN71514 ) != "C"
                jvcN71514 := JR_Caught( jvcN71514 )
                IF JR_InstanceOf( jvcN71514, "Exception" )
                l_e := jvcN71514
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( ( JR_Str( Self:f_FAILED_SQL_STATEMENT ) + l_sqlStatement ), Self, Self:f_METHOD_DROP_TABLE, l_e )
            ENDIF
            RETURN ( ( e"Failed to Drop " + ::f_tableName ) + e" table." )
                ELSE
                    Break( jvcN71514 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



