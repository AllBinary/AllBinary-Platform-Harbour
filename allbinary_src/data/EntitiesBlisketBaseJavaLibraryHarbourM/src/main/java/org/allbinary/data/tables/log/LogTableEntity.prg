// Generated Code Do Not Modify
// package org.allbinary.data.tables.log
#include "hbclass.ch"

CREATE CLASS LogTableEntity INHERIT AbSqlBean
   VAR f_tableName
   METHOD initFields_LogTableEntity()
   METHOD jifaces()
   METHOD jinit_LogTableEntity_0()
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD deleteWhere_2(l_key, l_value)
   METHOD insert_1(l_values)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS LogTableEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogTableEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogTableEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogTableEntity_jstatics
   RETURN Self

METHOD initFields_LogTableEntity() CLASS LogTableEntity
   LogTableEntity_jcls()
    ::f_tableName := e"log"
   RETURN Self

METHOD jifaces() CLASS LogTableEntity
   RETURN " LogTableEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_LogTableEntity_0() CLASS LogTableEntity
        ::AbSqlBean:jinit_AbSqlBean_1( LogDbInitInfo():jinit_LogDbInitInfo_0() )
        ::initFields_LogTableEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD createTableStatement_0() CLASS LogTableEntity
   LOCAL l_abeHttpRequestInfoData, l_stringBuffer
        l_abeHttpRequestInfoData := AbeHttpRequestInfoData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( Self:f_sqlStrings:f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_abeHttpRequestInfoData:f_HTTP_USER_AGENT ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_abeHttpRequestInfoData:f_REMOTE_HOST ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( l_abeHttpRequestInfoData:f_REMOTE_ADDRESS ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_abeHttpRequestInfoData:f_REQUEST_FILE_PATH ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_abeHttpRequestInfoData:f_REMOTE_PORT ):append_1( Self:f_sqlTypeStrings:f_MAX_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( Self:f_sqlStrings:f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS LogTableEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD deleteWhere_2(l_key, l_value) CLASS LogTableEntity
        ::AbSqlBean:deleteWhere_2( l_key, l_value )
    RETURN NIL

    
METHOD insert_1(l_values) CLASS LogTableEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL

    
METHOD dropTable_0() CLASS LogTableEntity
        RETURN ::AbSqlBean:dropTable_0()



