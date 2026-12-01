// Generated Code Do Not Modify
// package org.allbinary.data.tables.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   VAR f_abeClientInformation
   VAR f_transformInfoFactoryInterface
   VAR f_transformInfoObjectConfigAndMa_4dba65ef43
   VAR f_transformInfoObjectConfigGener_d391d109a5
   METHOD initFields_TransformInfoEntity()
   METHOD jifaces()
   METHOD jinit_TransformInfoEntity_3(l_transformInfoObjectConfigGener_98a4e4a7df, l_transformInfoObjectConfigAndMa_369bde2549, l_transformInfoFactoryInterface)
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD get_3(l_name, l_propertiesHashMap, l_pageContext)
   METHOD getObjectConfigs_1(l_storeName)
   METHOD getNames_1(l_storeName)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS TransformInfoEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoEntity_jstatics
   RETURN Self

METHOD initFields_TransformInfoEntity() CLASS TransformInfoEntity
   TransformInfoEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"transforminfo"
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoEntity
   RETURN " TransformInfoEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_TransformInfoEntity_3(l_transformInfoObjectConfigGener_98a4e4a7df, l_transformInfoObjectConfigAndMa_369bde2549, l_transformInfoFactoryInterface) CLASS TransformInfoEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_TransformInfoEntity()
        ::setTableName_1( Self:f_tableName )
        Self:f_transformInfoObjectConfigGener_d391d109a5 := l_transformInfoObjectConfigGener_98a4e4a7df
        Self:f_transformInfoObjectConfigAndMa_4dba65ef43 := l_transformInfoObjectConfigAndMa_369bde2549
        Self:f_transformInfoFactoryInterface := l_transformInfoFactoryInterface
   RETURN Self

    
METHOD insert_1(l_values) CLASS TransformInfoEntity
   LOCAL jvcN75020, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN75020
            IF ValType( jvcN75020 ) != "C"
                jvcN75020 := JR_Caught( jvcN75020 )
                IF JR_InstanceOf( jvcN75020, "Exception" )
                l_e := jvcN75020
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN75020 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS TransformInfoEntity
   LOCAL jvcN75378, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( TransformInfoData_jcls():getInstance_0():f_NAME, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN75378
            IF ValType( jvcN75378 ) != "C"
                jvcN75378 := JR_Caught( jvcN75378 )
                IF JR_InstanceOf( jvcN75378, "Exception" )
                l_e := jvcN75378
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN75378 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_3(l_name, l_propertiesHashMap, l_pageContext) CLASS TransformInfoEntity
   LOCAL l_transformInfoData, l_keysAndValues, l_hashMap, l_anyType, l_string, l_objectData
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( l_transformInfoData:f_NAME, l_name )
        l_hashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        IF ( l_hashMap != NIL )
            l_anyType := l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIG )
            IF ( l_anyType != NIL )
                l_string := l_anyType
                l_hashMap:put_2( l_transformInfoData:f_OBJECTCONFIG, String_jcls():newString_1( Encoder_jcls():decode_1( l_string ) ) )
            ENDIF
            l_objectData := l_hashMap:get_1( l_transformInfoData:f_DATA )
            IF ( l_objectData != NIL )
                l_string := l_objectData
                l_hashMap:put_2( l_transformInfoData:f_DATA, String_jcls():newString_1( Encoder_jcls():decode_1( l_string ) ) )
            ENDIF
            RETURN Self:f_transformInfoFactoryInterface:getInstance_3( l_hashMap, l_propertiesHashMap, l_pageContext )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD getObjectConfigs_1(l_storeName) CLASS TransformInfoEntity
   LOCAL l_objectConfigVector, l_objectConfigColumnVector, l_size, l_i, jvforN76776, l_objectConfigString
        l_objectConfigVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_objectConfigColumnVector := ::getColumnWhere_3( TransformInfoData_jcls():getInstance_0():f_OBJECTCONFIG, StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_size := l_objectConfigColumnVector:size_0()
        l_i := 0
        jvforN76776 := .T.
        DO WHILE IIF( jvforN76776, ( jvforN76776 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_objectConfigString := l_objectConfigColumnVector:get_1( l_i )
            l_objectConfigString := String_jcls():newString_1( Encoder_jcls():decode_1( l_objectConfigString ) )
            l_objectConfigVector:add_1( Self:f_transformInfoObjectConfigAndMa_4dba65ef43:getInstance_3( Self:f_abeClientInformation, Self, DomDocumentHelper_jcls():create_1( l_objectConfigString ) ) )
        ENDDO
        RETURN l_objectConfigVector

    
METHOD getNames_1(l_storeName) CLASS TransformInfoEntity
   LOCAL l_viewNameVector, l_columnVector, l_size, l_i, jvforN77326, l_viewNameString
        l_viewNameVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_columnVector := ::getColumnWhere_3( TransformInfoData_jcls():getInstance_0():f_NAME, StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
        l_size := l_columnVector:size_0()
        l_i := 0
        jvforN77326 := .T.
        DO WHILE IIF( jvforN77326, ( jvforN77326 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_viewNameString := l_columnVector:get_1( l_i )
            l_viewNameVector:add_1( l_viewNameString )
        ENDDO
        RETURN l_viewNameVector

    
METHOD createTableStatement_0() CLASS TransformInfoEntity
   LOCAL l_transformInfoData, l_stringBuffer
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( l_transformInfoData:f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_OBJECTFILENAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_OBJECT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_OBJECTCONFIGFILENAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_OBJECTCONFIG )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_TEMPLATEFILENAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_TEMPLATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_DATAFILENAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_transformInfoData:f_DATA )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( l_transformInfoData:f_NAME )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS TransformInfoEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS TransformInfoEntity
        ::AbSqlBean:updateWhere_3( TransformInfoData_jcls():getInstance_0():f_NAME, l_updatedValues:get_1( TransformInfoData_jcls():getInstance_0():f_NAME ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS TransformInfoEntity
        RETURN ::AbSqlBean:dropTable_0()



