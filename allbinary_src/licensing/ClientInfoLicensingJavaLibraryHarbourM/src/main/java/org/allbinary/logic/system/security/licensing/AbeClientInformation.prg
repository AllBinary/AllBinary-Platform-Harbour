// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeClientInformation INHERIT ClientInformation
   VAR f_logUtil
   METHOD initFields_AbeClientInformation()
   METHOD jinit_AbeClientInformation_4(l_name, l_version, l_specialName, l_shortName)
   METHOD init_0()
ENDCLASS

CREATE CLASS AbeClientInformation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbeClientInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeClientInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeClientInformation_jstatics
   RETURN Self

METHOD initFields_AbeClientInformation() CLASS AbeClientInformation
   AbeClientInformation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AbeClientInformation_4(l_name, l_version, l_specialName, l_shortName) CLASS AbeClientInformation
        ::ClientInformation:jinit_ClientInformation_4( l_name, l_version, l_specialName, l_shortName )
        ::initFields_AbeClientInformation()
   RETURN Self

    
METHOD init_0() CLASS AbeClientInformation
   LOCAL l_licenseInitInfo, l_stringValidationUtil, l_NONE, l_commonStrings, jvcN69040, l_e, l_logUtil
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setOperatingSystemInterface_1( OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0() )
            l_licenseInitInfo := LicenseInitInfoUtil_jcls():getInstance_0():read_0()
            ::setLicenseId_1( l_licenseInitInfo:getLicenseId_0() )
            ::setLicenseServers_1( l_licenseInitInfo:getServerList_0() )
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF l_stringValidationUtil:isEmpty_1( ::getLicenseId_0() )
                l_NONE := e"No License Id"
                ::setLicenseId_1( l_NONE )
            ENDIF
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Special Name: " ):append_1( ::getSpecialName_0() ):toString_0(), Self, l_commonStrings:f_CONSTRUCTOR )
        RECOVER USING jvcN69040
            IF ValType( jvcN69040 ) != "C"
                jvcN69040 := JR_Caught( jvcN69040 )
                IF JR_InstanceOf( jvcN69040, "Exception" )
                l_e := jvcN69040
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN69040 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



