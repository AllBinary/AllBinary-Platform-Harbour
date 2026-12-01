// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlTableUtil INHERIT JObject
   VAR f_TABLE_LABEL
   VAR f_stringUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_sqlStrings
   METHOD initFields_AbSqlTableUtil()
   METHOD jinit_AbSqlTableUtil_0()
   METHOD backupTable_1(l_abSqlTable)
   METHOD restoreTable_2(l_abSqlTable, l_portion)
ENDCLASS

CREATE CLASS AbSqlTableUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbSqlTableUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlTableUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlTableUtil_jstatics
    ::f_instance := AbSqlTableUtil():jinit_AbSqlTableUtil_0()
   RETURN Self

METHOD initFields_AbSqlTableUtil() CLASS AbSqlTableUtil
   AbSqlTableUtil_jcls()
    ::f_TABLE_LABEL := e"Table: "
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_sqlStrings := SqlStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_AbSqlTableUtil_0() CLASS AbSqlTableUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AbSqlTableUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AbSqlTableUtil_jstatics
        RETURN AbSqlTableUtil_jcls():f_instance

    
METHOD backupTable_1(l_abSqlTable) CLASS AbSqlTableUtil
   LOCAL l_tableName
        l_tableName := l_abSqlTable:getTableName_0()
        RETURN ( ( Self:f_TABLE_LABEL + l_tableName ) + e" Backup Failed" )

    
METHOD restoreTable_2(l_abSqlTable, l_portion) CLASS AbSqlTableUtil
   LOCAL l_tableName, l_stringBuffer
        l_tableName := l_abSqlTable:getTableName_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_TABLE_LABEL )
        l_stringBuffer:append_1( l_tableName )
        l_stringBuffer:append_1( e" Restoration Failed" )
        RETURN l_stringBuffer:toString_0()



