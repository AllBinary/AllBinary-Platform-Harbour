// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AllBinaryAndroidGameInitializationUtil INHERIT JObject
   MESSAGE initFields_AllBinaryAndroidGameI_1ddd34c3b2 METHOD jm1()
   MESSAGE jinit_AllBinaryAndroidGameInitia_2d56ec249c METHOD jm2()
ENDCLASS

CREATE CLASS AllBinaryAndroidGameInitializationUtil_jstatics
   METHOD jclinit()
   METHOD init_0()
ENDCLASS

FUNCTION AllBinaryAndroidGameInitializationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryAndroidGameInitializationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryAndroidGameInitializationUtil_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryAndroidGameInitializationUtil
   AllBinaryAndroidGameInitializationUtil_jcls()
   RETURN Self

METHOD jm2() CLASS AllBinaryAndroidGameInitializationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryAndroidGameI_1ddd34c3b2()
   RETURN Self

    
METHOD init_0() CLASS AllBinaryAndroidGameInitializationUtil_jstatics
   LOCAL l_resourceUtil, l_androidResources, l_licenseInitInfoUtil
        l_resourceUtil := ResourceUtil_jcls():getInstance_0()
        l_androidResources := AndroidResources_jcls():getInstance_0()
        l_licenseInitInfoUtil := LicenseInitInfoUtil_jcls():getInstance_0()
        l_resourceUtil:addResource_2( l_licenseInitInfoUtil:f_INITFILENAME, Integer_jcls():valueOf_1( l_androidResources:f_raw:f_licenseinitdata ) )
        l_resourceUtil:addResource_2( PartnerIdentifierFileUtil_jcls():getInstance_0():f_FILE_NAME, Integer_jcls():valueOf_1( l_androidResources:f_raw:f_partner ) )
        l_resourceUtil:addResource_2( l_licenseInitInfoUtil:f_ABOUT, Integer_jcls():valueOf_1( l_androidResources:f_raw:f_about ) )
    RETURN NIL



