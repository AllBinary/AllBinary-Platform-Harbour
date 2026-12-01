// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS LicenseInitInfo INHERIT JObject
   VAR f_id
   VAR f_serverVector
   METHOD initFields_LicenseInitInfo()
   METHOD jinit_LicenseInitInfo_0()
   METHOD getLicenseId_0()
   METHOD getServer_1(l_index)
   METHOD getNumberOfServers_0()
   METHOD setLicenseId_1(l_value)
   METHOD clearServers_0()
   METHOD setServer_2(l_value, l_index)
   METHOD addServer_1(l_value)
   METHOD getServerList_0()
   METHOD setServerList_1(l_servers)
ENDCLASS

CREATE CLASS LicenseInitInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseInitInfo_jstatics
   RETURN Self

METHOD initFields_LicenseInitInfo() CLASS LicenseInitInfo
   LicenseInitInfo_jcls()
    ::f_id := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_serverVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_LicenseInitInfo_0() CLASS LicenseInitInfo
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseInitInfo()
   RETURN Self

    
METHOD getLicenseId_0() CLASS LicenseInitInfo
        RETURN Self:f_id

    
METHOD getServer_1(l_index) CLASS LicenseInitInfo
        RETURN Self:f_serverVector:f_objectArray[ l_index + 1 ]

    
METHOD getNumberOfServers_0() CLASS LicenseInitInfo
        RETURN Self:f_serverVector:size_0()

    
METHOD setLicenseId_1(l_value) CLASS LicenseInitInfo
        Self:f_id := l_value
    RETURN NIL

    
METHOD clearServers_0() CLASS LicenseInitInfo
        Self:f_serverVector := BasicArrayListD():jinit_BasicArrayListD_0()
    RETURN NIL

    
METHOD setServer_2(l_value, l_index) CLASS LicenseInitInfo
        Self:f_serverVector:addAt_2( l_index, l_value )
    RETURN NIL

    
METHOD addServer_1(l_value) CLASS LicenseInitInfo
        Self:f_serverVector:add_1( l_value )
    RETURN NIL

    
METHOD getServerList_0() CLASS LicenseInitInfo
        RETURN Self:f_serverVector

    
METHOD setServerList_1(l_servers) CLASS LicenseInitInfo
        IF ( JR_Eq( DebugFactory_jcls():getInstance_0(), NoDebug_jcls():getInstance_0() ) )
            Self:f_serverVector := l_servers
        ENDIF
    RETURN NIL



