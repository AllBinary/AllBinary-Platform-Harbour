// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt
#include "hbclass.ch"

CREATE CLASS WeakCrypt INHERIT JObject
   VAR f_tsUtil
   VAR f_abCrypt
   METHOD initFields_WeakCrypt()
   METHOD jinit_WeakCrypt_1(l_key)
   METHOD encrypt_1(l_value)
   METHOD decrypt_1(l_value)
ENDCLASS

CREATE CLASS WeakCrypt_jstatics
   VAR f_keys
   VAR f_KEYMAX INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION WeakCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeakCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeakCrypt_jstatics
    ::f_keys := { e"qwres6qewrupoi1132790jfahleavi89398", e"143uk32lngf8675gt1tv9214uvt924ut9u9", e"12kvjlvlkv11445v12951v512v9m51295v1", e"gampipoiupg4g43y5u238tu2485u20u0932", e"a93u5uu02s2d2g3259u4395u409u093u9vu", e"nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", e"2lk5fn5j23nr8f0233vq35n23jn58vhy843", e"9q24334m598t092tkn2iv0982456n425j9g", e"5m9uvmt9436243m5v34g09d43i52ki35g99", e"n123lr1iubiu2br32lv32rbu23b32ub2rlb", e"va0u0iovji2ojpvj2oij22poiu4ov2uv28v", e"bkk80gn2v9uc902340ut209pcup0u09utc9", e"mn32m32neee23c42fn32nf3mf2n3fn2m3fm", e"zcxpozo3423voizupovsijevnv3n33o33n3", e"v0345324thv93h03893893vh893v8h3vhzz", e"v8na898v8wyef9ty39yv98yaw39yeeyf8ye", e"45zd36d34jg09434hfshp8uj9sy8s7cyr78", e"b098yy0908vdvh983b2lb327980a76s5e5e", e"v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", e"vblkzhhzp8yvzi8u4t9856456zy3rv8a388", e"da7696023rgf28dssfa98asd879hg32hewe", e"afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", e"4gijvqo8vq984hv984hj5j3511h832hf833" }
    ::f_KEYMAX := Len( WeakCrypt_jcls():f_keys )
   RETURN Self

METHOD initFields_WeakCrypt() CLASS WeakCrypt
   WeakCrypt_jcls()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_abCrypt := AbCrypt():jinit_AbCrypt_1( KeySpecFactory_jcls():getInstance_0():f_DES )
   RETURN Self

    
METHOD jinit_WeakCrypt_1(l_key) CLASS WeakCrypt
   LOCAL jvcN67347, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_WeakCrypt()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_abCrypt:init_1( WeakCrypt_jcls():f_keys[ l_key + 1 ] )
        RECOVER USING jvcN67347
            IF ValType( jvcN67347 ) != "C"
                jvcN67347 := JR_Caught( jvcN67347 )
                IF JR_InstanceOf( jvcN67347, "Exception" )
                l_e := jvcN67347
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, e"SuperCrypt(key)", l_e )
                ELSE
                    Break( jvcN67347 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD encrypt_1(l_value) CLASS WeakCrypt
   LOCAL l_crypted, jvrv, jvx := "", jvcN67594, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_crypted := Self:f_abCrypt:encrypt_1( Self:f_tsUtil:getByteArray_1( l_value ) )
            jvrv := DatabaseEncoder_jcls():encode_1( l_crypted )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67594
            IF ValType( jvcN67594 ) != "C"
                jvcN67594 := JR_Caught( jvcN67594 )
                IF JR_InstanceOf( jvcN67594, "Exception" )
                l_e := jvcN67594
            PreLogUtil_jcls():putOE_4( e"Encrypt Failed", Self, e"encrypt", l_e )
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                ELSE
                    Break( jvcN67594 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD decrypt_1(l_value) CLASS WeakCrypt
   LOCAL l_decrypted, jvrv, jvx := "", jvcN67887, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_decrypted := Self:f_abCrypt:decrypt_1( DatabaseEncoder_jcls():decode_1( l_value ) )
            jvrv := String_jcls():newString_1( l_decrypted )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67887
            IF ValType( jvcN67887 ) != "C"
                jvcN67887 := JR_Caught( jvcN67887 )
                IF JR_InstanceOf( jvcN67887, "Exception" )
                l_e := jvcN67887
            PreLogUtil_jcls():putOE_4( e"decrypt Failed", Self, e"decrypt", l_e )
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                ELSE
                    Break( jvcN67887 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



