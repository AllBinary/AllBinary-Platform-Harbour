// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS AbCrypt INHERIT JObject
   VAR f_tsUtil
   VAR f_secretComposite
   VAR f_algorithm
   METHOD initFields_AbCrypt()
   METHOD jifaces()
   METHOD jinit_AbCrypt_1(l_algorithm)
   METHOD init_1(l_keyAsString)
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
ENDCLASS

CREATE CLASS AbCrypt_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbCrypt_jstatics
   RETURN Self

METHOD initFields_AbCrypt() CLASS AbCrypt
   AbCrypt_jcls()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_secretComposite := BaseSecretComposite_jcls():f_NULL_SECRET_COMPOSITE
   RETURN Self

METHOD jifaces() CLASS AbCrypt
   RETURN " CryptInterface " + ::JObject:jifaces()

    
METHOD jinit_AbCrypt_1(l_algorithm) CLASS AbCrypt
   ::JObject:jinit_JObject_0()
   ::initFields_AbCrypt()
        Self:f_algorithm := l_algorithm
   RETURN Self

    
METHOD init_1(l_keyAsString) CLASS AbCrypt
   LOCAL l_commonStrings, jvcN67525, l_e, l_key, l_keySpec, l_keyFactory, l_secretKey, l_cipher, jvcN67517
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                Security_jcls():addProvider_1( BouncyCastleProvider():jinit_BouncyCastleProvider_0() )
            RECOVER USING jvcN67525
                IF ValType( jvcN67525 ) != "C"
                    jvcN67525 := JR_Caught( jvcN67525 )
                    IF JR_InstanceOf( jvcN67525, "Exception" )
                    l_e := jvcN67525
                PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_INIT, l_e )
                    ELSE
                        Break( jvcN67525 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_key := Self:f_tsUtil:getByteArray_1( l_keyAsString )
            l_keySpec := KeySpecFactory_jcls():getInstance_0():getInstance_2( Self:f_algorithm, l_key )
            l_keyFactory := SecretKeyFactory_jcls():getInstance_1( Self:f_algorithm )
            l_secretKey := l_keyFactory:generateSecret_1( l_keySpec )
            l_cipher := Cipher_jcls():getInstance_1( Self:f_algorithm )
            Self:f_secretComposite := SecretComposite():jinit_SecretComposite_3( l_secretKey, l_cipher, l_key )
        RECOVER USING jvcN67517
            IF ValType( jvcN67517 ) != "C"
                jvcN67517 := JR_Caught( jvcN67517 )
                IF JR_InstanceOf( jvcN67517, "Exception" )
                l_e := jvcN67517
            PreLogUtil_jcls():putOE_4( e"init Failed", Self, l_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN67517 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD encrypt_1(l_array) CLASS AbCrypt
   LOCAL jvrv, jvx := "", jvcN68210, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_secretComposite:encrypt_1( l_array )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68210
            IF ValType( jvcN68210 ) != "C"
                jvcN68210 := JR_Caught( jvcN68210 )
                IF JR_InstanceOf( jvcN68210, "Exception" )
                l_e := jvcN68210
            PreLogUtil_jcls():putOE_4( e"Encrypt Failed", Self, e"encrypt", l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY
                ELSE
                    Break( jvcN68210 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD decrypt_1(l_array) CLASS AbCrypt
   LOCAL jvrv, jvx := "", jvcN68435, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_secretComposite:decrypt_1( l_array )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68435
            IF ValType( jvcN68435 ) != "C"
                jvcN68435 := JR_Caught( jvcN68435 )
                IF JR_InstanceOf( jvcN68435, "Exception" )
                l_e := jvcN68435
            PreLogUtil_jcls():putOE_4( e"decrypt Failed", Self, e"decrypt", l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY
                ELSE
                    Break( jvcN68435 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



