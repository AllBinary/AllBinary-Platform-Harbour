// Generated Code Do Not Modify
// package org.allbinary.logic.system.security
#include "hbclass.ch"

CREATE CLASS AbKeys INHERIT JObject
   VAR f_logUtil
   METHOD initFields_AbKeys()
   METHOD jinit_AbKeys_0()
   METHOD getKey_2(l_abeClientInformation, l_keyName)
ENDCLASS

CREATE CLASS AbKeys_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbKeys_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbKeys_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbKeys_jstatics
    ::f_instance := AbKeys():jinit_AbKeys_0()
   RETURN Self

METHOD initFields_AbKeys() CLASS AbKeys
   AbKeys_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AbKeys_jstatics
        RETURN AbKeys_jcls():f_instance

    
METHOD jinit_AbKeys_0() CLASS AbKeys
   ::JObject:jinit_JObject_0()
   ::initFields_AbKeys()
   RETURN Self

    
METHOD getKey_2(l_abeClientInformation, l_keyName) CLASS AbKeys
   LOCAL jvrv, jvx := "", jvcN68336, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( ( e"Getting Key: " + l_keyName ), Self, e"getKey" )
            IF ( ( ( ( l_keyName:compareTo_1( e"DirectX 8" ) == 0 ) .OR. ( l_keyName:compareTo_1( e"DirectX" ) == 0 ) ) .OR. ( l_keyName:compareTo_1( e"Low Level" ) == 0 ) ) .OR. ( l_keyName:compareTo_1( e"System Drivers" ) == 0 ) )
                jvrv := e"Temp For Input Library"
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := AbeLicenseInterfaceFactory_jcls():getInstance_0():getLicenseInstance_1( l_abeClientInformation ):getKey_1( l_keyName )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68336
            IF ValType( jvcN68336 ) != "C"
                jvcN68336 := JR_Caught( jvcN68336 )
                IF JR_InstanceOf( jvcN68336, "LicensingException" )
                l_e := jvcN68336
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN68336, "Exception" )
                l_e := jvcN68336
            Self:f_logUtil:put_4( e"Licensing Failure", Self, e"getKey()", l_e )
            Break( JR_Throwable( LicensingException():jinit_LicensingException_1( e"Unknown License Failure" ) ) )
                ELSE
                    Break( jvcN68336 )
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



