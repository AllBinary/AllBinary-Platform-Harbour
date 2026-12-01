// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS StreamUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_StreamUtil()
   METHOD jinit_StreamUtil_0()
   METHOD get_3(l_inputStream, l_outputStream, l_buffer)
   METHOD getByteArray_3(l_inputStream, l_outputStream2, l_byteArray)
   METHOD close_1(l_closeable)
ENDCLASS

CREATE CLASS StreamUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StreamUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StreamUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StreamUtil_jstatics
    ::f_instance := StreamUtil():jinit_StreamUtil_0()
   RETURN Self

METHOD initFields_StreamUtil() CLASS StreamUtil
   StreamUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StreamUtil_jstatics
        RETURN StreamUtil_jcls():f_instance

    
METHOD jinit_StreamUtil_0() CLASS StreamUtil
   ::JObject:jinit_JObject_0()
   ::initFields_StreamUtil()
   RETURN Self

    
METHOD get_3(l_inputStream, l_outputStream, l_buffer) CLASS StreamUtil
   LOCAL l_len
        l_len := 0
        DO WHILE .T.
            l_len := l_inputStream:read_3( l_buffer, 0, Len( l_buffer ) )
            IF ( l_len != JR_I32( - ( 1 ) ) )
            ELSE
                EXIT
            ENDIF
            l_outputStream:write_3( l_buffer, 0, l_len )
        ENDDO
        RETURN l_outputStream

    
METHOD getByteArray_3(l_inputStream, l_outputStream2, l_byteArray) CLASS StreamUtil
   LOCAL l_outputStream, jvrv, jvx := "", jvcN69240, l_e
        l_outputStream := l_outputStream2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::get_3( l_inputStream, l_outputStream, l_byteArray )
            jvrv := l_outputStream:toByteArray_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69240
            IF ValType( jvcN69240 ) != "C"
                jvcN69240 := JR_Caught( jvcN69240 )
                IF JR_InstanceOf( jvcN69240, "Exception" )
                l_e := jvcN69240
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69240 )
                ENDIF
            ENDIF
        ALWAYS
            ::close_1( l_outputStream )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD close_1(l_closeable) CLASS StreamUtil
   LOCAL jvrv, jvx := "", jvcN69512, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_closeable != NIL )
                l_closeable:close_0()
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69512
            IF ValType( jvcN69512 ) != "C"
                jvcN69512 := JR_Caught( jvcN69512 )
                IF JR_InstanceOf( jvcN69512, "Exception" )
                l_e := jvcN69512
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CLOSE, l_e )
            RETURN .F.
                ELSE
                    Break( jvcN69512 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



