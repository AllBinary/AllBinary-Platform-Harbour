// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS BufferedWriterUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonLabels
   VAR f_REMOVING_OLD
   METHOD initFields_BufferedWriterUtil()
   METHOD jinit_BufferedWriterUtil_0()
   METHOD overwrite_2_String_String(l_path, l_data)
   METHOD overwrite_2_AbFile_String(l_abFile, l_data)
   METHOD write_2(l_abFile, l_data)
   METHOD overwrite_2(a1, a2)
ENDCLASS

CREATE CLASS BufferedWriterUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BufferedWriterUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedWriterUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedWriterUtil_jstatics
    ::f_instance := BufferedWriterUtil():jinit_BufferedWriterUtil_0()
   RETURN Self

METHOD initFields_BufferedWriterUtil() CLASS BufferedWriterUtil
   BufferedWriterUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonLabels := CommonLabels_jcls():getInstance_0()
    ::f_REMOVING_OLD := e"Remove old for overwriting: "
   RETURN Self

METHOD jinit_BufferedWriterUtil_0() CLASS BufferedWriterUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedWriterUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS BufferedWriterUtil_jstatics
        RETURN BufferedWriterUtil_jcls():f_instance

    
METHOD overwrite_2_String_String(l_path, l_data) CLASS BufferedWriterUtil
   LOCAL l_abFile, l_name, l_abFileDirectory, l_stringBuilder, l_result
        l_abFile := AbFile_jcls():createAbFile_1( l_path )
        IF l_abFile:exists_0()
            Self:f_logUtil:putF_3( ( Self:f_REMOVING_OLD + l_path ), Self, Self:f_commonStrings:f_CREATE )
            l_abFile:delete_0()
        ELSE
            l_name := AbPathData_jcls():getInstance_0():removeNameFromPath_1( l_path )
            l_abFileDirectory := AbFile_jcls():createAbFile_1( l_name )
            IF l_abFileDirectory:exists_0()
            ELSE
                l_stringBuilder := StringMaker():jinit_StringMaker_0()
                Self:f_logUtil:putF_3( l_stringBuilder:append_1( Self:f_commonStrings:f_CREATE ):append_1( Self:f_commonLabels:f_COLON_SEP ):append_1( l_name ):toString_0(), Self, Self:f_commonStrings:f_CREATE )
                l_result := l_abFileDirectory:mkdirs_0()
                l_stringBuilder:delete_2( 0, l_stringBuilder:length_0() )
                Self:f_logUtil:putF_3( l_stringBuilder:append_1( Self:f_commonLabels:f_RESULT_ ):appendboolean_1( l_result ):toString_0(), Self, Self:f_commonStrings:f_CREATE )
            ENDIF
        ENDIF
        ::write_2( l_abFile, l_data )
    RETURN NIL

    
METHOD overwrite_2_AbFile_String(l_abFile, l_data) CLASS BufferedWriterUtil
   LOCAL l_name, l_abFileDirectory, l_stringBuilder, l_result
        IF l_abFile:exists_0()
            Self:f_logUtil:putF_3( ( Self:f_REMOVING_OLD + l_abFile:getPath_0() ), Self, Self:f_commonStrings:f_CREATE )
            l_abFile:delete_0()
        ELSE
            l_name := AbPathData_jcls():getInstance_0():removeNameFromPath_1( l_abFile:getAbsolutePath_0() )
            l_abFileDirectory := AbFile_jcls():createAbFile_1( l_name )
            IF l_abFileDirectory:exists_0()
            ELSE
                l_stringBuilder := StringMaker():jinit_StringMaker_0()
                Self:f_logUtil:putF_3( l_stringBuilder:append_1( Self:f_commonStrings:f_CREATE ):append_1( Self:f_commonLabels:f_COLON_SEP ):append_1( l_name ):toString_0(), Self, Self:f_commonStrings:f_CREATE )
                l_result := l_abFileDirectory:mkdirs_0()
                l_stringBuilder:delete_2( 0, l_stringBuilder:length_0() )
                Self:f_logUtil:putF_3( l_stringBuilder:append_1( Self:f_commonLabels:f_RESULT_ ):appendboolean_1( l_result ):toString_0(), Self, Self:f_commonStrings:f_CREATE )
            ENDIF
        ENDIF
        ::write_2( l_abFile, l_data )
    RETURN NIL

    
METHOD write_2(l_abFile, l_data) CLASS BufferedWriterUtil
   LOCAL l_fileOut
        l_fileOut := BufferedWriter():jinit_BufferedWriter_1( FileWriter():jinit_FileWriter_1( AbFileNativeUtil_jcls():get_1( l_abFile ) ) )
        l_fileOut:write_3( l_data, 0, l_data:length_0() )
        l_fileOut:newLine_0()
        l_fileOut:flush_0()
    RETURN NIL


METHOD overwrite_2(a1, a2) CLASS BufferedWriterUtil
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::overwrite_2_String_String(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbFile") .AND. JR_IsStr(a2)
        RETURN ::overwrite_2_AbFile_String(a1, a2)
    ENDIF
    RETURN ::overwrite_2_String_String(a1, a2)


