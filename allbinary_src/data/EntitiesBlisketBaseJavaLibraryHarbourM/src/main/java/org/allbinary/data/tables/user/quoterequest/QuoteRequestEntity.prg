// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.quoterequest
#include "hbclass.ch"

CREATE CLASS QuoteRequestEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_QuoteRequestEntity()
   METHOD jifaces()
   METHOD jinit_QuoteRequestEntity_0()
   METHOD insert_1(l_values)
   METHOD get_2(l_userName, l_id)
   METHOD getIds_1(l_userName)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
   METHOD update_2(l_userName, l_updatedValues)
ENDCLASS

CREATE CLASS QuoteRequestEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequestEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestEntity_jstatics
   RETURN Self

METHOD initFields_QuoteRequestEntity() CLASS QuoteRequestEntity
   QuoteRequestEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"quoterequest"
   RETURN Self

METHOD jifaces() CLASS QuoteRequestEntity
   RETURN " QuoteRequestEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_QuoteRequestEntity_0() CLASS QuoteRequestEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_QuoteRequestEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS QuoteRequestEntity
   LOCAL jvcN73358, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN73358
            IF ValType( jvcN73358 ) != "C"
                jvcN73358 := JR_Caught( jvcN73358 )
                IF JR_InstanceOf( jvcN73358, "Exception" )
                l_e := jvcN73358
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN73358 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_2(l_userName, l_id) CLASS QuoteRequestEntity
   LOCAL l_row, l_quoteRequestHashMap
        l_row := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_row:put_2( UserData_jcls():f_USERNAME, l_userName )
        l_row:put_2( QuoteRequestData_jcls():getInstance_0():f_ID, Integer_jcls():toString_1( l_id ) )
        l_quoteRequestHashMap := ::AbSqlBean:getRow_1( l_row )
        IF ( l_quoteRequestHashMap != NIL )
            RETURN QuoteRequest():jinit_QuoteRequest_1( l_quoteRequestHashMap )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD getIds_1(l_userName) CLASS QuoteRequestEntity
        RETURN ::AbSqlBean:getColumnWhere_3( QuoteRequestData_jcls():getInstance_0():f_ID, UserData_jcls():f_USERNAME, l_userName )

    
METHOD deleteWhere_2(l_key, l_value) CLASS QuoteRequestEntity
   LOCAL jvcN74197, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( l_key, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"deleteWhere" )
            ENDIF
        RECOVER USING jvcN74197
            IF ValType( jvcN74197 ) != "C"
                jvcN74197 := JR_Caught( jvcN74197 )
                IF JR_InstanceOf( jvcN74197, "Exception" )
                l_e := jvcN74197
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"deleteWhere", l_e )
            ENDIF
                ELSE
                    Break( jvcN74197 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS QuoteRequestEntity
   LOCAL l_quoteRequestData, l_stringBuffer
        l_quoteRequestData := QuoteRequestData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( l_quoteRequestData:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( UserData_jcls():f_USERNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_quoteRequestData:f_PROJECT_INFO )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_quoteRequestData:f_CUSTOMER_COMMENTS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_quoteRequestData:f_BUDGET )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_quoteRequestData:f_TIMEFRAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( l_quoteRequestData:f_COMMENTS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( l_quoteRequestData:f_ID )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS QuoteRequestEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS QuoteRequestEntity
   LOCAL l_result
        l_result := String_jcls():newString_1( ::AbSqlBean:dropTable_0() )
        RETURN l_result

    
METHOD update_2(l_userName, l_updatedValues) CLASS QuoteRequestEntity
        ::AbSqlBean:updateWhere_3( UserData_jcls():f_USERNAME, l_userName, l_updatedValues )
    RETURN NIL



