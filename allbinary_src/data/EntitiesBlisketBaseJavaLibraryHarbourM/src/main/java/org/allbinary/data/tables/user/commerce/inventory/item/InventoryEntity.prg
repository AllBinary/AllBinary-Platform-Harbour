// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS InventoryEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_InventoryEntity()
   METHOD jifaces()
   METHOD jinit_InventoryEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD getItems_1(l_storeFrontInterface)
   METHOD getItem_1(l_id)
   METHOD getWeight_1(l_id)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
   METHOD deleteWhere_2(l_key, l_value)
ENDCLASS

CREATE CLASS InventoryEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryEntity_jstatics
   RETURN Self

METHOD initFields_InventoryEntity() CLASS InventoryEntity
   InventoryEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"basicinventory"
   RETURN Self

METHOD jifaces() CLASS InventoryEntity
   RETURN " InventoryEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_InventoryEntity_0() CLASS InventoryEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_InventoryEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS InventoryEntity
   LOCAL jvcN74957, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN74957
            IF ValType( jvcN74957 ) != "C"
                jvcN74957 := JR_Caught( jvcN74957 )
                IF JR_InstanceOf( jvcN74957, "Exception" )
                l_e := jvcN74957
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN74957 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS InventoryEntity
   LOCAL jvcN75315, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( ::f_basicItemData:f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN75315
            IF ValType( jvcN75315 ) != "C"
                jvcN75315 := JR_Caught( jvcN75315 )
                IF JR_InstanceOf( jvcN75315, "Exception" )
                l_e := jvcN75315
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN75315 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getItems_1(l_storeFrontInterface) CLASS InventoryEntity
   LOCAL l_itemVector, l_keysAndValues, l_itemHashMapVector, l_size, l_i, jvforN76013, l_itemHashMap, l_category
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( ( e"Getting Items For: " + l_storeFrontInterface:getName_0() ), Self, e"getItems" )
        ENDIF
        l_itemVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_itemHashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_size := l_itemHashMapVector:size_0()
        l_i := 0
        jvforN76013 := .T.
        DO WHILE IIF( jvforN76013, ( jvforN76013 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_itemHashMap := l_itemHashMapVector:get_1( l_i )
            IF ( l_itemHashMap != NIL )
                l_category := l_itemHashMap:get_1( ::f_basicItemData:f_CATEGORY )
                IF ( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_category ) ) .AND. l_category:startsWith_1( l_storeFrontInterface:getCategoryPath_0() ) )
                    l_itemVector:add_1( BasicItem():jinit_BasicItem_1( l_itemHashMap ) )
                ENDIF
            ENDIF
        ENDDO
        RETURN l_itemVector

    
METHOD getItem_1(l_id) CLASS InventoryEntity
   LOCAL l_keysAndValues, l_itemHashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( ::f_basicItemData:f_ID, l_id )
        l_itemHashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        IF ( l_itemHashMap != NIL )
            RETURN BasicItem():jinit_BasicItem_1( l_itemHashMap )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD getWeight_1(l_id) CLASS InventoryEntity
        RETURN ::AbSqlBean:getField_3( ::f_basicItemData:f_ID, l_id, ::f_basicItemData:f_WEIGHT )

    
METHOD createTableStatement_0() CLASS InventoryEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( ::f_basicItemData:f_ID )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_NUMBER )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_INBASKETS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_WEIGHT )
        l_stringBuffer:append_1( e" VARCHAR(20) NOT NULL," )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_ENABLE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_NEWORUSED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_SUMMARY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_DISTRIBUTOR )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_IDUSEDBYDISTRIBUTOR )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PRODUCEDBY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PRODUCTIONDATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_STARTPRODUCTIONDATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_DESCRIPTION )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_KEYWORDS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_CATEGORY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_TYPE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_SMALLIMAGE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_MEDIUMIMAGE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_LARGEIMAGE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PRICE )
        l_stringBuffer:append_1( e" VARCHAR(20) NOT NULL," )
        l_stringBuffer:append_1( ::f_basicItemData:f_COMMENT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_CUSTOMS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_DOWNLOADS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_GROUPS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_OPTIONS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PERMISSIONS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_SPECIALS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( ::f_basicItemData:f_ID )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS InventoryEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS InventoryEntity
        ::AbSqlBean:updateWhere_3( ::f_basicItemData:f_ID, l_updatedValues:get_1( ::f_basicItemData:f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS InventoryEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD deleteWhere_2(l_key, l_value) CLASS InventoryEntity
        ::AbSqlBean:deleteWhere_2( l_key, l_value )
    RETURN NIL



