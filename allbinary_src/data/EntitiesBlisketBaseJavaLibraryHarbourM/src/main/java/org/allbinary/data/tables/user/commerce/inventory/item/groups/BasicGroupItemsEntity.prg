// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.groups
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_BasicGroupItemsEntity()
   METHOD jifaces()
   METHOD jinit_BasicGroupItemsEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS BasicGroupItemsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsEntity_jstatics
   RETURN Self

METHOD initFields_BasicGroupItemsEntity() CLASS BasicGroupItemsEntity
   BasicGroupItemsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"basicgroupeditems"
   RETURN Self

METHOD jifaces() CLASS BasicGroupItemsEntity
   RETURN " BasicGroupItemsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_BasicGroupItemsEntity_0() CLASS BasicGroupItemsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_BasicGroupItemsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS BasicGroupItemsEntity
   LOCAL jvcN72185, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN72185
            IF ValType( jvcN72185 ) != "C"
                jvcN72185 := JR_Caught( jvcN72185 )
                IF JR_InstanceOf( jvcN72185, "Exception" )
                l_e := jvcN72185
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN72185 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS BasicGroupItemsEntity
   LOCAL jvcN72543, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( ::f_basicItemData:f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN72543
            IF ValType( jvcN72543 ) != "C"
                jvcN72543 := JR_Caught( jvcN72543 )
                IF JR_InstanceOf( jvcN72543, "Exception" )
                l_e := jvcN72543
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN72543 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS BasicGroupItemsEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_ONE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_TWO ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_THREE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_FOUR ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_FIVE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_SIX ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_SEVEN ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_EIGHT ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_NINE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicGroupItemData_jcls():f_ITEM_TEN ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS BasicGroupItemsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS BasicGroupItemsEntity
        ::AbSqlBean:updateWhere_3( ::f_basicItemData:f_ID, l_updatedValues:get_1( ::f_basicItemData:f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS BasicGroupItemsEntity
        RETURN ::AbSqlBean:dropTable_0()



