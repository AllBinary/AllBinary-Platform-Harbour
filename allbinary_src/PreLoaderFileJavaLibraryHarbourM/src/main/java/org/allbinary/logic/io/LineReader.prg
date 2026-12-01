// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS LineReader INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_fileName
   VAR f_string
   VAR f_index INIT 0
   VAR f_idFile
   VAR f_idData
   METHOD initFields_LineReader()
   METHOD jinit_LineReader_1(l_fileName)
   METHOD hasNext_0()
   METHOD next_0()
ENDCLASS

CREATE CLASS LineReader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LineReader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LineReader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LineReader_jstatics
   RETURN Self

METHOD initFields_LineReader() CLASS LineReader
   LineReader_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_index := 0
   RETURN Self

    
METHOD jinit_LineReader_1(l_fileName) CLASS LineReader
   LOCAL l_bytes, jvcN69265, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_LineReader()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_bytes := JR_NewArray( 100000, 0 )
            Self:f_fileName := l_fileName
            Self:f_idFile := AbFileInputStream():jinit_AbFileInputStream_1( l_fileName )
            Self:f_idFile:read_1( l_bytes )
            Self:f_string := String_jcls():newString_1( l_bytes )
        RECOVER USING jvcN69265
            IF ValType( jvcN69265 ) != "C"
                jvcN69265 := JR_Caught( jvcN69265 )
                IF JR_InstanceOf( jvcN69265, "Exception" )
                l_e := jvcN69265
            Self:f_logUtil:put_4( ( e"File: " + l_fileName ), Self, e"LineReader", l_e )
            // {
            // }
                ELSE
                    Break( jvcN69265 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD hasNext_0() CLASS LineReader
   LOCAL l_nextIndex, jvrv, jvx := "", jvcN69618, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_nextIndex := Self:f_string:indexOf_2( CommonSeps_jcls():getInstance_0():f_NEW_LINE, ::f_index )
            IF ( l_nextIndex == JR_I32( - ( 1 ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69618
            IF ValType( jvcN69618 ) != "C"
                jvcN69618 := JR_Caught( jvcN69618 )
                IF JR_InstanceOf( jvcN69618, "Exception" )
                l_e := jvcN69618
            Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"hasNext", l_e )
            // {
            // }
            RETURN .F.
                ELSE
                    Break( jvcN69618 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD next_0() CLASS LineReader
   LOCAL l_nextIndex, l_temp, jvrv, jvx := "", jvcN69893, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_nextIndex := Self:f_string:indexOf_2( CommonSeps_jcls():getInstance_0():f_NEW_LINE, ::f_index )
            IF ( l_nextIndex == JR_I32( - ( 1 ) ) )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"next() should have been called first" ) ) )
            ENDIF
            l_temp := Self:f_string:substring_2( ::f_index, l_nextIndex )
            ::f_index := JR_I32( l_nextIndex + 1 )
            jvrv := l_temp
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69893
            IF ValType( jvcN69893 ) != "C"
                jvcN69893 := JR_Caught( jvcN69893 )
                IF JR_InstanceOf( jvcN69893, "Exception" )
                l_e := jvcN69893
            Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"next", l_e )
            // {
            // }
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69893 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



