// Generated Code Do Not Modify
// package org.allbinary.log
#include "hbclass.ch"

CREATE CLASS FileLog INHERIT JObject
   METHOD initFields_FileLog()
   METHOD jinit_FileLog_0()
ENDCLASS

CREATE CLASS FileLog_jstatics
   VAR f_stringUtil
   VAR f_logLength INIT 33000000
   VAR f_logPath INIT e"g:\\log\\"
   VAR f_extension
   VAR f_fileName
   VAR f_backupFileName
   VAR f_ORG_ALLBINARY INIT e"org.allbinary: "
   VAR f_firstTime INIT .T.
   VAR f_logFile
   VAR f_logFileBak
   VAR f_fileOut
   VAR f_backupIndex INIT 0
   METHOD jclinit()
   METHOD createLogFile_0()
   METHOD createLogFileBackup_0()
   METHOD put_3_String_Any_String(l_specialMessage, l_anyType, l_functionName)
   METHOD put_4_String_Any_String_Throwable(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD put_3_String_String_String(l_specialMessage, l_className, l_functionName)
   METHOD put_4_String_String_String_Exception(l_specialMessage, l_className, l_functionName, l_exception)
   METHOD getFilePath_0()
   METHOD put_3(a1, a2, a3)
   METHOD put_4(a1, a2, a3, a4)
ENDCLASS

FUNCTION FileLog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileLog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileLog_jstatics
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_extension := String_jcls():newString_1( e"dat" )
    ::f_fileName := String_jcls():newString_1( ( e"log." + FileLog_jcls():f_extension ) )
    ::f_backupFileName := FileLog_jcls():f_fileName:concat_1( e".bak" )
    ::f_logFile := JFile():jinit_JFile_2( FileLog_jcls():f_logPath, FileLog_jcls():f_fileName )
   RETURN Self

METHOD initFields_FileLog() CLASS FileLog
   FileLog_jcls()
   RETURN Self

    
METHOD jinit_FileLog_0() CLASS FileLog
   ::JObject:jinit_JObject_0()
   ::initFields_FileLog()
   RETURN Self

    
METHOD createLogFile_0() CLASS FileLog_jstatics
   LOCAL l_raFile, l_canWrite, jvrv, jvx := "", jvcN68471, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            FileLog_jcls():f_logFile := JFile():jinit_JFile_2( FileLog_jcls():f_logPath, FileLog_jcls():f_fileName )
            IF ( ! FileLog_jcls():f_firstTime )
                FileLog_jcls():f_fileOut := BufferedWriter():jinit_BufferedWriter_1( FileWriter():jinit_FileWriter_1( FileLog_jcls():f_logFile ) )
            ELSE
                FileLog_jcls():f_firstTime := .F.
                l_raFile := RandomAccessFile():jinit_RandomAccessFile_2( FileLog_jcls():f_logFile, e"rw" )
                l_raFile:seek_1( l_raFile:length_0() )
                FileLog_jcls():f_fileOut := BufferedWriter():jinit_BufferedWriter_1( FileWriter():jinit_FileWriter_1( l_raFile:getFD_0() ) )
            ENDIF
            l_canWrite := FileLog_jcls():f_logFile:canWrite_0()
            jvrv := l_canWrite
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68471
            IF ValType( jvcN68471 ) != "C"
                jvcN68471 := JR_Caught( jvcN68471 )
                IF JR_InstanceOf( jvcN68471, "Exception" )
                l_e := jvcN68471
            System_jcls():f_out:println_1( ( e"Error Creating Log: " + JR_Str( l_e ) ) )
            RETURN .F.
                ELSE
                    Break( jvcN68471 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createLogFileBackup_0() CLASS FileLog_jstatics
   LOCAL l_stringMaker, l_line, l_tmpOut, l_tmpIn, jvrv, jvx := "", jvcN69014, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringMaker := StringMaker():jinit_StringMaker_0()
            FileLog_jcls():f_logFileBak := JFile():jinit_JFile_2( FileLog_jcls():f_logPath, l_stringMaker:append_1( FileLog_jcls():f_backupFileName ):append_1( CommonSeps_jcls():getInstance_0():f_PERIOD ):appendint_1( FileLog_jcls():f_backupIndex ):toString_0() )
            DO WHILE FileLog_jcls():f_logFileBak:isFile_0()
                FileLog_jcls():f_backupIndex++
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                FileLog_jcls():f_logFileBak := JFile():jinit_JFile_2( FileLog_jcls():f_logPath, l_stringMaker:append_1( FileLog_jcls():f_backupFileName ):append_1( CommonSeps_jcls():getInstance_0():f_PERIOD ):appendint_1( FileLog_jcls():f_backupIndex ):toString_0() )
            ENDDO
            l_line := ""
            l_tmpOut := BufferedWriter():jinit_BufferedWriter_1( FileWriter():jinit_FileWriter_1( FileLog_jcls():f_logFileBak ) )
            l_tmpIn := BufferedReader():jinit_BufferedReader_1( FileReader():jinit_FileReader_1( FileLog_jcls():f_logFile ) )
            DO WHILE l_tmpIn:ready_0()
                l_line := l_tmpIn:readLine_0()
                l_tmpOut:write_3( l_line, 0, l_line:length_0() )
                l_tmpOut:newLine_0()
            ENDDO
            l_tmpOut:flush_0()
            l_tmpOut:close_0()
            l_tmpIn:close_0()
            FileLog_jcls():f_logFile:delete_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69014
            IF ValType( jvcN69014 ) != "C"
                jvcN69014 := JR_Caught( jvcN69014 )
                IF JR_InstanceOf( jvcN69014, "Exception" )
                l_e := jvcN69014
            System_jcls():f_out:println_1( ( e"Error Creating Backup: " + JR_Str( l_e ) ) )
            RETURN .F.
                ELSE
                    Break( jvcN69014 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD put_3_String_Any_String(l_specialMessage, l_anyType, l_functionName) CLASS FileLog_jstatics
        RETURN FileLog_jcls():put_4( l_specialMessage, l_anyType, l_functionName, NIL )

    
METHOD put_4_String_Any_String_Throwable(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS FileLog_jstatics
   LOCAL jvrv, jvx := "", l_length, l_className, l_message, jvcN70121, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( FileLog_jcls():f_firstTime == .T. )
                FileLog_jcls():createLogFileBackup_0()
                IF ( FileLog_jcls():createLogFile_0() == .F. )
                    jvrv := String_jcls():newString_1( e"Log File Creation Error" )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            l_length := FileLog_jcls():f_logFile:length_0()
            IF ( l_length > FileLog_jcls():f_logLength )
                IF ( ( ! (FileLog_jcls():createLogFileBackup_0()) ) .OR. ( FileLog_jcls():createLogFile_0() == .F. ) )
                    jvrv := String_jcls():newString_1( e"Couldn't Create a Backup file" )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            l_className := String_jcls():newString_1( FileLog_jcls():f_stringUtil:f_NULL_STRING )
            IF ( l_functionName == NIL )
                l_functionName := String_jcls():newString_1( FileLog_jcls():f_stringUtil:f_NULL_STRING )
            ENDIF
            IF ( l_specialMessage == NIL )
                l_specialMessage := String_jcls():newString_1( FileLog_jcls():f_stringUtil:f_NULL_STRING )
            ENDIF
            IF ( JR_GetClass( l_anyType ):getName_0() != NIL )
                l_className := String_jcls():newString_1( JR_GetClass( l_anyType ):getName_0() )
            ENDIF
            l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
            FileLog_jcls():f_fileOut:write_3( l_message, 0, l_message:length_0() )
            FileLog_jcls():f_fileOut:newLine_0()
            FileLog_jcls():f_fileOut:flush_0()
            jvrv := String_jcls():newString_1( ( FileLog_jcls():f_ORG_ALLBINARY + l_message ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70121
            IF ValType( jvcN70121 ) != "C"
                jvcN70121 := JR_Caught( jvcN70121 )
                IF JR_InstanceOf( jvcN70121, "Exception" )
                l_e := jvcN70121
            RETURN String_jcls():newString_1( ( e"Error: " + JR_Str( l_e ) ) )
                ELSE
                    Break( jvcN70121 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD put_3_String_String_String(l_specialMessage, l_className, l_functionName) CLASS FileLog_jstatics
        RETURN FileLog_jcls():put_4( l_specialMessage, l_className, l_functionName, NIL )

    
METHOD put_4_String_String_String_Exception(l_specialMessage, l_className, l_functionName, l_exception) CLASS FileLog_jstatics
   LOCAL jvrv, jvx := "", l_length, l_message, jvcN71298, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( FileLog_jcls():f_firstTime == .T. )
                FileLog_jcls():createLogFileBackup_0()
                IF ( FileLog_jcls():createLogFile_0() == .F. )
                    jvrv := String_jcls():newString_1( e"Log File Creation Error" )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            l_length := FileLog_jcls():f_logFile:length_0()
            IF ( l_length > FileLog_jcls():f_logLength )
                IF ( ( ! (FileLog_jcls():createLogFileBackup_0()) ) .OR. ( FileLog_jcls():createLogFile_0() == .F. ) )
                    jvrv := String_jcls():newString_1( e"Couldn't Create a Backup file" )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            IF ( l_functionName == NIL )
                l_functionName := String_jcls():newString_1( FileLog_jcls():f_stringUtil:f_NULL_STRING )
            ENDIF
            IF ( l_specialMessage == NIL )
                l_specialMessage := String_jcls():newString_1( FileLog_jcls():f_stringUtil:f_NULL_STRING )
            ENDIF
            l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
            FileLog_jcls():f_fileOut:write_3( l_message, 0, l_message:length_0() )
            FileLog_jcls():f_fileOut:newLine_0()
            FileLog_jcls():f_fileOut:flush_0()
            jvrv := String_jcls():newString_1( ( FileLog_jcls():f_ORG_ALLBINARY + l_message ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71298
            IF ValType( jvcN71298 ) != "C"
                jvcN71298 := JR_Caught( jvcN71298 )
                IF JR_InstanceOf( jvcN71298, "Exception" )
                l_e := jvcN71298
            RETURN String_jcls():newString_1( ( e"Error: " + JR_Str( l_e ) ) )
                ELSE
                    Break( jvcN71298 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getFilePath_0() CLASS FileLog_jstatics
        RETURN ( FileLog_jcls():f_logPath + FileLog_jcls():f_fileName )


METHOD put_3(a1, a2, a3) CLASS FileLog_jstatics
    IF JR_IsStr(a1) .AND. JR_IsStr(a2) .AND. JR_IsStr(a3)
        RETURN ::put_3_String_String_String(a1, a2, a3)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsStr(a3)
        RETURN ::put_3_String_Any_String(a1, a2, a3)
    ENDIF
    RETURN ::put_3_String_String_String(a1, a2, a3)

METHOD put_4(a1, a2, a3, a4) CLASS FileLog_jstatics
    IF JR_IsStr(a1) .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "Exception")
        RETURN ::put_4_String_String_String_Exception(a1, a2, a3, a4)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "Throwable")
        RETURN ::put_4_String_Any_String_Throwable(a1, a2, a3, a4)
    ENDIF
    RETURN ::put_4_String_String_String_Exception(a1, a2, a3, a4)


