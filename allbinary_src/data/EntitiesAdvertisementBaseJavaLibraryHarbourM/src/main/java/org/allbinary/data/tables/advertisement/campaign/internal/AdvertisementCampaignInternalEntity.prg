// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.campaign.internal
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaignInternalEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   MESSAGE initFields_AdvertisementCampaign_4305eb3044 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AdvertisementCampaignInternalEntity_0 METHOD jm2()
   METHOD delete_1(l_value)
   METHOD getCampaignsInStore_1(l_storeName)
   METHOD get_2(l_storeName, l_name)
   METHOD update_1(l_updatedValues)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS AdvertisementCampaignInternalEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCampaignInternalEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaignInternalEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaignInternalEntity_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementCampaignInternalEntity
   AdvertisementCampaignInternalEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"adCampaignInternal"
   RETURN Self

METHOD jifaces() CLASS AdvertisementCampaignInternalEntity
   RETURN " AdvertisementCampaignInternalEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jm2() CLASS AdvertisementCampaignInternalEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_AdvertisementCampaign_4305eb3044()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD delete_1(l_value) CLASS AdvertisementCampaignInternalEntity
   LOCAL jvcN73637, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN73637
            IF ValType( jvcN73637 ) != "C"
                jvcN73637 := JR_Caught( jvcN73637 )
                IF JR_InstanceOf( jvcN73637, "Exception" )
                l_e := jvcN73637
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN73637 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getCampaignsInStore_1(l_storeName) CLASS AdvertisementCampaignInternalEntity
   LOCAL l_keysAndValues, l_hashMapVector, l_vector, l_size, l_index, jvforN74285, l_hashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_hashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_hashMapVector:size_0()
        l_index := 0
        jvforN74285 := .T.
        DO WHILE IIF( jvforN74285, ( jvforN74285 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashMap := l_hashMapVector:get_1( l_index )
            IF ( l_hashMap != NIL )
                l_vector:add_1( AdvertisementCampaign():jinit_AdvertisementCampaign_1( l_hashMap ) )
            ENDIF
        ENDDO
        RETURN AdvertisementCampaigns():jinit_AdvertisementCampaigns_1( l_vector )

    
METHOD get_2(l_storeName, l_name) CLASS AdvertisementCampaignInternalEntity
   LOCAL l_keysAndValues, l_hashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_keysAndValues:put_2( AdvertisementCampaignData_jcls():getInstance_0():f_NAME, l_name )
        l_hashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        IF ( l_hashMap != NIL )
            RETURN AdvertisementCampaign():jinit_AdvertisementCampaign_1( l_hashMap )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS AdvertisementCampaignInternalEntity
        ::AbSqlBean:updateWhere_3( EntryData_jcls():getInstance_0():getInstance_0():f_ID, l_updatedValues:get_1( EntryData_jcls():getInstance_0():getInstance_0():f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD createTableStatement_0() CLASS AdvertisementCampaignInternalEntity
   LOCAL l_entryData, l_advertisementCampaignData, l_stringBuffer
        l_entryData := EntryData_jcls():getInstance_0():getInstance_0()
        l_advertisementCampaignData := AdvertisementCampaignData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( ::getTableName_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( l_entryData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_advertisementCampaignData:f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_advertisementCampaignData:f_DESCRIPTION ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_advertisementCampaignData:f_CONFIG ):append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL ):append_1( TimeData_jcls():getInstance_0():f_START ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( TimeData_jcls():getInstance_0():f_END ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( l_entryData:f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( l_entryData:f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( l_entryData:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS AdvertisementCampaignInternalEntity
   LOCAL l_returnStr
        l_returnStr := ::AbSqlBean:createTable_1( ::createTableStatement_0() )
        RETURN l_returnStr

    
METHOD dropTable_0() CLASS AdvertisementCampaignInternalEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1(l_values) CLASS AdvertisementCampaignInternalEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL



