// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS SimpleFileUtil INHERIT JObject
   VAR f_logUtil
   VAR f_NULL_WRITER
   VAR f_NULL_READER
   VAR f_commonStrings
   VAR f_nullUtil
   VAR f_streamUtil
   METHOD initFields_SimpleFileUtil()
   METHOD jinit_SimpleFileUtil_0()
   METHOD loadFileAsList_3(l_inputStream, l_max, l_byteArray1)
   METHOD loadFileAsListReturnLine_4(l_inputStream, l_max, l_byteArray1, l_includeReturnLine)
   METHOD createStringFromArrayOfStrings_1(l_stringArray)
ENDCLASS

CREATE CLASS SimpleFileUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD nullOutputStream_0()
   METHOD nullWriter_0()
   METHOD nullReader_0()
ENDCLASS

FUNCTION SimpleFileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleFileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleFileUtil_jstatics
    ::f_instance := SimpleFileUtil():jinit_SimpleFileUtil_0()
   RETURN Self

METHOD initFields_SimpleFileUtil() CLASS SimpleFileUtil
   SimpleFileUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_NULL_WRITER := SimpleFileUtil_jcls():nullWriter_0()
    ::f_NULL_READER := SimpleFileUtil_jcls():nullReader_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_nullUtil := NullUtil_jcls():getInstance_0()
    ::f_streamUtil := StreamUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_SimpleFileUtil_0() CLASS SimpleFileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_SimpleFileUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS SimpleFileUtil_jstatics
        RETURN SimpleFileUtil_jcls():f_instance

    
METHOD nullOutputStream_0() CLASS SimpleFileUtil_jstatics
        RETURN NullOutputStream_jcls():f_NULL_OUTPUT_STREAM

    
METHOD nullWriter_0() CLASS SimpleFileUtil_jstatics
        RETURN NullWriter_jcls():f_NULL_WRITER

    
METHOD nullReader_0() CLASS SimpleFileUtil_jstatics
        RETURN NullReader_jcls():f_NULL_READER

    
METHOD loadFileAsList_3(l_inputStream, l_max, l_byteArray1) CLASS SimpleFileUtil
        RETURN ::loadFileAsListReturnLine_4( l_inputStream, l_max, l_byteArray1, 0 )

    
METHOD loadFileAsListReturnLine_4(l_inputStream, l_max, l_byteArray1, l_includeReturnLine) CLASS SimpleFileUtil
   LOCAL l_stringList, l_byteArray, l_outputStream2, jvcN70677, l_e, l_size, l_index, l_startIndex, l_returnLine, l_s
        l_stringList := BasicArrayListD():jinit_BasicArrayListD_0()
        IF ( l_inputStream == NIL )
            RETURN l_stringList
        ENDIF
        l_byteArray := Self:f_nullUtil:f_NULL_BYTE_ARRAY
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream2 := ByteArrayOutputStream():jinit_ByteArrayOutputStream_1( l_max )
            l_byteArray := Self:f_streamUtil:getByteArray_3( l_inputStream, l_outputStream2, l_byteArray1 )
            Self:f_streamUtil:close_1( l_inputStream )
        RECOVER USING jvcN70677
            IF ValType( jvcN70677 ) != "C"
                jvcN70677 := JR_Caught( jvcN70677 )
                IF JR_InstanceOf( jvcN70677, "Exception" )
                l_e := jvcN70677
            Self:f_streamUtil:close_1( l_inputStream )
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
                ELSE
                    Break( jvcN70677 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF ( l_byteArray == NIL )
            RETURN l_stringList
        ENDIF
        l_size := Len( l_byteArray )
        l_index := 0
        l_startIndex := 0
        l_returnLine := 0
        DO WHILE ( l_index < l_size )
            l_startIndex := l_index
            DO WHILE ( ( l_index < JR_I32( l_size - 1 ) ) .AND. ( l_byteArray[ l_index + 1 ] != JR_I8( 10 ) ) )
                l_index++
            ENDDO
            IF ( l_includeReturnLine == 0 )
                IF ( ( l_index > 0 ) .AND. ( l_byteArray[ JR_I32( l_index - 1 ) + 1 ] == JR_I8( 13 ) ) )
                    l_returnLine := 1
                ELSE
                    l_returnLine := 0
                ENDIF
            ENDIF
            l_s := String_jcls():newString_3( l_byteArray, l_startIndex, (JR_I32( JR_I32( JR_I32( l_index + l_includeReturnLine ) - l_returnLine ) - l_startIndex )) )
            l_stringList:add_1( l_s )
            l_index++
        ENDDO
        RETURN l_stringList

    
METHOD createStringFromArrayOfStrings_1(l_stringArray) CLASS SimpleFileUtil
   LOCAL l_stringMaker, l_size, l_index, jvforN71868
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_size := Len( l_stringArray )
        l_index := 0
        jvforN71868 := .T.
        DO WHILE IIF( jvforN71868, ( jvforN71868 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_stringMaker:append_1( l_stringArray[ l_index + 1 ] )
        ENDDO
        RETURN l_stringMaker:toString_0()



