// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeNoLicense INHERIT JObject
   VAR f_serverVector
   METHOD initFields_AbeNoLicense()
   METHOD jifaces()
   METHOD jinit_AbeNoLicense_0()
   METHOD hasKey_0()
   METHOD getKey_1(l_keyName)
   METHOD getLicenseId_0()
   METHOD getSpecial_0()
   METHOD getServers_0()
   METHOD isValid_0()
   METHOD getLicenseType_0()
ENDCLASS

CREATE CLASS AbeNoLicense_jstatics
   VAR f_abeNoLicense
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbeNoLicense_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeNoLicense_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeNoLicense_jstatics
    ::f_abeNoLicense := AbeNoLicense():jinit_AbeNoLicense_0()
   RETURN Self

METHOD initFields_AbeNoLicense() CLASS AbeNoLicense
   AbeNoLicense_jcls()
    ::f_serverVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS AbeNoLicense
   RETURN " AbeLicenseInterface " + ::JObject:jifaces()

    
METHOD jinit_AbeNoLicense_0() CLASS AbeNoLicense
   ::JObject:jinit_JObject_0()
   ::initFields_AbeNoLicense()
   RETURN Self

    
METHOD getInstance_0() CLASS AbeNoLicense_jstatics
        RETURN AbeNoLicense_jcls():f_abeNoLicense

    
METHOD hasKey_0() CLASS AbeNoLicense
        RETURN .F.

    
METHOD getKey_1(l_keyName) CLASS AbeNoLicense
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getLicenseId_0() CLASS AbeNoLicense
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getSpecial_0() CLASS AbeNoLicense
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getServers_0() CLASS AbeNoLicense
        RETURN Self:f_serverVector

    
METHOD isValid_0() CLASS AbeNoLicense
        RETURN .F.

    
METHOD getLicenseType_0() CLASS AbeNoLicense
        RETURN LicenseTypeFactory_jcls():getInstance_0():f_UNKNOWN



