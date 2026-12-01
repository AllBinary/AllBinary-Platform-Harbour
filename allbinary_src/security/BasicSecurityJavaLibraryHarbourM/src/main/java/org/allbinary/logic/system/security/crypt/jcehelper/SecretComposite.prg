// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS SecretComposite INHERIT BaseSecretComposite
   VAR f_byteUtil
   VAR f_cipher
   VAR f_secretKey
   VAR f_key
   METHOD initFields_SecretComposite()
   METHOD jinit_SecretComposite_3(l_secretKey, l_cipher, l_key)
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
   METHOD mutilate_1(l_array)
ENDCLASS

CREATE CLASS SecretComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SecretComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SecretComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SecretComposite_jstatics
   RETURN Self

METHOD initFields_SecretComposite() CLASS SecretComposite
   SecretComposite_jcls()
    ::f_byteUtil := ByteUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SecretComposite_3(l_secretKey, l_cipher, l_key) CLASS SecretComposite
   ::BaseSecretComposite:jinit_BaseSecretComposite_0()
   ::initFields_SecretComposite()
        Self:f_secretKey := l_secretKey
        Self:f_cipher := l_cipher
        Self:f_key := l_key
   RETURN Self

    
METHOD encrypt_1(l_array) CLASS SecretComposite
        l_array := ::mutilate_1( l_array )
        Self:f_cipher:init_2( Cipher_jcls():f_ENCRYPT_MODE, Self:f_secretKey )
        RETURN Self:f_cipher:doFinal_1( l_array )

    
METHOD decrypt_1(l_array) CLASS SecretComposite
        Self:f_cipher:init_2( Cipher_jcls():f_DECRYPT_MODE, Self:f_secretKey )
        RETURN ::mutilate_1( Self:f_cipher:doFinal_1( l_array ) )

    
METHOD mutilate_1(l_array) CLASS SecretComposite
   LOCAL l_index, jvforN66851, l_value
        l_index := 0
        jvforN66851 := .T.
        DO WHILE IIF( jvforN66851, ( jvforN66851 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_key ) ) )
            l_value := Self:f_key[ l_index + 1 ]
            IF ( ( l_value < 8 ) .AND. ( l_value > 0 ) )
                l_array := Self:f_byteUtil:xorByte_2( l_array, l_value )
            ENDIF
        ENDDO
        RETURN l_array



