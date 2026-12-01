// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS LicenseInitInfoUtil INHERIT JObject
   VAR f_INITFILENAME
   VAR f_ABOUT
   VAR f_PRIVACY_POLICY
   VAR f_OFFICIAL_ALLBINARY_SERVICES_SERVER
   METHOD initFields_LicenseInitInfoUtil()
   METHOD setFilePath_1(l_filePath)
   METHOD jinit_LicenseInitInfoUtil_0()
   METHOD write_1(l_initData)
   METHOD read_0()
   METHOD readAgain_1(l_initializeCounter)
ENDCLASS

CREATE CLASS LicenseInitInfoUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseInitInfoUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseInitInfoUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseInitInfoUtil_jstatics
    ::f_instance := LicenseInitInfoUtil():jinit_LicenseInitInfoUtil_0()
   RETURN Self

METHOD initFields_LicenseInitInfoUtil() CLASS LicenseInitInfoUtil
   LicenseInitInfoUtil_jcls()
    ::f_INITFILENAME := e"licenseinitdata.dat"
    ::f_ABOUT := e"about"
    ::f_PRIVACY_POLICY := e"privacy_policy"
    ::f_OFFICIAL_ALLBINARY_SERVICES_SERVER := e"https://services.allbinary.com/LicServ/serverssl.php"
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseInitInfoUtil_jstatics
        RETURN LicenseInitInfoUtil_jcls():f_instance

    
METHOD setFilePath_1(l_filePath) CLASS LicenseInitInfoUtil
    RETURN NIL

    
METHOD jinit_LicenseInitInfoUtil_0() CLASS LicenseInitInfoUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseInitInfoUtil()
   RETURN Self

    
METHOD write_1(l_initData) CLASS LicenseInitInfoUtil
    RETURN NIL

    
METHOD read_0() CLASS LicenseInitInfoUtil
        RETURN ::readAgain_1( 0 )

    
METHOD readAgain_1(l_initializeCounter) CLASS LicenseInitInfoUtil
   LOCAL l_licenseInitInfo
        l_licenseInitInfo := LicenseInitInfo():jinit_LicenseInitInfo_0()
        l_licenseInitInfo:clearServers_0()
        l_licenseInitInfo:addServer_1( Self:f_OFFICIAL_ALLBINARY_SERVICES_SERVER )
        RETURN l_licenseInitInfo



