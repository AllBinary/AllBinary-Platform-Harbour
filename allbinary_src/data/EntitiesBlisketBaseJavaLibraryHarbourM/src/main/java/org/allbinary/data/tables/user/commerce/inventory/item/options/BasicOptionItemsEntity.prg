// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_BasicOptionItemsEntity()
   METHOD jifaces()
   METHOD jinit_BasicOptionItemsEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS BasicOptionItemsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsEntity_jstatics
   RETURN Self

METHOD initFields_BasicOptionItemsEntity() CLASS BasicOptionItemsEntity
   BasicOptionItemsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"basicoptionitems"
   RETURN Self

METHOD jifaces() CLASS BasicOptionItemsEntity
   RETURN " BasicOptionItemsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_BasicOptionItemsEntity_0() CLASS BasicOptionItemsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_BasicOptionItemsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS BasicOptionItemsEntity
   LOCAL jvcN72240, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN72240
            IF ValType( jvcN72240 ) != "C"
                jvcN72240 := JR_Caught( jvcN72240 )
                IF JR_InstanceOf( jvcN72240, "Exception" )
                l_e := jvcN72240
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN72240 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS BasicOptionItemsEntity
   LOCAL jvcN72598, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( ::f_basicItemData:f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN72598
            IF ValType( jvcN72598 ) != "C"
                jvcN72598 := JR_Caught( jvcN72598 )
                IF JR_InstanceOf( jvcN72598, "Exception" )
                l_e := jvcN72598
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN72598 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS BasicOptionItemsEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( BasicOptionItemData_jcls():f_OPTION_ONE_TITLE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_DEFAULT_OPTION_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_DEFAULT_OPTION_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( BasicOptionItemData_jcls():f_OPTION_ONE_ONE_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_ONE_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_TWO_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_TWO_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_THREE_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_THREE_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_FOUR_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_FOUR_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_FIVE_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_FIVE_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_SIX_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_SIX_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_SEVEN_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_SEVEN_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_EIGHT_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_EIGHT_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_NINE_ITEM ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( BasicOptionItemData_jcls():f_OPTION_ONE_NINE_VALUE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS BasicOptionItemsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS BasicOptionItemsEntity
        ::AbSqlBean:updateWhere_3( ::f_basicItemData:f_ID, l_updatedValues:get_1( ::f_basicItemData:f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS BasicOptionItemsEntity
        RETURN ::AbSqlBean:dropTable_0()



