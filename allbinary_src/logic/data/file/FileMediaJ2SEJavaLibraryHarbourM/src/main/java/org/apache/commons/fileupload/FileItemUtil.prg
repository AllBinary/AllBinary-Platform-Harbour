// Generated Code Do Not Modify
// package org.apache.commons.fileupload
#include "hbclass.ch"

CREATE CLASS FileItemUtil INHERIT JObject
   VAR f_logUtil
   VAR f_DEFAULT_CHARSET
   METHOD initFields_FileItemUtil()
   METHOD jinit_FileItemUtil_0()
   METHOD getString_1_byteA(l_byteArray)
   METHOD getString_1_FileItemStream(l_fileItem)
   METHOD getBytes_1(l_fileItem)
   METHOD write_2(l_fileItem, l_file)
   METHOD getString_1(a1)
ENDCLASS

CREATE CLASS FileItemUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileItemUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileItemUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileItemUtil_jstatics
    ::f_instance := FileItemUtil():jinit_FileItemUtil_0()
   RETURN Self

METHOD initFields_FileItemUtil() CLASS FileItemUtil
   FileItemUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_DEFAULT_CHARSET := e"ISO-8859-1"
   RETURN Self

METHOD jinit_FileItemUtil_0() CLASS FileItemUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FileItemUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS FileItemUtil_jstatics
        RETURN FileItemUtil_jcls():f_instance

    
METHOD getString_1_byteA(l_byteArray) CLASS FileItemUtil
        RETURN String_jcls():newString_2( l_byteArray, Self:f_DEFAULT_CHARSET )

    
METHOD getString_1_FileItemStream(l_fileItem) CLASS FileItemUtil
        RETURN String_jcls():newString_2( ::getBytes_1( l_fileItem ), ::f_DEFAULT_CHARSET )

    
METHOD getBytes_1(l_fileItem) CLASS FileItemUtil
   LOCAL l_streamUtil, l_inputStream, l_outputStream, l_stringBuffer, jvrv, jvx := "", jvcN70246
        l_streamUtil := StreamUtil_jcls():getInstance_0()
        l_inputStream := NIL
        l_outputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputStream := l_fileItem:openStream_0()
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            IF l_fileItem:isFormField_0()
                Self:f_logUtil:putF_3( ( e"FileItemStream FieldName: " + JR_Str( l_fileItem:getFieldName_0() ) ), Self, e"write()" )
            ELSE
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Uploaded File FieldName: " )
                l_stringBuffer:append_1( l_fileItem:getFieldName_0() )
                l_stringBuffer:append_1( e" name = " )
                l_stringBuffer:append_1( l_fileItem:getName_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"write()" )
            ENDIF
            l_outputStream := l_streamUtil:get_3( l_inputStream, l_outputStream, JR_NewArray( 16384, 0 ) )
            jvrv := l_outputStream:toByteArray_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70246
            IF ValType( jvcN70246 ) != "C"
                Break( jvcN70246 )
            ENDIF
        ALWAYS
            l_streamUtil:close_1( l_outputStream )
            l_streamUtil:close_1( l_inputStream )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD write_2(l_fileItem, l_file) CLASS FileItemUtil
        l_fileItem:write_1( AbFileNativeUtil_jcls():get_1( l_file ) )
    RETURN NIL


METHOD getString_1(a1) CLASS FileItemUtil
    IF JR_IsArr(a1)
        RETURN ::getString_1_byteA(a1)
    ENDIF
    IF JR_IsA(a1, "FileItemStream")
        RETURN ::getString_1_FileItemStream(a1)
    ENDIF
    RETURN ::getString_1_byteA(a1)


