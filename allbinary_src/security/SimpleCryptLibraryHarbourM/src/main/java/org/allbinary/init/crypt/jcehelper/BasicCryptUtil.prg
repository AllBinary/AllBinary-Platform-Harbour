// Generated Code Do Not Modify
// package org.allbinary.init.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS BasicCryptUtil INHERIT JObject
   VAR f_logUtil
   VAR f_tsUtil
   VAR f_XML_START
   METHOD initFields_BasicCryptUtil()
   METHOD jinit_BasicCryptUtil_0()
   METHOD getDecryptedInputStream_2(l_inputStream, l_cryptInterface)
ENDCLASS

CREATE CLASS BasicCryptUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicCryptUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicCryptUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicCryptUtil_jstatics
    ::f_instance := BasicCryptUtil():jinit_BasicCryptUtil_0()
   RETURN Self

METHOD initFields_BasicCryptUtil() CLASS BasicCryptUtil
   BasicCryptUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_XML_START := e"<?xml"
   RETURN Self

METHOD jinit_BasicCryptUtil_0() CLASS BasicCryptUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicCryptUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicCryptUtil_jstatics
        RETURN BasicCryptUtil_jcls():f_instance

    
METHOD getDecryptedInputStream_2(l_inputStream, l_cryptInterface) CLASS BasicCryptUtil
   LOCAL l_buffer, l_ch, l_decrypted, l_decryptedString, l_index
        l_buffer := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
        l_ch := 0
        DO WHILE .T.
            l_ch := l_inputStream:read_0()
            IF ( l_ch == JR_I32( - ( 1 ) ) )
                EXIT
            ENDIF
            l_buffer:write_1( l_ch )
        ENDDO
        l_decrypted := l_cryptInterface:decrypt_1( l_buffer:toByteArray_0() )
        l_decryptedString := String_jcls():newString_1( l_decrypted )
        l_index := l_decryptedString:indexOf_1( Self:f_XML_START )
        IF ( l_index > 0 )
            l_decryptedString := l_decryptedString:substring_1( l_index )
        ENDIF
        RETURN ByteArrayInputStream():jinit_ByteArrayInputStream_1( Self:f_tsUtil:getByteArray_1( l_decryptedString ) )



