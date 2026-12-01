// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.special
#include "hbclass.ch"

CREATE CLASS SpecialItemsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_SpecialItemsEntity()
   METHOD jifaces()
   METHOD jinit_SpecialItemsEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS SpecialItemsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsEntity_jstatics
   RETURN Self

METHOD initFields_SpecialItemsEntity() CLASS SpecialItemsEntity
   SpecialItemsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"specialitems"
   RETURN Self

METHOD jifaces() CLASS SpecialItemsEntity
   RETURN " SpecialItemsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_SpecialItemsEntity_0() CLASS SpecialItemsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_SpecialItemsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS SpecialItemsEntity
   LOCAL jvcN72145, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN72145
            IF ValType( jvcN72145 ) != "C"
                jvcN72145 := JR_Caught( jvcN72145 )
                IF JR_InstanceOf( jvcN72145, "Exception" )
                l_e := jvcN72145
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN72145 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS SpecialItemsEntity
   LOCAL jvcN72503, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( ::f_basicItemData:f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN72503
            IF ValType( jvcN72503 ) != "C"
                jvcN72503 := JR_Caught( jvcN72503 )
                IF JR_InstanceOf( jvcN72503, "Exception" )
                l_e := jvcN72503
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN72503 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS SpecialItemsEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( ::f_basicItemData:f_NUMBER ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_ENABLE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( SpecialItemData_jcls():f_START_TIME ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( SpecialItemData_jcls():f_END_TIME ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( ::f_basicItemData:f_PRICE ):append_1( e" DECIMAL (11,2) NOT NULL," ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS SpecialItemsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS SpecialItemsEntity
        ::AbSqlBean:updateWhere_3( ::f_basicItemData:f_ID, l_updatedValues:get_1( ::f_basicItemData:f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS SpecialItemsEntity
        RETURN ::AbSqlBean:dropTable_0()



