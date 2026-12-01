// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.areas
#include "hbclass.ch"

CREATE CLASS AdvertisementAreasEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_AdvertisementAreasEntity()
   METHOD jifaces()
   METHOD jinit_AdvertisementAreasEntity_0()
   METHOD delete_1(l_value)
   METHOD get_1(l_storeName)
   METHOD get_2(l_storeName, l_advertisementAreaName)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS AdvertisementAreasEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementAreasEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreasEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreasEntity_jstatics
   RETURN Self

METHOD initFields_AdvertisementAreasEntity() CLASS AdvertisementAreasEntity
   AdvertisementAreasEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"advertisements"
   RETURN Self

METHOD jifaces() CLASS AdvertisementAreasEntity
   RETURN " AdvertisementAreasEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_AdvertisementAreasEntity_0() CLASS AdvertisementAreasEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_AdvertisementAreasEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD delete_1(l_value) CLASS AdvertisementAreasEntity
   LOCAL jvcN73345, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( EntryData_jcls():getInstance_0():f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN73345
            IF ValType( jvcN73345 ) != "C"
                jvcN73345 := JR_Caught( jvcN73345 )
                IF JR_InstanceOf( jvcN73345, "Exception" )
                l_e := jvcN73345
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN73345 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_1(l_storeName) CLASS AdvertisementAreasEntity
   LOCAL l_keysAndValues, l_hashMapVector, l_vector, l_size, l_index, jvforN73993, l_hashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_hashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_hashMapVector:size_0()
        l_index := 0
        jvforN73993 := .T.
        DO WHILE IIF( jvforN73993, ( jvforN73993 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashMap := l_hashMapVector:get_1( l_index )
            IF ( l_hashMap != NIL )
                l_vector:add_1( AdvertisementArea():jinit_AdvertisementArea_1( l_hashMap ) )
            ENDIF
        ENDDO
        RETURN l_vector

    
METHOD get_2(l_storeName, l_advertisementAreaName) CLASS AdvertisementAreasEntity
   LOCAL l_keysAndValues, l_hashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_keysAndValues:put_2( AdvertisementAreaData_jcls():getInstance_0():f_NAME, l_advertisementAreaName )
        l_hashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        IF ( l_hashMap != NIL )
            RETURN AdvertisementArea():jinit_AdvertisementArea_1( l_hashMap )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD createTableStatement_0() CLASS AdvertisementAreasEntity
   LOCAL l_advertisementAreaData, l_stringBuffer
        l_advertisementAreaData := AdvertisementAreaData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( l_advertisementAreaData:f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_advertisementAreaData:f_DESCRIPTION ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_advertisementAreaData:f_CONSTRAINTS ):append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL ):append_1( AdvertisementCampaignData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( l_advertisementAreaData:f_NAME ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS AdvertisementAreasEntity
   LOCAL l_returnStr
        l_returnStr := ::AbSqlBean:createTable_1( ::createTableStatement_0() )
        RETURN l_returnStr

    
METHOD update_1(l_updatedValues) CLASS AdvertisementAreasEntity
        ::AbSqlBean:updateWhere_3( AdvertisementAreaData_jcls():getInstance_0():f_NAME, l_updatedValues:get_1( AdvertisementAreaData_jcls():getInstance_0():f_NAME ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS AdvertisementAreasEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1(l_values) CLASS AdvertisementAreasEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL



