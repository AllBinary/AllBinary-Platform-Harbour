// Generated Code Do Not Modify
// package org.allbinary.logic.system.security
#include "hbclass.ch"

CREATE CLASS AbCryptUtil INHERIT JObject
   VAR f_streamUtil
   METHOD initFields_AbCryptUtil()
   METHOD jinit_AbCryptUtil_0()
   METHOD decrypt_2(l_inputStream, l_key)
ENDCLASS

CREATE CLASS AbCryptUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbCryptUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbCryptUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbCryptUtil_jstatics
    ::f_instance := AbCryptUtil():jinit_AbCryptUtil_0()
   RETURN Self

METHOD initFields_AbCryptUtil() CLASS AbCryptUtil
   AbCryptUtil_jcls()
    ::f_streamUtil := StreamUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AbCryptUtil_jstatics
        RETURN AbCryptUtil_jcls():f_instance

    
METHOD jinit_AbCryptUtil_0() CLASS AbCryptUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AbCryptUtil()
   RETURN Self

    
METHOD decrypt_2(l_inputStream, l_key) CLASS AbCryptUtil
   LOCAL l_outputStream, l_abCrypt, jvrv, jvx := "", jvcN68471
        l_outputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := Self:f_streamUtil:get_3( l_inputStream, ByteArrayOutputStream():jinit_ByteArrayOutputStream_0(), JR_NewArray( 16384, 0 ) )
            l_abCrypt := AbCrypt():jinit_AbCrypt_1( KeySpecFactory_jcls():getInstance_0():f_DESEDE )
            l_abCrypt:init_1( l_key )
            jvrv := l_abCrypt:decrypt_1( l_outputStream:toByteArray_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68471
            IF ValType( jvcN68471 ) != "C"
                Break( jvcN68471 )
            ENDIF
        ALWAYS
            Self:f_streamUtil:close_1( l_outputStream )
            Self:f_streamUtil:close_1( l_inputStream )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



