// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS AppNameLicensingAdConfiguration INHERIT AdConfiguration
   MESSAGE initFields_AppNameLicensingAdConfiguration METHOD jm1()
   MESSAGE jinit_AppNameLicensingAdConfiguration_0 METHOD jm2()
ENDCLASS

CREATE CLASS AppNameLicensingAdConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AppNameLicensingAdConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AppNameLicensingAdConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AppNameLicensingAdConfiguration_jstatics
   RETURN Self

METHOD jm1() CLASS AppNameLicensingAdConfiguration
   AppNameLicensingAdConfiguration_jcls()
   RETURN Self

    
METHOD jm2() CLASS AppNameLicensingAdConfiguration
        ::AdConfiguration:jinit_AdConfiguration_1( { StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING } )
        ::initFields_AppNameLicensingAdConfiguration()
   RETURN Self



