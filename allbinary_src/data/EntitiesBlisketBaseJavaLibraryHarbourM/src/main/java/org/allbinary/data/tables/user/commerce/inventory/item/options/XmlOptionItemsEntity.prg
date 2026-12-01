// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_XmlOptionItemsEntity()
   METHOD jifaces()
   METHOD jinit_XmlOptionItemsEntity_0()
   METHOD insert_1(l_values)
   METHOD delete_1(l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS XmlOptionItemsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsEntity_jstatics
   RETURN Self

METHOD initFields_XmlOptionItemsEntity() CLASS XmlOptionItemsEntity
   XmlOptionItemsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"xmloptionitems"
   RETURN Self

METHOD jifaces() CLASS XmlOptionItemsEntity
   RETURN " XmlOptionItemsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_XmlOptionItemsEntity_0() CLASS XmlOptionItemsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_XmlOptionItemsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS XmlOptionItemsEntity
   LOCAL jvcN72145, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN72145
            IF ValType( jvcN72145 ) != "C"
                jvcN72145 := JR_Caught( jvcN72145 )
                IF JR_InstanceOf( jvcN72145, "Exception" )
                l_e := jvcN72145
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN72145 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS XmlOptionItemsEntity
   LOCAL jvcN72503, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( ::f_basicItemData:f_ID, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN72503
            IF ValType( jvcN72503 ) != "C"
                jvcN72503 := JR_Caught( jvcN72503 )
                IF JR_InstanceOf( jvcN72503, "Exception" )
                l_e := jvcN72503
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN72503 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS XmlOptionItemsEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( XmlOptionItemData_jcls():f_XML_FILE_STATUS ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( XmlOptionItemData_jcls():f_OPTION_XML_FILE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( ::f_basicItemData:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS XmlOptionItemsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS XmlOptionItemsEntity
        ::AbSqlBean:updateWhere_3( ::f_basicItemData:f_ID, l_updatedValues:get_1( ::f_basicItemData:f_ID ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS XmlOptionItemsEntity
        RETURN ::AbSqlBean:dropTable_0()



