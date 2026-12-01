// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseInterfaceSingleton INHERIT JObject
   METHOD initFields_LicenseInterfaceSingleton()
   METHOD jinit_LicenseInterfaceSingleton_0()
ENDCLASS

CREATE CLASS LicenseInterfaceSingleton_jstatics
   VAR f_licenseInterface
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD init_1(l_licenseInterface)
ENDCLASS

FUNCTION LicenseInterfaceSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseInterfaceSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseInterfaceSingleton_jstatics
    ::f_licenseInterface := AbeNoLicense_jcls():getInstance_0()
   RETURN Self

METHOD initFields_LicenseInterfaceSingleton() CLASS LicenseInterfaceSingleton
   LicenseInterfaceSingleton_jcls()
   RETURN Self

METHOD jinit_LicenseInterfaceSingleton_0() CLASS LicenseInterfaceSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseInterfaceSingleton()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseInterfaceSingleton_jstatics
        RETURN LicenseInterfaceSingleton_jcls():f_licenseInterface

    
METHOD init_1(l_licenseInterface) CLASS LicenseInterfaceSingleton_jstatics
        IF ( l_licenseInterface != NIL )
            LicenseInterfaceSingleton_jcls():f_licenseInterface := l_licenseInterface
        ENDIF
    RETURN NIL



