// Generated Code Do Not Modify
// package org.allbinary.data.tables.context.module.storefronts
#include "hbclass.ch"

CREATE CLASS StoreFrontsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_StoreFrontsEntity()
   METHOD jifaces()
   METHOD jinit_StoreFrontsEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD getStoreFrontInterface_1(l_name)
   METHOD getStoreFrontNames_0()
   METHOD update_1(l_updatedValues)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS StoreFrontsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsEntity_jstatics
   RETURN Self

METHOD initFields_StoreFrontsEntity() CLASS StoreFrontsEntity
   StoreFrontsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"storefronts"
   RETURN Self

METHOD jifaces() CLASS StoreFrontsEntity
   RETURN " StoreFrontsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_StoreFrontsEntity_0() CLASS StoreFrontsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_StoreFrontsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS StoreFrontsEntity
   LOCAL jvcN74306, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN74306
            IF ValType( jvcN74306 ) != "C"
                jvcN74306 := JR_Caught( jvcN74306 )
                IF JR_InstanceOf( jvcN74306, "Exception" )
                l_e := jvcN74306
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN74306 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS StoreFrontsEntity
   LOCAL jvcN74664, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN74664
            IF ValType( jvcN74664 ) != "C"
                jvcN74664 := JR_Caught( jvcN74664 )
                IF JR_InstanceOf( jvcN74664, "Exception" )
                l_e := jvcN74664
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN74664 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getStoreFrontInterface_1(l_name) CLASS StoreFrontsEntity
   LOCAL l_keysAndValues, l_storeHashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_name )
        l_storeHashMap := ::AbSqlBean:getRow_1( l_keysAndValues )
        IF ( l_storeHashMap != NIL )
            RETURN StoreFront():jinit_StoreFront_1( l_storeHashMap )
        ELSE
            RETURN StoreFront():jinit_StoreFront_0()
        ENDIF
    RETURN NIL

    
METHOD getStoreFrontNames_0() CLASS StoreFrontsEntity
   LOCAL l_storeFrontNames
        l_storeFrontNames := ::AbSqlBean:getColumn_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        RETURN l_storeFrontNames

    
METHOD update_1(l_updatedValues) CLASS StoreFrontsEntity
        ::AbSqlBean:updateWhere_3( StoreFrontData_jcls():getInstance_0():f_NAME, l_updatedValues:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ), l_updatedValues )
    RETURN NIL

    
METHOD createTableStatement_0() CLASS StoreFrontsEntity
   LOCAL l_storeFrontData, l_stringBuffer
        l_storeFrontData := StoreFrontData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( l_storeFrontData:f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_SIXTY_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_HOMEHOSTNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_HOMEHOSTNAMEPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_HOSTNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_HOSTNAMEPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTHOMEHOSTNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTHOMEHOSTNAMEPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTHOSTNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTHOSTNAMEPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_IMAGEPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_STATICPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_CATEGORYPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_INVENTORYCONTROL )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_CONFIGURATION )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_SUBSTORES )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TAGLOCATION )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_PACKAGELOCATION )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_FTP )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_FTPPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_FTPUSERNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_FTPPASSWORD )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTFTP )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTFTPPATH )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTFTPUSERNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_storeFrontData:f_TESTFTPPASSWORD )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():getInstance_0():f_LASTMODIFIED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( l_storeFrontData:f_NAME )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS StoreFrontsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS StoreFrontsEntity
        RETURN ::AbSqlBean:dropTable_0()



