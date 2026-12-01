// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS PartnerIdentifierFileUtil INHERIT JObject
   VAR f_logUtil
   VAR f_FILE_NAME
   METHOD initFields_PartnerIdentifierFileUtil()
   METHOD jinit_PartnerIdentifierFileUtil_0()
   METHOD get_0()
ENDCLASS

CREATE CLASS PartnerIdentifierFileUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PartnerIdentifierFileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PartnerIdentifierFileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PartnerIdentifierFileUtil_jstatics
    ::f_instance := PartnerIdentifierFileUtil():jinit_PartnerIdentifierFileUtil_0()
   RETURN Self

METHOD initFields_PartnerIdentifierFileUtil() CLASS PartnerIdentifierFileUtil
   PartnerIdentifierFileUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_FILE_NAME := e"partner.txt"
   RETURN Self

METHOD jinit_PartnerIdentifierFileUtil_0() CLASS PartnerIdentifierFileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PartnerIdentifierFileUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PartnerIdentifierFileUtil_jstatics
        RETURN PartnerIdentifierFileUtil_jcls():f_instance

    
METHOD get_0() CLASS PartnerIdentifierFileUtil
   LOCAL l_resourceUtil, l_inputStream, l_inputStreamReader, l_chars, l_size, l_partnerString, jvrv, jvx := "", jvcN69623, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_resourceUtil := ResourceUtil_jcls():getInstance_0()
            l_inputStream := l_resourceUtil:getResourceAsStream_1( Self:f_FILE_NAME )
            l_inputStreamReader := InputStreamReader():jinit_InputStreamReader_1( l_inputStream )
            l_chars := JR_NewArray( 30, 0 )
            l_size := l_inputStreamReader:read_1( l_chars )
            l_partnerString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( l_size > 0 )
                l_partnerString := String_jcls():newString_3( l_chars, 0, l_size )
            ENDIF
            l_inputStreamReader:close_0()
            jvrv := l_partnerString
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69623
            IF ValType( jvcN69623 ) != "C"
                jvcN69623 := JR_Caught( jvcN69623 )
                IF JR_InstanceOf( jvcN69623, "Exception" )
                l_e := jvcN69623
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET, l_e )
            RETURN StringUtil_jcls():getInstance_0():f_NULL_STRING
                ELSE
                    Break( jvcN69623 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



