// Generated Code Do Not Modify
// package org.allbinary.input.automation.log
#include "hbclass.ch"

CREATE CLASS FrameLog INHERIT JObject
   VAR f_frame
   VAR f_infoStringBuffer
   VAR f_actionsStringBuffer
   METHOD initFields_FrameLog()
   METHOD jinit_FrameLog_1(l_frame)
   METHOD addInfo_1(l_infoString)
   METHOD addActions_1(l_vectorOfStrings)
   METHOD addAction_1(l_action)
   METHOD write_0()
   METHOD getFrame_0()
ENDCLASS

CREATE CLASS FrameLog_jstatics
   VAR f_frameBytes
   VAR f_info
   VAR f_actions
   METHOD jclinit()
ENDCLASS

FUNCTION FrameLog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FrameLog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FrameLog_jstatics
    ::f_frameBytes := String_jcls():newString_1( e"Frame: " ):getBytes_0()
    ::f_info := String_jcls():newString_1( e"Info: \n" ):getBytes_0()
    ::f_actions := String_jcls():newString_1( e"Actions: \n" ):getBytes_0()
   RETURN Self

METHOD initFields_FrameLog() CLASS FrameLog
   FrameLog_jcls()
    ::f_infoStringBuffer := StringMaker():jinit_StringMaker_0()
    ::f_actionsStringBuffer := StringMaker():jinit_StringMaker_0()
   RETURN Self

    
METHOD jinit_FrameLog_1(l_frame) CLASS FrameLog
   ::JObject:jinit_JObject_0()
   ::initFields_FrameLog()
        Self:f_frame := l_frame
   RETURN Self

    
METHOD addInfo_1(l_infoString) CLASS FrameLog
        Self:f_infoStringBuffer:append_1( l_infoString )
    RETURN NIL

    
METHOD addActions_1(l_vectorOfStrings) CLASS FrameLog
   LOCAL l_size, l_index, jvforN67996
        l_size := l_vectorOfStrings:size_0()
        l_index := 0
        jvforN67996 := .T.
        DO WHILE IIF( jvforN67996, ( jvforN67996 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::addAction_1( l_vectorOfStrings:get_1( l_index ) )
        ENDDO
    RETURN NIL

    
METHOD addAction_1(l_action) CLASS FrameLog
        Self:f_actionsStringBuffer:append_1( l_action )
        Self:f_actionsStringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
    RETURN NIL

    
METHOD write_0() CLASS FrameLog
   LOCAL l_filePathStringBuffer, l_filePath, l_fileOutputStream
        l_filePathStringBuffer := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer:append_1( ImageOutputData_jcls():f_SAVE_PATH )
        l_filePathStringBuffer:append_1( LongUtil_jcls():fillIn_1( Self:f_frame:toString_0() ) )
        l_filePathStringBuffer:append_1( e".txt" )
        l_filePath := l_filePathStringBuffer:toString_0()
        l_fileOutputStream := FileOutputStream():jinit_FileOutputStream_1( JFile():jinit_JFile_1( l_filePath ) )
        l_fileOutputStream:write_1( FrameLog_jcls():f_frameBytes )
        l_fileOutputStream:write_1( ::getFrame_0():toString_0():getBytes_0() )
        l_fileOutputStream:write_1( 10 )
        l_fileOutputStream:write_1( FrameLog_jcls():f_info )
        l_fileOutputStream:write_1( Self:f_infoStringBuffer:toString_0():getBytes_0() )
        l_fileOutputStream:write_1( 10 )
        l_fileOutputStream:write_1( FrameLog_jcls():f_actions )
        l_fileOutputStream:write_1( Self:f_actionsStringBuffer:toString_0():getBytes_0() )
        l_fileOutputStream:close_0()
    RETURN NIL

    
METHOD getFrame_0() CLASS FrameLog
        RETURN Self:f_frame



