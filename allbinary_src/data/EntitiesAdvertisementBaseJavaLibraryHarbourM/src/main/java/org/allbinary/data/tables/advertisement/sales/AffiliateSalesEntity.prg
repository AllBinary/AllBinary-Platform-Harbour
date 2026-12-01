// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.sales
#include "hbclass.ch"

CREATE CLASS AffiliateSalesEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_AffiliateSalesEntity()
   METHOD jifaces()
   METHOD jinit_AffiliateSalesEntity_0()
   METHOD delete_1(l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS AffiliateSalesEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AffiliateSalesEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AffiliateSalesEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AffiliateSalesEntity_jstatics
   RETURN Self

METHOD initFields_AffiliateSalesEntity() CLASS AffiliateSalesEntity
   AffiliateSalesEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"affiliate"
   RETURN Self

METHOD jifaces() CLASS AffiliateSalesEntity
   RETURN " AffiliateSalesEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_AffiliateSalesEntity_0() CLASS AffiliateSalesEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_AffiliateSalesEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD delete_1(l_value) CLASS AffiliateSalesEntity
   LOCAL jvcN72072, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN72072
            IF ValType( jvcN72072 ) != "C"
                jvcN72072 := JR_Caught( jvcN72072 )
                IF JR_InstanceOf( jvcN72072, "Exception" )
                l_e := jvcN72072
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN72072 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS AffiliateSalesEntity
   LOCAL l_entryData, l_stringBuffer
        l_entryData := EntryData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( l_entryData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( GroupData_jcls():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DynamicObjectData_jcls():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_entryData:f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( l_entryData:f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( l_entryData:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS AffiliateSalesEntity
   LOCAL l_returnStr
        l_returnStr := ::AbSqlBean:createTable_1( ::createTableStatement_0() )
        RETURN l_returnStr

    
METHOD update_1(l_updatedValues) CLASS AffiliateSalesEntity
        ::AbSqlBean:updateWhere_3( EntryData_jcls():getInstance_0():f_ID, l_updatedValues:get_1( EntryData_jcls():getInstance_0():f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS AffiliateSalesEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1(l_values) CLASS AffiliateSalesEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL



