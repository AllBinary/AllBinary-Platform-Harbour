// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS AbBasicCrypt INHERIT JObject
   VAR f_cipher
   VAR f_secretKey
   VAR f_algorithm
   VAR f_key
   METHOD initFields_AbBasicCrypt()
   METHOD jifaces()
   METHOD jinit_AbBasicCrypt_2(l_algorithm, l_key)
   METHOD init_0()
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
ENDCLASS

CREATE CLASS AbBasicCrypt_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbBasicCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbBasicCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbBasicCrypt_jstatics
   RETURN Self

METHOD initFields_AbBasicCrypt() CLASS AbBasicCrypt
   AbBasicCrypt_jcls()
   RETURN Self

METHOD jifaces() CLASS AbBasicCrypt
   RETURN " CryptInterface " + ::JObject:jifaces()

    
METHOD jinit_AbBasicCrypt_2(l_algorithm, l_key) CLASS AbBasicCrypt
   LOCAL jvcN66772, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_AbBasicCrypt()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_algorithm := l_algorithm
            Self:f_key := l_key:getBytes_0()
            ::init_0()
        RECOVER USING jvcN66772
            IF ValType( jvcN66772 ) != "C"
                jvcN66772 := JR_Caught( jvcN66772 )
                IF JR_InstanceOf( jvcN66772, "Exception" )
                l_e := jvcN66772
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, e"AbCrypt(alg,key)", l_e )
                ELSE
                    Break( jvcN66772 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD init_0() CLASS AbBasicCrypt
   LOCAL l_sunJce, l_keySpec, l_keyFactory, jvcN67061, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_sunJce := SunJCE():jinit_SunJCE_0()
            Security_jcls():addProvider_1( l_sunJce )
            l_keySpec := KeySpecFactory_jcls():getInstance_0():getInstance_2( Self:f_algorithm, Self:f_key )
            l_keyFactory := SecretKeyFactory_jcls():getInstance_1( Self:f_algorithm )
            Self:f_secretKey := l_keyFactory:generateSecret_1( l_keySpec )
            Self:f_cipher := Cipher_jcls():getInstance_1( Self:f_algorithm )
        RECOVER USING jvcN67061
            IF ValType( jvcN67061 ) != "C"
                jvcN67061 := JR_Caught( jvcN67061 )
                IF JR_InstanceOf( jvcN67061, "Exception" )
                l_e := jvcN67061
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( e"init Failed", Self, l_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN67061 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD encrypt_1(l_array) CLASS AbBasicCrypt
   LOCAL l_ivArray, l_encrypted, l_result, l_index, jvforN67839, jvforN67974, jvrv, jvx := "", jvcN67537, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_cipher:init_2( Cipher_jcls():f_ENCRYPT_MODE, ::f_secretKey )
            l_ivArray := Self:f_secretKey:getEncoded_0()
            l_encrypted := Self:f_cipher:doFinal_1( l_array )
            l_result := JR_NewArray( JR_I32( Len( l_ivArray ) + Len( l_encrypted ) ), 0 )
            PreLogUtil_jcls():put_3( ( e"ivArray Length: " + JR_Str( Len( l_ivArray ) ) ), Self, e"encrypt" )
            l_index := 0
            jvforN67839 := .T.
            DO WHILE IIF( jvforN67839, ( jvforN67839 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_ivArray ) ) )
                l_result[ l_index + 1 ] := l_ivArray[ l_index + 1 ]
            ENDDO
            l_index := 0
            jvforN67974 := .T.
            DO WHILE IIF( jvforN67974, ( jvforN67974 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_encrypted ) ) )
                l_result[ JR_I32( l_index + Len( l_ivArray ) ) + 1 ] := l_encrypted[ l_index + 1 ]
            ENDDO
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67537
            IF ValType( jvcN67537 ) != "C"
                jvcN67537 := JR_Caught( jvcN67537 )
                IF JR_InstanceOf( jvcN67537, "Exception" )
                l_e := jvcN67537
            PreLogUtil_jcls():putOE_4( e"Encrypt Failed", Self, e"encrypt", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN67537 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD decrypt_1(l_array) CLASS AbBasicCrypt
   LOCAL l_ivArray, l_index, jvforN68387, l_result, jvforN68649, l_decrypted, jvrv, jvx := "", jvcN68282, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_cipher:init_2( Cipher_jcls():f_DECRYPT_MODE, ::f_secretKey )
            l_ivArray := JR_NewArray( 8, 0 )
            l_index := 0
            jvforN68387 := .T.
            DO WHILE IIF( jvforN68387, ( jvforN68387 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 8 ) )
                l_ivArray[ l_index + 1 ] := l_array[ l_index + 1 ]
            ENDDO
            PreLogUtil_jcls():put_3( ( e"ivArray Length: " + JR_Str( Len( l_ivArray ) ) ), Self, e"encrypt" )
            l_result := JR_NewArray( JR_I32( Len( l_array ) - Len( l_ivArray ) ), 0 )
            l_index := Len( l_ivArray )
            jvforN68649 := .T.
            DO WHILE IIF( jvforN68649, ( jvforN68649 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_array ) ) )
                l_result[ JR_I32( l_index - Len( l_ivArray ) ) + 1 ] := l_array[ l_index + 1 ]
            ENDDO
            l_decrypted := Self:f_cipher:doFinal_1( l_result )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68282
            IF ValType( jvcN68282 ) != "C"
                jvcN68282 := JR_Caught( jvcN68282 )
                IF JR_InstanceOf( jvcN68282, "Exception" )
                l_e := jvcN68282
            PreLogUtil_jcls():putOE_4( e"decrypt Failed", Self, e"decrypt", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN68282 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



