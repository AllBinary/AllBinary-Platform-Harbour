// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS LicensedDemoSetupFactory INHERIT JObject
   METHOD initFields_LicensedDemoSetupFactory()
   METHOD jinit_LicensedDemoSetupFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS LicensedDemoSetupFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicensedDemoSetupFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicensedDemoSetupFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicensedDemoSetupFactory_jstatics
   RETURN Self

METHOD initFields_LicensedDemoSetupFactory() CLASS LicensedDemoSetupFactory
   LicensedDemoSetupFactory_jcls()
   RETURN Self

METHOD jinit_LicensedDemoSetupFactory_0() CLASS LicensedDemoSetupFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LicensedDemoSetupFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LicensedDemoSetupFactory
        RETURN DemoSetup():jinit_DemoSetup_0()



