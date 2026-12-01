// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads
#include "hbclass.ch"

CREATE CLASS DownloadItemsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_DownloadItemsEntity()
   METHOD jifaces()
   METHOD jinit_DownloadItemsEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD update_1(l_updatedValues)
   METHOD getForItem_1(l_id)
   METHOD getForItem_2(l_id, l_downloadItemId)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS DownloadItemsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsEntity_jstatics
   RETURN Self

METHOD initFields_DownloadItemsEntity() CLASS DownloadItemsEntity
   DownloadItemsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"downloaditems"
   RETURN Self

METHOD jifaces() CLASS DownloadItemsEntity
   RETURN " DownloadItemsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_DownloadItemsEntity_0() CLASS DownloadItemsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_DownloadItemsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS DownloadItemsEntity
   LOCAL jvcN73492, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN73492
            IF ValType( jvcN73492 ) != "C"
                jvcN73492 := JR_Caught( jvcN73492 )
                IF JR_InstanceOf( jvcN73492, "Exception" )
                l_e := jvcN73492
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN73492 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS DownloadItemsEntity
   LOCAL jvcN73850, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( DownloadItemData_jcls():f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN73850
            IF ValType( jvcN73850 ) != "C"
                jvcN73850 := JR_Caught( jvcN73850 )
                IF JR_InstanceOf( jvcN73850, "Exception" )
                l_e := jvcN73850
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN73850 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS DownloadItemsEntity
        ::AbSqlBean:updateWhere_3( DownloadItemData_jcls():f_ID, l_updatedValues:get_1( DownloadItemData_jcls():f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD getForItem_1(l_id) CLASS DownloadItemsEntity
   LOCAL l_returnVector, l_keysAndValues, l_vector, l_size, l_index, jvforN74613, l_hashMap
        l_returnVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( ::f_basicItemData:f_ID, l_id )
        l_vector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_size := l_vector:size_0()
        l_index := 0
        jvforN74613 := .T.
        DO WHILE IIF( jvforN74613, ( jvforN74613 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashMap := l_vector:get_1( l_index )
            l_returnVector:add_1( DownloadableItem():jinit_DownloadableItem_1( l_hashMap ) )
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( ( e"Found: " + JR_Str( l_size ) ), Self, e"getForItem" )
        ENDIF
        RETURN l_returnVector

    
METHOD getForItem_2(l_id, l_downloadItemId) CLASS DownloadItemsEntity
   LOCAL l_returnVector, l_keysAndValues, l_vector, l_size, l_index, jvforN75253, l_hashMap
        l_returnVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( ::f_basicItemData:f_ID, l_id )
        l_keysAndValues:put_2( DownloadItemData_jcls():f_ID, l_downloadItemId )
        l_vector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_size := l_vector:size_0()
        l_index := 0
        jvforN75253 := .T.
        DO WHILE IIF( jvforN75253, ( jvforN75253 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashMap := l_vector:get_1( l_index )
            l_returnVector:add_1( DownloadableItem():jinit_DownloadableItem_1( l_hashMap ) )
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( ( e"Found: " + JR_Str( l_size ) ), Self, e"getForItem" )
        ENDIF
        RETURN l_returnVector

    
METHOD createTableStatement_0() CLASS DownloadItemsEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( DownloadItemData_jcls():f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_ENABLE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DownloadItemData_jcls():f_SPECIAL_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DownloadItemData_jcls():f_VERSION ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DownloadItemData_jcls():f_CHANGES ):append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL ):append_1( DownloadItemData_jcls():f_SYSTEM ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DownloadItemData_jcls():f_PLATFORM ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DownloadItemData_jcls():f_LICENSE_FILE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( DownloadItemData_jcls():f_FILE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DownloadItemData_jcls():f_SIZE ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( DownloadItemData_jcls():f_VALID_TIME ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( DownloadItemData_jcls():f_RETRIES ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( DownloadItemData_jcls():f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS DownloadItemsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS DownloadItemsEntity
        RETURN ::AbSqlBean:dropTable_0()



