// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS SpecialDemoGameMidlet INHERIT DemoGameMidlet
   METHOD initFields_SpecialDemoGameMidlet()
   METHOD jinit_SpecialDemoGameMidlet_4(l_clientInformationFactory, l_licenseLoadingType, l_demoSetupFactory, l_licenseCheckRunnableFactory)
   METHOD initView_0()
   METHOD preInit_0()
ENDCLASS

CREATE CLASS SpecialDemoGameMidlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialDemoGameMidlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialDemoGameMidlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialDemoGameMidlet_jstatics
   RETURN Self

METHOD initFields_SpecialDemoGameMidlet() CLASS SpecialDemoGameMidlet
   SpecialDemoGameMidlet_jcls()
   RETURN Self

    
METHOD jinit_SpecialDemoGameMidlet_4(l_clientInformationFactory, l_licenseLoadingType, l_demoSetupFactory, l_licenseCheckRunnableFactory) CLASS SpecialDemoGameMidlet
        ::DemoGameMidlet:jinit_DemoGameMidlet_1( l_clientInformationFactory )
        ::initFields_SpecialDemoGameMidlet()
   RETURN Self

    
METHOD initView_0() CLASS SpecialDemoGameMidlet
    RETURN NIL

    
METHOD preInit_0() CLASS SpecialDemoGameMidlet
        LicenseServerInitFileUtil():jinit_LicenseServerInitFileUtil_0():init_0()
    RETURN NIL



