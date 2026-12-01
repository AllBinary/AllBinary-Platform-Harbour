// Generated Code Do Not Modify
// package org.allbinary.data.tables.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_tableName
   VAR f_METHOD_GET
   VAR f_METHOD_UPDATE
   METHOD initFields_WorkFlowEntity()
   METHOD jifaces()
   METHOD jinit_WorkFlowEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_2(l_name, l_storeName)
   METHOD get_2(l_name, l_storeName)
   METHOD get_1(l_storeName)
   METHOD update_1(l_updatedValues)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS WorkFlowEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowEntity_jstatics
   RETURN Self

METHOD initFields_WorkFlowEntity() CLASS WorkFlowEntity
   WorkFlowEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
    ::f_tableName := e"workflows"
    ::f_METHOD_GET := e"get()"
    ::f_METHOD_UPDATE := e"update"
   RETURN Self

METHOD jifaces() CLASS WorkFlowEntity
   RETURN " WorkFlowEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_WorkFlowEntity_0() CLASS WorkFlowEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_WorkFlowEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS WorkFlowEntity
   LOCAL jvcN73972, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN73972
            IF ValType( jvcN73972 ) != "C"
                jvcN73972 := JR_Caught( jvcN73972 )
                IF JR_InstanceOf( jvcN73972, "Exception" )
                l_e := jvcN73972
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN73972 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_2(l_name, l_storeName) CLASS WorkFlowEntity
   LOCAL l_keysAndValues, jvcN74337, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keysAndValues:put_2( WorkFlowData_jcls():getInstance_0():f_NAME, l_name )
            l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
            ::AbSqlBean:deleteWhere_1( l_keysAndValues )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN74337
            IF ValType( jvcN74337 ) != "C"
                jvcN74337 := JR_Caught( jvcN74337 )
                IF JR_InstanceOf( jvcN74337, "Exception" )
                l_e := jvcN74337
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN74337 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_2(l_name, l_storeName) CLASS WorkFlowEntity
   LOCAL l_keysAndValues, l_hashMap, jvrv, jvx := "", jvcN74916, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keysAndValues:put_2( WorkFlowData_jcls():getInstance_0():f_NAME, l_name )
            l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
            l_hashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
            jvrv := DbWorkFlowFactory_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, l_hashMap )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74916
            IF ValType( jvcN74916 ) != "C"
                jvcN74916 := JR_Caught( jvcN74916 )
                IF JR_InstanceOf( jvcN74916, "LicensingException" )
                l_e := jvcN74916
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_METHOD_GET, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN74916, "Exception" )
                l_e := jvcN74916
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_METHOD_GET, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74916 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD get_1(l_storeName) CLASS WorkFlowEntity
   LOCAL l_workFlowsVector, l_keysAndValues, l_hashMapVector, l_size, l_i, jvforN75890, l_workFlowHashMap, jvrv, jvx := "", jvcN75649, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_workFlowsVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeName )
            l_hashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
            l_size := l_hashMapVector:size_0()
            l_i := 0
            jvforN75890 := .T.
            DO WHILE IIF( jvforN75890, ( jvforN75890 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_workFlowHashMap := l_hashMapVector:get_1( l_i )
                IF ( l_workFlowHashMap != NIL )
                    l_workFlowsVector:add_1( DbWorkFlowFactory_jcls():getInstance_0():getInstance_2( ::f_abeClientInformation, l_workFlowHashMap ) )
                ENDIF
            ENDDO
            jvrv := l_workFlowsVector
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75649
            IF ValType( jvcN75649 ) != "C"
                jvcN75649 := JR_Caught( jvcN75649 )
                IF JR_InstanceOf( jvcN75649, "Exception" )
                l_e := jvcN75649
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_METHOD_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN75649 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS WorkFlowEntity
   LOCAL l_wherekeysAndValues, jvcN76356, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_wherekeysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_wherekeysAndValues:put_2( WorkFlowData_jcls():getInstance_0():f_NAME, l_updatedValues:get_1( WorkFlowData_jcls():getInstance_0():f_NAME ) )
            l_wherekeysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_updatedValues:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ) )
            ::AbSqlBean:updateWhere_2( l_wherekeysAndValues, l_updatedValues )
        RECOVER USING jvcN76356
            IF ValType( jvcN76356 ) != "C"
                jvcN76356 := JR_Caught( jvcN76356 )
                IF JR_InstanceOf( jvcN76356, "Exception" )
                l_e := jvcN76356
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_METHOD_UPDATE, l_e )
            ENDIF
                ELSE
                    Break( jvcN76356 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS WorkFlowEntity
   LOCAL l_workFlowData, l_stringBuffer
        l_workFlowData := WorkFlowData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( l_workFlowData:f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( DynamicObjectData_jcls():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_workFlowData:f_DATA ):append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( l_workFlowData:f_NAME ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS WorkFlowEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS WorkFlowEntity
        RETURN ::AbSqlBean:dropTable_0()



