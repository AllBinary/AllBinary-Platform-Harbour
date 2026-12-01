// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS BasicCrypt INHERIT JObject
   VAR f_byteUtil
   VAR f_key
   METHOD initFields_BasicCrypt()
   METHOD jifaces()
   METHOD jinit_BasicCrypt_1(l_keyAsString)
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
   METHOD mutilate_1(l_array)
ENDCLASS

CREATE CLASS BasicCrypt_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicCrypt_jstatics
   RETURN Self

METHOD initFields_BasicCrypt() CLASS BasicCrypt
   BasicCrypt_jcls()
    ::f_byteUtil := ByteUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicCrypt
   RETURN " CryptInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicCrypt_1(l_keyAsString) CLASS BasicCrypt
   LOCAL l_key, jvcN67037, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_BasicCrypt()
        l_key := NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_key := TsUtil_jcls():getInstance_0():getByteArray_1( l_keyAsString )
        RECOVER USING jvcN67037
            IF ValType( jvcN67037 ) != "C"
                jvcN67037 := JR_Caught( jvcN67037 )
                IF JR_InstanceOf( jvcN67037, "Exception" )
                l_e := jvcN67037
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, e"AbCrypt(alg,key)", l_e )
                ELSE
                    Break( jvcN67037 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_key := l_key
   RETURN Self

    
METHOD encrypt_1(l_array) CLASS BasicCrypt
   LOCAL jvrv, jvx := "", jvcN67310, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::mutilate_1( l_array )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67310
            IF ValType( jvcN67310 ) != "C"
                jvcN67310 := JR_Caught( jvcN67310 )
                IF JR_InstanceOf( jvcN67310, "Exception" )
                l_e := jvcN67310
            PreLogUtil_jcls():putOE_4( e"Encrypt Failed", Self, e"encrypt", l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY
                ELSE
                    Break( jvcN67310 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD decrypt_1(l_array) CLASS BasicCrypt
   LOCAL jvrv, jvx := "", jvcN67527, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::mutilate_1( l_array )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67527
            IF ValType( jvcN67527 ) != "C"
                jvcN67527 := JR_Caught( jvcN67527 )
                IF JR_InstanceOf( jvcN67527, "Exception" )
                l_e := jvcN67527
            PreLogUtil_jcls():putOE_4( e"decrypt Failed", Self, e"decrypt", l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY
                ELSE
                    Break( jvcN67527 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD mutilate_1(l_array) CLASS BasicCrypt
   LOCAL l_value, l_index, jvforN67767
        l_value := 0
        l_index := 0
        jvforN67767 := .T.
        DO WHILE IIF( jvforN67767, ( jvforN67767 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_key ) ) )
            l_value := Self:f_key[ l_index + 1 ]
            l_array := Self:f_byteUtil:xor_2( l_array, l_value )
        ENDDO
        RETURN l_array



