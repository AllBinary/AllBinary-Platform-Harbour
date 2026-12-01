// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlTableUtil INHERIT JObject
   VAR f_logUtil
   VAR f_EXTENSION
   VAR f_END
   VAR f_SAVING_BACKUP_PATH
   VAR f_FILE_LABEL
   VAR f_METHOD_RESTORE_TABLE
   VAR f_METHOD_BACKUP_TABLE
   VAR f_METHOD_BACKUP_FILE
   VAR f_METHOD_GET_OUTPUT_STREAM
   VAR f_TABLE_CREATION_SUCCESS
   VAR f_DROPPED_SUCCESS
   VAR f_SAVING
   VAR f_APPENDING
   VAR f_TABLE_LABEL
   VAR f_BACKUP_SUCCESS
   VAR f_ERROR_CREATING
   VAR f_TOTAL_LABEL
   VAR f_SECTION_LABEL
   VAR f_DASH
   VAR f_PORTION_RESTORED
   VAR f_specialCharArray
   VAR f_NEW_LINE
   VAR f_stringUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_sqlStrings
   METHOD initFields_AbSqlTableUtil()
   METHOD jinit_AbSqlTableUtil_0()
   METHOD getOutputStream_2(l_backupPath, l_tableName)
   METHOD backupFile_3(l_path, l_backupPath, l_tableName)
   METHOD convertNewLines_1(l_value)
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_EXTENSION := e".adb"
    ::f_END := e"')\n"
    ::f_SAVING_BACKUP_PATH := e"Saving Backup: Path: "
    ::f_FILE_LABEL := e" File: "
    ::f_METHOD_RESTORE_TABLE := e"restoreTable()"
    ::f_METHOD_BACKUP_TABLE := e"backupTable()"
    ::f_METHOD_BACKUP_FILE := e"backupFile()"
    ::f_METHOD_GET_OUTPUT_STREAM := e"getOutputStream()"
    ::f_TABLE_CREATION_SUCCESS := e"Table Creation Successful: "
    ::f_DROPPED_SUCCESS := e" Dropped Successfully"
    ::f_SAVING := e"Saving: "
    ::f_APPENDING := e"Appending: "
    ::f_TABLE_LABEL := e"Table: "
    ::f_BACKUP_SUCCESS := e" Backup Success"
    ::f_ERROR_CREATING := e"Error Creating: "
    ::f_TOTAL_LABEL := e" Total: "
    ::f_SECTION_LABEL := e" Section: "
    ::f_DASH := e" - "
    ::f_PORTION_RESTORED := e" Portion Restored"
    ::f_specialCharArray := { 10, 12, 13 }
    ::f_NEW_LINE := e"\\n"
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

    
METHOD getOutputStream_2(l_backupPath, l_tableName) CLASS AbSqlTableUtil
   LOCAL l_fileName, l_backupFilePath, l_backupFile, l_outputStream, jvrv, jvx := "", jvcN75111, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileName := ( l_tableName + Self:f_EXTENSION )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( Self:f_SAVING + l_tableName ), Self, Self:f_METHOD_GET_OUTPUT_STREAM )
            ENDIF
            l_backupFilePath := AbPath():jinit_AbPath_2( l_backupPath, l_fileName )
            l_backupFile := AbFile_jcls():createAbFile_1( l_backupFilePath )
            IF l_backupFile:exists_0()
                ::backupFile_3( l_backupFilePath, l_backupPath, l_tableName )
                l_backupFile:delete_0()
            ENDIF
            l_backupFile:createNewFile_0()
            l_outputStream := AbFileOutputStream():jinit_AbFileOutputStream_1( l_backupFile )
            jvrv := l_outputStream
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75111
            IF ValType( jvcN75111 ) != "C"
                jvcN75111 := JR_Caught( jvcN75111 )
                IF JR_InstanceOf( jvcN75111, "Exception" )
                l_e := jvcN75111
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( e"Create File", Self, Self:f_METHOD_GET_OUTPUT_STREAM, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN75111 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backupFile_3(l_path, l_backupPath, l_tableName) CLASS AbSqlTableUtil
   LOCAL l_calendar, l_timeLong, l_time, l_stringBuffer, l_fileName, l_backupAbPath, l_backupFileBak, jvrv, jvx := "", jvcN75806, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_timeLong := l_calendar:getTimeInMillis_0()
            l_time := l_timeLong:toString_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_fileName := ( l_tableName + Self:f_EXTENSION )
            l_stringBuffer:append_1( l_backupPath )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
            l_stringBuffer:append_1( l_time )
            l_backupAbPath := AbPath():jinit_AbPath_1( l_stringBuffer:toString_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_SAVING_BACKUP_PATH )
                l_stringBuffer:append_1( l_backupAbPath:toFileSystemString_0() )
                l_stringBuffer:append_1( Self:f_FILE_LABEL )
                l_stringBuffer:append_1( l_fileName )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_BACKUP_FILE )
            ENDIF
            JDirectory_jcls():create_1( l_backupAbPath )
            l_backupFileBak := AbFile_jcls():createAbFile_1( l_backupAbPath:toFileSystemString_0() )
            l_backupFileBak:createNewFile_0()
            FileUtil_jcls():getInstance_0():copy_2( l_path, l_backupAbPath )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75806
            IF ValType( jvcN75806 ) != "C"
                jvcN75806 := JR_Caught( jvcN75806 )
                IF JR_InstanceOf( jvcN75806, "Exception" )
                l_e := jvcN75806
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_METHOD_BACKUP_FILE, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75806 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD convertNewLines_1(l_value) CLASS AbSqlTableUtil
   LOCAL l_stringBuffer, l_index, l_lastIndex, l_nextLine
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := 0
        l_lastIndex := 0
        DO WHILE ( l_index < l_value:length_0() )
            l_index := l_value:indexOf_2( ::f_specialCharArray[ 1 ], l_lastIndex )
            IF ( l_index != JR_I32( - ( 1 ) ) )
                l_nextLine := l_value:substring_2( l_lastIndex, JR_I32( l_index - 1 ) )
                l_stringBuffer:append_1( l_nextLine )
                l_stringBuffer:append_1( Self:f_NEW_LINE )
                l_lastIndex := JR_I32( l_index + 1 )
            ELSE
                EXIT
            ENDIF
        ENDDO
        IF ( l_lastIndex < l_value:length_0() )
            l_stringBuffer:append_1( l_value:substring_2( l_lastIndex, l_value:length_0() ) )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD backupTable_1(l_abSqlTable) CLASS AbSqlTableUtil
   LOCAL l_tableName, l_count, l_sqlStatement, l_path, l_rset, l_rsmd, l_colNum, l_QUERY_START, l_stringBuffer, l_outputStream, l_i, jvforN78384, l_value, l_sqlStatementLine, jvrv, jvx := "", jvcN77586, l_e
        l_tableName := l_abSqlTable:getTableName_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_count := 0
            l_sqlStatement := ( Self:f_sqlStrings:f_SELECT_ALL_FROM + l_tableName )
            l_path := ( URLGLOBALS_jcls():getMainPath_0() + PATH_GLOBALS_jcls():getInstance_0():f_BACKUP_PATH )
            IF ( ! JDirectory_jcls():create_1( AbPath():jinit_AbPath_1( l_path ) ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( ::f_ERROR_CREATING + l_path ), Self, Self:f_METHOD_BACKUP_TABLE )
                ENDIF
            ENDIF
            l_rset := l_abSqlTable:executeSQLStatement_1( l_sqlStatement )
            l_rsmd := l_rset:getMetaData_0()
            l_colNum := l_rsmd:getColumnCount_0()
            l_QUERY_START := StringBuilder():jinit_StringBuilder_0():append_1( Self:f_sqlStrings:f_INSERT_INTO ):append_1( l_tableName ):append_1( Self:f_sqlStrings:f_VALUES ):toString_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_outputStream := ::getOutputStream_2( l_path, l_tableName )
            DO WHILE l_rset:next_0()
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( l_QUERY_START )
                l_i := 1
                jvforN78384 := .T.
                DO WHILE IIF( jvforN78384, ( jvforN78384 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_colNum ) )
                    l_value := l_rset:getString_1( l_i )
                    l_stringBuffer:append_1( ::convertNewLines_1( l_value ) )
                    l_stringBuffer:append_1( Self:f_sqlStrings:f_SINGLE_QUOTE_COMMA_SEP )
                ENDDO
                l_stringBuffer:append_1( l_rset:getString_1( l_colNum ) )
                l_stringBuffer:append_1( Self:f_END )
                l_sqlStatementLine := l_stringBuffer:toString_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( Self:f_APPENDING + l_sqlStatementLine ), Self, Self:f_METHOD_BACKUP_TABLE )
                ENDIF
                l_outputStream:write_1( l_sqlStatementLine:getBytes_0() )
            ENDDO
            StreamUtil_jcls():getInstance_0():close_1( l_outputStream )
            jvrv := ( ( Self:f_TABLE_LABEL + l_tableName ) + Self:f_BACKUP_SUCCESS )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77586
            IF ValType( jvcN77586 ) != "C"
                jvcN77586 := JR_Caught( jvcN77586 )
                IF JR_InstanceOf( jvcN77586, "Exception" )
                l_e := jvcN77586
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( e"Backup Table Failed\nSQL Statement", Self, Self:f_METHOD_BACKUP_TABLE, l_e )
            ENDIF
            RETURN ( ( Self:f_TABLE_LABEL + l_tableName ) + e" Backup Failed" )
                ELSE
                    Break( jvcN77586 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restoreTable_2(l_abSqlTable, l_portion) CLASS AbSqlTableUtil
   LOCAL l_tableName, l_path, l_current, l_backupFile, l_bufferedLineReader, l_size, l_section, l_start, l_end, l_stringBuffer, l_line, jvrv, jvx := "", jvcN79291, l_e
        l_tableName := l_abSqlTable:getTableName_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_path := ( URLGLOBALS_jcls():getMainPath_0() + PATH_GLOBALS_jcls():getInstance_0():f_BACKUP_PATH )
            l_current := l_portion:getCurrent_0():intValue_0()
            IF ( l_current == 0 )
                IF JDirectory_jcls():create_1( AbPath():jinit_AbPath_1( l_path ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                        Self:f_logUtil:putF_3( ( Self:f_ERROR_CREATING + l_path ), Self, Self:f_METHOD_RESTORE_TABLE )
                    ENDIF
                ENDIF
            ENDIF
            l_backupFile := AbFile_jcls():createAbFile_2( l_path, ( l_tableName + Self:f_EXTENSION ) )
            l_bufferedLineReader := BufferedLineReader():jinit_BufferedLineReader_1( l_backupFile )
            l_size := l_bufferedLineReader:getSize_0()
            l_section := JR_I64( JR_LDiv( l_size, l_portion:getTotal_0():intValue_0() ) + 1 )
            l_start := JR_I64( l_section * l_current )
            l_end := JR_I64( l_start + l_section )
            IF ( l_end > l_size )
                l_end := l_size
            ENDIF
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_TOTAL_LABEL )
            l_stringBuffer:append_1( l_size )
            l_stringBuffer:append_1( Self:f_SECTION_LABEL )
            l_stringBuffer:append_1( l_start )
            l_stringBuffer:append_1( Self:f_DASH )
            l_stringBuffer:append_1( l_end )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_RESTORE_TABLE )
            ENDIF
            l_bufferedLineReader:readUpToLines_1( l_start )
            l_line := Self:f_stringUtil:f_EMPTY_STRING
            DO WHILE ( ( l_bufferedLineReader:getCurrent_0() < l_end ) .AND. l_bufferedLineReader:ready_0() )
                l_line := l_bufferedLineReader:readLine_0()
                IF ( l_line:length_0() > 1 )
                    l_abSqlTable:executeSQLStatement_1( l_line )
                ENDIF
            ENDDO
            l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
            l_stringBuffer:append_1( Self:f_TABLE_LABEL )
            l_stringBuffer:append_1( l_tableName )
            l_stringBuffer:append_1( Self:f_PORTION_RESTORED )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN79291
            IF ValType( jvcN79291 ) != "C"
                jvcN79291 := JR_Caught( jvcN79291 )
                IF JR_InstanceOf( jvcN79291, "Exception" )
                l_e := jvcN79291
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                Self:f_logUtil:put_4( e"Restore Table Failed\nSQL Statement", Self, Self:f_METHOD_RESTORE_TABLE, l_e )
            ENDIF
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_TABLE_LABEL )
            l_stringBuffer:append_1( l_tableName )
            l_stringBuffer:append_1( e" Restoration Failed" )
            RETURN l_stringBuffer:toString_0()
                ELSE
                    Break( jvcN79291 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



