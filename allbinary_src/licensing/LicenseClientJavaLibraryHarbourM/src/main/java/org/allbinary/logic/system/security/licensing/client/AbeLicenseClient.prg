// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing.client
#include "hbclass.ch"

CREATE CLASS AbeLicenseClient INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_MINSERVERS INIT 0
   METHOD initFields_AbeLicenseClient()
   METHOD jinit_AbeLicenseClient_0()
   METHOD get_1(l_abeClientInformation)
ENDCLASS

CREATE CLASS AbeLicenseClient_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbeLicenseClient_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeLicenseClient_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeLicenseClient_jstatics
   RETURN Self

METHOD initFields_AbeLicenseClient() CLASS AbeLicenseClient
   AbeLicenseClient_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_MINSERVERS := 3
   RETURN Self

    
METHOD jinit_AbeLicenseClient_0() CLASS AbeLicenseClient
   ::JObject:jinit_JObject_0()
   ::initFields_AbeLicenseClient()
   RETURN Self

    
METHOD get_1(l_abeClientInformation) CLASS AbeLicenseClient
   LOCAL l_xmlRpcAbeLicenseClient, l_abeLicenseInterface, l_licenseId, l_servers, l_isNewLicenseId, l_isBetterServerList, l_stringValidationUtil, l_initInfo, jvrv, jvx := "", jvcN69356, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_GET )
            l_xmlRpcAbeLicenseClient := XmlRpcAbeLicenseRetrievalClient():jinit_XmlRpcAbeLicenseRetrievalClient_1( l_abeClientInformation )
            l_abeLicenseInterface := l_xmlRpcAbeLicenseClient:get_1( NIL )
            l_licenseId := l_abeLicenseInterface:getLicenseId_0()
            l_servers := l_abeLicenseInterface:getServers_0()
            l_isNewLicenseId := .F.
            l_isBetterServerList := .F.
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( l_stringValidationUtil:isEmpty_1( l_abeClientInformation:getLicenseId_0() ) .AND. ( ! l_abeClientInformation:isSameId_1( l_licenseId ) ) )
                l_isNewLicenseId := .T.
            ENDIF
            IF ( ( l_servers:size_0() >= Self:f_MINSERVERS ) .AND. l_abeClientInformation:isLargerOrDifferentServerList_1( l_servers ) )
                l_isBetterServerList := .T.
            ENDIF
            IF ( l_isBetterServerList .OR. l_isNewLicenseId )
                l_initInfo := LicenseInitInfoUtil_jcls():getInstance_0():read_0()
                l_initInfo:setLicenseId_1( l_licenseId )
                l_initInfo:setServerList_1( l_servers )
                LicenseInitInfoUtil_jcls():getInstance_0():write_1( l_initInfo )
                l_abeClientInformation:init_0()
            ENDIF
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_GET )
            jvrv := l_abeLicenseInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69356
            IF ValType( jvcN69356 ) != "C"
                jvcN69356 := JR_Caught( jvcN69356 )
                IF JR_InstanceOf( jvcN69356, "Exception" )
                l_e := jvcN69356
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69356 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



