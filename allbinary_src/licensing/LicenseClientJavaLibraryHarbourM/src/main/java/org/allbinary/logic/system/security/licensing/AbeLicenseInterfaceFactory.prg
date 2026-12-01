// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeLicenseInterfaceFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_time INIT 0
   VAR f_check INIT .F.
   VAR f_checkPeriod INIT 0
   VAR f_abeLicenseInterface
   MESSAGE initFields_AbeLicenseInterfaceFactory METHOD jm1()
   METHOD jinit_AbeLicenseInterfaceFactory_0()
   METHOD getLicenseInstance_1(l_abeClientInformation)
   METHOD get_1(l_abeClientInformation)
   METHOD isTimeToGetKey_0()
   METHOD setCheck_1(l_check)
   METHOD isCheck_0()
ENDCLASS

CREATE CLASS AbeLicenseInterfaceFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbeLicenseInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeLicenseInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeLicenseInterfaceFactory_jstatics
    ::f_SINGLETON := AbeLicenseInterfaceFactory():jinit_AbeLicenseInterfaceFactory_0()
   RETURN Self

METHOD jm1() CLASS AbeLicenseInterfaceFactory
   AbeLicenseInterfaceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_time := 0
    ::f_check := .F.
    ::f_checkPeriod := 36000000
    ::f_abeLicenseInterface := NIL
   RETURN Self

    
METHOD getInstance_0() CLASS AbeLicenseInterfaceFactory_jstatics
        RETURN AbeLicenseInterfaceFactory_jcls():f_SINGLETON

    
METHOD jinit_AbeLicenseInterfaceFactory_0() CLASS AbeLicenseInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AbeLicenseInterfaceFactory()
   RETURN Self

    
METHOD getLicenseInstance_1(l_abeClientInformation) CLASS AbeLicenseInterfaceFactory
        IF ::isTimeToGetKey_0()
            RETURN ::get_1( l_abeClientInformation )
        ELSE
            RETURN Self:f_abeLicenseInterface
        ENDIF
    RETURN NIL

    
METHOD get_1(l_abeClientInformation) CLASS AbeLicenseInterfaceFactory
   LOCAL l_licenseClient, jvrv, jvx := "", jvcN69325, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Getting Keys", Self, Self:f_commonStrings:f_GET )
            Self:f_abeLicenseInterface := AbeNoLicense_jcls():getInstance_0()
            l_licenseClient := AbeLicenseClient():jinit_AbeLicenseClient_0()
            Self:f_abeLicenseInterface := l_licenseClient:get_1( l_abeClientInformation )
            IF ( Self:f_abeLicenseInterface != NIL )
                Self:f_logUtil:putF_3( ( e"Default Key: " + Self:f_abeLicenseInterface:getKey_1( AbeClientInformationData_jcls():getInstance_0():f_KEY ) ), Self, Self:f_commonStrings:f_GET )
            ENDIF
            jvrv := Self:f_abeLicenseInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69325
            IF ValType( jvcN69325 ) != "C"
                jvcN69325 := JR_Caught( jvcN69325 )
                IF JR_InstanceOf( jvcN69325, "IOException" )
                l_e := jvcN69325
            Self:f_logUtil:put_4( e"Licensing IO Error", Self, Self:f_commonStrings:f_GET, l_e )
            Break( JR_Throwable( LicensingException():jinit_LicensingException_1( e"License Server Connection Error" ) ) )
                ELSEIF JR_InstanceOf( jvcN69325, "Exception" )
                l_e := jvcN69325
            Self:f_logUtil:put_4( e"Licensing Failure", Self, Self:f_commonStrings:f_GET, l_e )
            Break( JR_Throwable( LicensingException():jinit_LicensingException_1( ( e"Unknown License Failure: " + JR_GetClass( Self ):getName_0() ) ) ) )
                ELSE
                    Break( jvcN69325 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isTimeToGetKey_0() CLASS AbeLicenseInterfaceFactory
   LOCAL l_calendar, l_currentTime
        l_calendar := Calendar_jcls():getInstance_0()
        l_currentTime := l_calendar:getTimeInMillis_0()
        IF ( ( ( ( ( Self:f_abeLicenseInterface == NIL ) .OR. ( JR_Eq( Self:f_abeLicenseInterface, AbeNoLicense_jcls():getInstance_0() ) ) ) .OR. ( ! Self:f_abeLicenseInterface:hasKey_0() ) ) .OR. ::isCheck_0() ) .OR. ( JR_I64( l_currentTime - ::f_checkPeriod ) > ::f_time ) )
            Self:f_abeLicenseInterface := NIL
            Self:f_time := l_currentTime
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD setCheck_1(l_check) CLASS AbeLicenseInterfaceFactory
        Self:f_check := l_check
    RETURN NIL

    
METHOD isCheck_0() CLASS AbeLicenseInterfaceFactory
        RETURN Self:f_check



