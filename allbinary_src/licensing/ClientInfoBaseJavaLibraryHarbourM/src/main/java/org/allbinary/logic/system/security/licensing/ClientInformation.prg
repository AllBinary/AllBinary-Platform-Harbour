// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS ClientInformation INHERIT JObject
   VAR f_operatingSystemInterface
   VAR f_tsUtil
   VAR f_name
   VAR f_shortName
   VAR f_version
   VAR f_specialName
   VAR f_hardSale INIT .F.
   VAR f_licenseId
   VAR f_licenseServers
   METHOD initFields_ClientInformation()
   METHOD jifaces()
   METHOD jinit_ClientInformation_4(l_name, l_version, l_specialName, l_shortName)
   METHOD init_0()
   METHOD getOperatingSystemInterface_0()
   METHOD getName_0()
   METHOD getSpecialName_0()
   METHOD getVersion_0()
   METHOD getLicenseId_0()
   METHOD getLicenseServers_0()
   METHOD getLicenseServer_1(l_index)
   METHOD getNumberOfLicenseServers_0()
   METHOD toHashtable_0()
   METHOD isSameId_1(l_alicenseId)
   METHOD isLargerOrDifferentServerList_1(l_list)
   METHOD setHardSale_1(l_hardSale)
   METHOD isHardSale_0()
   METHOD setOperatingSystemInterface_1(l_operatingSystemInterface)
   METHOD setLicenseId_1(l_licenseId)
   METHOD setLicenseServers_1(l_licenseServers)
   METHOD toShortString_0()
ENDCLASS

CREATE CLASS ClientInformation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ClientInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ClientInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ClientInformation_jstatics
   RETURN Self

METHOD initFields_ClientInformation() CLASS ClientInformation
   ClientInformation_jcls()
    ::f_operatingSystemInterface := NoOperatingSystem_jcls():f_NO_OPERATING_SYSTEM
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_hardSale := .T.
    ::f_licenseId := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_licenseServers := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
   RETURN Self

METHOD jifaces() CLASS ClientInformation
   RETURN " AbeClientInformationInterface " + ::JObject:jifaces()

    
METHOD jinit_ClientInformation_4(l_name, l_version, l_specialName, l_shortName) CLASS ClientInformation
   ::JObject:jinit_JObject_0()
   ::initFields_ClientInformation()
        Self:f_name := l_name
        Self:f_version := l_version
        Self:f_specialName := l_specialName
        Self:f_shortName := StringMaker():jinit_StringMaker_0():append_1( l_shortName ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( l_version ):toString_0()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS ClientInformation
    RETURN NIL

    
METHOD getOperatingSystemInterface_0() CLASS ClientInformation
        RETURN Self:f_operatingSystemInterface

    
METHOD getName_0() CLASS ClientInformation
        RETURN Self:f_name

    
METHOD getSpecialName_0() CLASS ClientInformation
        RETURN Self:f_specialName

    
METHOD getVersion_0() CLASS ClientInformation
        RETURN Self:f_version

    
METHOD getLicenseId_0() CLASS ClientInformation
        RETURN Self:f_licenseId

    
METHOD getLicenseServers_0() CLASS ClientInformation
        RETURN Self:f_licenseServers

    
METHOD getLicenseServer_1(l_index) CLASS ClientInformation
        RETURN Self:f_licenseServers:f_objectArray[ l_index + 1 ]

    
METHOD getNumberOfLicenseServers_0() CLASS ClientInformation
        RETURN Self:f_licenseServers:size_0()

    
METHOD toHashtable_0() CLASS ClientInformation
   LOCAL l_abeClientInformationData, l_genericOperatingSystem, l_clientInfoHashtable, l_hardwareInterface, l_hardwareString
        l_abeClientInformationData := AbeClientInformationData_jcls():getInstance_0()
        l_genericOperatingSystem := ::getOperatingSystemInterface_0()
        l_clientInfoHashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_NAME, Self:f_name )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_VERSION, Self:f_version )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_SPECIALNAME, Self:f_specialName )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_LICENSEID, ::getLicenseId_0() )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_OSNAME, l_genericOperatingSystem:getName_0() )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_OSARCH, l_genericOperatingSystem:getArch_0() )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_OSVERSION, l_genericOperatingSystem:getVersion_0() )
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_OS, l_genericOperatingSystem:toString_0() )
        l_hardwareInterface := SystemHardwareFactory_jcls():getInstance_0():getInstance_1( l_genericOperatingSystem )
        l_hardwareString := l_hardwareInterface:toString_0()
        l_clientInfoHashtable:put_2( l_abeClientInformationData:f_HARDWARE, l_hardwareString )
        RETURN l_clientInfoHashtable

    
METHOD isSameId_1(l_alicenseId) CLASS ClientInformation
        IF ( Self:f_tsUtil:compareTo_2( ::getLicenseId_0(), l_alicenseId ) == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isLargerOrDifferentServerList_1(l_list) CLASS ClientInformation
   LOCAL l_size, l_currentSize, l_index, jvforN89916, l_newServerName, l_index2, jvforN89998, l_nextOldServerName
        l_size := JR_I32( l_list:size_0() - 1 )
        l_currentSize := JR_I32( Self:f_licenseServers:size_0() - 1 )
        IF ( l_size > l_currentSize )
            RETURN .T.
        ENDIF
        l_index := l_size
        jvforN89916 := .T.
        DO WHILE IIF( jvforN89916, ( jvforN89916 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_newServerName := l_list:f_objectArray[ l_index + 1 ]
            l_index2 := l_currentSize
            jvforN89998 := .T.
            DO WHILE IIF( jvforN89998, ( jvforN89998 := .F., .T. ), ( l_index2--, .T. ) ) .AND. ( ( l_index2 >= 0 ) )
                l_nextOldServerName := Self:f_licenseServers:f_objectArray[ l_index + 1 ]
                IF ( Self:f_tsUtil:compareTo_2( l_newServerName, l_nextOldServerName ) != 0 )
                    RETURN .T.
                ENDIF
            ENDDO
        ENDDO
        RETURN .F.

    
METHOD setHardSale_1(l_hardSale) CLASS ClientInformation
        Self:f_hardSale := l_hardSale
    RETURN NIL

    
METHOD isHardSale_0() CLASS ClientInformation
        RETURN Self:f_hardSale

    
METHOD setOperatingSystemInterface_1(l_operatingSystemInterface) CLASS ClientInformation
        Self:f_operatingSystemInterface := l_operatingSystemInterface
    RETURN NIL

    
METHOD setLicenseId_1(l_licenseId) CLASS ClientInformation
        Self:f_licenseId := l_licenseId
    RETURN NIL

    
METHOD setLicenseServers_1(l_licenseServers) CLASS ClientInformation
        Self:f_licenseServers := l_licenseServers
    RETURN NIL

    
METHOD toShortString_0() CLASS ClientInformation
        RETURN Self:f_shortName



