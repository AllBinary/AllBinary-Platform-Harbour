// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS LicenseCheckRunnableFactory INHERIT JObject
   MESSAGE initFields_LicenseCheckRunnableFactory METHOD jm1()
   METHOD jinit_LicenseCheckRunnableFactory_0()
   METHOD getInstance_1(l_specialDemoGameMidlet)
ENDCLASS

CREATE CLASS LicenseCheckRunnableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseCheckRunnableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseCheckRunnableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseCheckRunnableFactory_jstatics
   RETURN Self

METHOD jm1() CLASS LicenseCheckRunnableFactory
   LicenseCheckRunnableFactory_jcls()
   RETURN Self

METHOD jinit_LicenseCheckRunnableFactory_0() CLASS LicenseCheckRunnableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseCheckRunnableFactory()
   RETURN Self

    
METHOD getInstance_1(l_specialDemoGameMidlet) CLASS LicenseCheckRunnableFactory
        RETURN NullABRunnable_jcls():getInstance_0()



