// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitInfoEntity INHERIT InitSql
   VAR f_NAME
   VAR f_NOTHING
   VAR f_tableName
   VAR f_tableData
   VAR f_NOT_IN_DB
   VAR f_METHOD_GET
   VAR f_METHOD_IS
   VAR f_METHOD_ADD
   VAR f_CREATED_SUCCESS
   VAR f_FAILED_TO_CREATE
   METHOD initFields_InitInfoEntity()
   METHOD jinit_InitInfoEntity_0()
   METHOD get_0()
   METHOD is_0()
   METHOD update_0()
   METHOD add_0()
   METHOD createTable_0()
ENDCLASS

CREATE CLASS InitInfoEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitInfoEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitInfoEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitInfoEntity_jstatics
   RETURN Self

METHOD initFields_InitInfoEntity() CLASS InitInfoEntity
   InitInfoEntity_jcls()
    ::f_NAME := e"InitInfoEntity"
    ::f_NOTHING := e"NOTHING"
    ::f_tableName := e"initdata"
    ::f_NOT_IN_DB := e"Not In DB"
    ::f_METHOD_GET := e"get()"
    ::f_METHOD_IS := e"is()"
    ::f_METHOD_ADD := e"add()"
    ::f_CREATED_SUCCESS := e" Created Successfully"
    ::f_FAILED_TO_CREATE := e"Failed to create "
   RETURN Self

    
METHOD jinit_InitInfoEntity_0() CLASS InitInfoEntity
   LOCAL l_stringBuffer
        ::InitSql:jinit_InitSql_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_InitInfoEntity()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( Self:f_NOTHING )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( InitInfo_jcls():getInstance_0():f_TESTING_7 )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( InitInfo_jcls():getInstance_0():f_TESTHTMLPATH_12 )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( InitInfo_jcls():getInstance_0():f_MAINPATH_8 )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( Self:f_NOTHING )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        Self:f_tableData := l_stringBuffer:toString_0()
        ::setTable_1( Self:f_tableName )
   RETURN Self

    
METHOD get_0() CLASS InitInfoEntity
   LOCAL l_keyAndValue, l_hashMap, jvrv, jvx := "", jvcN72941, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keyAndValue:put_2( Self:f_NOTHING, Self:f_NOTHING )
            l_hashMap := ::getRow_1( l_keyAndValue )
            IF ( l_hashMap != NIL )
                InitInfo_jcls():getInstance_0():set_1( l_hashMap )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    PreLogUtil_jcls():put_3( Self:f_NOT_IN_DB, ::f_NAME, Self:f_METHOD_GET )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN72941
            IF ValType( jvcN72941 ) != "C"
                jvcN72941 := JR_Caught( jvcN72941 )
                IF JR_InstanceOf( jvcN72941, "Exception" )
                l_e := jvcN72941
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self:f_NAME, Self:f_METHOD_GET, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72941 )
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

    
METHOD is_0() CLASS InitInfoEntity
   LOCAL l_keyAndValue, l_hashMap, jvrv, jvx := "", jvcN73498, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keyAndValue:put_2( Self:f_NOTHING, Self:f_NOTHING )
            l_hashMap := ::getRow_1( l_keyAndValue )
            IF ( l_hashMap != NIL )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    PreLogUtil_jcls():put_3( Self:f_NOT_IN_DB, Self:f_NAME, Self:f_METHOD_IS )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN73498
            IF ValType( jvcN73498 ) != "C"
                jvcN73498 := JR_Caught( jvcN73498 )
                IF JR_InstanceOf( jvcN73498, "Exception" )
                l_e := jvcN73498
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self:f_NAME, Self:f_METHOD_IS, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73498 )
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

    
METHOD update_0() CLASS InitInfoEntity
        ::updateWhere_3( ::f_NOTHING, ::f_NOTHING, InitInfo_jcls():getInstance_0():toHashMap_0() )
    RETURN NIL

    
METHOD add_0() CLASS InitInfoEntity
   LOCAL l_values, jvcN74100, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( Self:f_NOTHING )
            l_values:add_1( InitInfo_jcls():getInstance_0():getTesting_0() )
            l_values:add_1( InitInfo_jcls():getInstance_0():getTestHtmlPath_0() )
            l_values:add_1( InitInfo_jcls():getInstance_0():getMainPath_0() )
            ::insert_1( l_values )
        RECOVER USING jvcN74100
            IF ValType( jvcN74100 ) != "C"
                jvcN74100 := JR_Caught( jvcN74100 )
                IF JR_InstanceOf( jvcN74100, "Exception" )
                l_e := jvcN74100
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self:f_NAME, Self:f_METHOD_ADD, l_e )
            ENDIF
                ELSE
                    Break( jvcN74100 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTable_0() CLASS InitInfoEntity
   LOCAL l_stringBuffer
        IF ::InitSql:createTable_1( Self:f_tableData )
            RETURN ( Self:f_tableName + Self:f_CREATED_SUCCESS )
        ELSE
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_FAILED_TO_CREATE )
            l_stringBuffer:append_1( Self:f_tableData )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
            RETURN l_stringBuffer:toString_0()
        ENDIF
    RETURN NIL



