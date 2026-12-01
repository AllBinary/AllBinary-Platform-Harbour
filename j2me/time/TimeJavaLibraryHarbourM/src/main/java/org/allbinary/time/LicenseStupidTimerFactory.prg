// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS LicenseStupidTimerFactory INHERIT JObject
   METHOD initFields_LicenseStupidTimerFactory()
   METHOD jinit_LicenseStupidTimerFactory_0()
ENDCLASS

CREATE CLASS LicenseStupidTimerFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseStupidTimerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseStupidTimerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseStupidTimerFactory_jstatics
    ::f_instance := StupidTimer():jinit_StupidTimer_0()
   RETURN Self

METHOD initFields_LicenseStupidTimerFactory() CLASS LicenseStupidTimerFactory
   LicenseStupidTimerFactory_jcls()
   RETURN Self

METHOD jinit_LicenseStupidTimerFactory_0() CLASS LicenseStupidTimerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseStupidTimerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseStupidTimerFactory_jstatics
        RETURN LicenseStupidTimerFactory_jcls():f_instance



