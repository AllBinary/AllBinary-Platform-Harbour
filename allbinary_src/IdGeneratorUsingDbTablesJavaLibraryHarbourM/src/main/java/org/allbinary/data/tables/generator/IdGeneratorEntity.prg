// Generated Code Do Not Modify
// package org.allbinary.data.tables.generator
#include "hbclass.ch"

CREATE CLASS IdGeneratorEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   VAR f_tableData
   VAR f_NAME
   VAR f_VALUE
   METHOD initFields_IdGeneratorEntity()
   METHOD jifaces()
   METHOD jinit_IdGeneratorEntity_0()
   METHOD get_1(l_name)
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD update_2(l_name, l_value)
   METHOD update_1(l_hashMap)
   METHOD createTable_0()
   METHOD dropTable_0()
   METHOD deleteWhere_2(l_key, l_value)
ENDCLASS

CREATE CLASS IdGeneratorEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IdGeneratorEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IdGeneratorEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IdGeneratorEntity_jstatics
   RETURN Self

METHOD initFields_IdGeneratorEntity() CLASS IdGeneratorEntity
   IdGeneratorEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"idgenerator"
    ::f_NAME := e"NAME"
    ::f_VALUE := e"VALUE"
   RETURN Self

METHOD jifaces() CLASS IdGeneratorEntity
   RETURN " IdGeneratorEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_IdGeneratorEntity_0() CLASS IdGeneratorEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_IdGeneratorEntity()
        Self:f_tableData := StringMaker():jinit_StringMaker_0():append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( ::f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( ::f_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( ::f_NAME ):append_1( Self:f_sqlStrings:f_END ):toString_0()
        ::AbSqlBean:setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD get_1(l_name) CLASS IdGeneratorEntity
   LOCAL l_keysAndValues, l_hashMap, l_value
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( Self:f_NAME, l_name )
        l_hashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        IF ( (l_hashMap:get_1( Self:f_NAME )):compareTo_1( l_name ) != 0 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"results do not match" ) ) )
        ENDIF
        l_value := l_hashMap:get_1( Self:f_VALUE )
        RETURN Long_jcls():parseLong_1( l_value )

    
METHOD insert_1(l_values) CLASS IdGeneratorEntity
   LOCAL jvcN72823, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
        RECOVER USING jvcN72823
            IF ValType( jvcN72823 ) != "C"
                jvcN72823 := JR_Caught( jvcN72823 )
                IF JR_InstanceOf( jvcN72823, "Exception" )
                l_e := jvcN72823
            Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
                ELSE
                    Break( jvcN72823 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS IdGeneratorEntity
   LOCAL jvcN73061, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( Self:f_NAME, l_value )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
        RECOVER USING jvcN73061
            IF ValType( jvcN73061 ) != "C"
                jvcN73061 := JR_Caught( jvcN73061 )
                IF JR_InstanceOf( jvcN73061, "Exception" )
                l_e := jvcN73061
            Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
                ELSE
                    Break( jvcN73061 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_2(l_name, l_value) CLASS IdGeneratorEntity
   LOCAL l_map
        l_map := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_map:put_2( Self:f_NAME, l_name )
        l_map:put_2( Self:f_VALUE, l_value:toString_0() )
        ::update_1( l_map )
    RETURN NIL

    
METHOD update_1(l_hashMap) CLASS IdGeneratorEntity
        ::AbSqlBean:updateWhere_3( Self:f_NAME, l_hashMap:get_1( Self:f_NAME ), l_hashMap )
    RETURN NIL

    
METHOD createTable_0() CLASS IdGeneratorEntity
   LOCAL l_returnStr
        l_returnStr := ::AbSqlBean:createTable_1( ::f_tableData )
        RETURN l_returnStr

    
METHOD dropTable_0() CLASS IdGeneratorEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD deleteWhere_2(l_key, l_value) CLASS IdGeneratorEntity
        ::AbSqlBean:deleteWhere_2( l_key, l_value )
    RETURN NIL



