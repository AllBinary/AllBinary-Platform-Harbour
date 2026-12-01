// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement
#include "hbclass.ch"

CREATE CLASS AdvertisementsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   VAR f__INDEX
   METHOD initFields_AdvertisementsEntity()
   METHOD jifaces()
   METHOD jinit_AdvertisementsEntity_0()
   METHOD delete_1(l_value)
   METHOD get_1(l_storeName)
   METHOD get_2(l_storeName, l_advertismentName)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS AdvertisementsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementsEntity_jstatics
   RETURN Self

METHOD initFields_AdvertisementsEntity() CLASS AdvertisementsEntity
   AdvertisementsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"advertisements"
    ::f__INDEX := e"_index"
   RETURN Self

METHOD jifaces() CLASS AdvertisementsEntity
   RETURN " AdvertisementsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_AdvertisementsEntity_0() CLASS AdvertisementsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_AdvertisementsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD delete_1(l_value) CLASS AdvertisementsEntity
   LOCAL jvcN73470, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( EntryData_jcls():getInstance_0():f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN73470
            IF ValType( jvcN73470 ) != "C"
                jvcN73470 := JR_Caught( jvcN73470 )
                IF JR_InstanceOf( jvcN73470, "Exception" )
                l_e := jvcN73470
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN73470 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_1(l_storeName) CLASS AdvertisementsEntity
   LOCAL l_keysAndValues, l_hashMapVector, l_vector, l_size, l_index, jvforN74118, l_hashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_hashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_hashMapVector:size_0()
        l_index := 0
        jvforN74118 := .T.
        DO WHILE IIF( jvforN74118, ( jvforN74118 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashMap := l_hashMapVector:get_1( l_index )
        ENDDO
        RETURN l_vector

    
METHOD get_2(l_storeName, l_advertismentName) CLASS AdvertisementsEntity
   LOCAL l_keysAndValues, l_hashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_keysAndValues:put_2( AdvertisementData_jcls():getInstance_0():f_NAME, l_advertismentName )
        l_hashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        RETURN NIL

    
METHOD createTableStatement_0() CLASS AdvertisementsEntity
   LOCAL l_advertisementData, l_stringBuffer
        l_advertisementData := AdvertisementData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( ::getTableName_0() ):append_1( Self:f_sqlStrings:f_START ):append_1( l_advertisementData:f_NAME ):append_1( ::f__INDEX ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( l_advertisementData:f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_advertisementData:f_DESCRIPTION ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( DynamicObjectData_jcls():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( l_advertisementData:f_NAME ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS AdvertisementsEntity
   LOCAL l_returnStr
        l_returnStr := ::AbSqlBean:createTable_1( ::createTableStatement_0() )
        RETURN l_returnStr

    
METHOD update_1(l_updatedValues) CLASS AdvertisementsEntity
        ::AbSqlBean:updateWhere_3( EntryData_jcls():getInstance_0():f_ID, l_updatedValues:get_1( EntryData_jcls():getInstance_0():f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS AdvertisementsEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1(l_values) CLASS AdvertisementsEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL



