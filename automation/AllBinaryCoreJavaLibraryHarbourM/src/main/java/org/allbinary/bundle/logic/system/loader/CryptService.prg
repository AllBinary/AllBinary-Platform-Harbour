// Generated Code Do Not Modify
// package org.allbinary.bundle.logic.system.loader
#include "hbclass.ch"

CREATE CLASS CryptService INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abCryptUtil
   METHOD initFields_CryptService()
   METHOD jinit_CryptService_0()
   METHOD getDecryptedInputStream_3(l_abeClientInformation, l_name, l_inputStream)
   METHOD showLicenseDialog_2(l_abeClientInformation, l_e)
ENDCLASS

CREATE CLASS CryptService_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CryptService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CryptService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CryptService_jstatics
   RETURN Self

METHOD initFields_CryptService() CLASS CryptService
   CryptService_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_abCryptUtil := AbCryptUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CryptService_0() CLASS CryptService
   ::JObject:jinit_JObject_0()
   ::initFields_CryptService()
        Globals_jcls():getInstance_0():init_2( JR_GetClass( Self ):getClassLoader_0(), e"./" )
        Self:f_logUtil:putF_3( ( e"Set Globals: " + URLGLOBALS_jcls():getWebappPath_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD getDecryptedInputStream_3(l_abeClientInformation, l_name, l_inputStream) CLASS CryptService
   LOCAL l_key, l_decrypted, jvrv, jvx := "", jvcN70500, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_key := AbKeys_jcls():getInstance_0():getKey_2( l_abeClientInformation, l_name )
            l_decrypted := Self:f_abCryptUtil:decrypt_2( l_inputStream, l_key )
            jvrv := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_decrypted )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70500
            IF ValType( jvcN70500 ) != "C"
                jvcN70500 := JR_Caught( jvcN70500 )
                IF JR_InstanceOf( jvcN70500, "LicensingException" )
                l_e := jvcN70500
            ::showLicenseDialog_2( l_abeClientInformation, l_e )
                ELSEIF JR_InstanceOf( jvcN70500, "Exception" )
                l_e := jvcN70500
            ::showLicenseDialog_2( l_abeClientInformation, l_e )
                ELSE
                    Break( jvcN70500 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD showLicenseDialog_2(l_abeClientInformation, l_e) CLASS CryptService
   LOCAL l_basicTextJDialog, l_abeLicenseInterface, jvcN71080, l_e2, jvcN70932, l_e3
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
            l_basicTextJDialog := BasicTextJDialog():jinit_BasicTextJDialog_1( l_e:getMessage_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_abeLicenseInterface := AbeLicenseInterfaceFactory_jcls():getInstance_0():getLicenseInstance_1( l_abeClientInformation )
                IF ( ! JR_Eq( l_abeLicenseInterface, AbeNoLicense_jcls():getInstance_0() ) )
                    IF l_abeLicenseInterface:isValid_0()
                        l_basicTextJDialog:setText_1( e"Subscription Invalid" )
                    ENDIF
                ENDIF
            RECOVER USING jvcN71080
                IF ValType( jvcN71080 ) != "C"
                    jvcN71080 := JR_Caught( jvcN71080 )
                    IF JR_InstanceOf( jvcN71080, "LicensingException" )
                    l_e2 := jvcN71080
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e2 )
                    ELSE
                        Break( jvcN71080 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_basicTextJDialog:addCloseListener_1( ExitCloseListener():jinit_ExitCloseListener_0() )
            l_basicTextJDialog:setVisible_1( .T. )
        RECOVER USING jvcN70932
            IF ValType( jvcN70932 ) != "C"
                jvcN70932 := JR_Caught( jvcN70932 )
                IF JR_InstanceOf( jvcN70932, "Exception" )
                l_e3 := jvcN70932
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e3 )
                ELSE
                    Break( jvcN70932 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



