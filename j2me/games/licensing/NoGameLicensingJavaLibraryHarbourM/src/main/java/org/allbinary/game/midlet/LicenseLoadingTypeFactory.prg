// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS LicenseLoadingTypeFactory INHERIT JObject
   VAR f_INITIAL_LOADING
   VAR f_GAME_START
   VAR f_LOGIN
   VAR f_OTHER
   METHOD initFields_LicenseLoadingTypeFactory()
   METHOD jinit_LicenseLoadingTypeFactory_0()
ENDCLASS

CREATE CLASS LicenseLoadingTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getIntance_0()
ENDCLASS

FUNCTION LicenseLoadingTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseLoadingTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseLoadingTypeFactory_jstatics
    ::f_instance := LicenseLoadingTypeFactory():jinit_LicenseLoadingTypeFactory_0()
   RETURN Self

METHOD initFields_LicenseLoadingTypeFactory() CLASS LicenseLoadingTypeFactory
   LicenseLoadingTypeFactory_jcls()
    ::f_INITIAL_LOADING := LicenseLoadingType():jinit_LicenseLoadingType_1( e"Initial Loading" )
    ::f_GAME_START := LicenseLoadingType():jinit_LicenseLoadingType_1( e"Game Start" )
    ::f_LOGIN := LicenseLoadingType():jinit_LicenseLoadingType_1( e"Login" )
    ::f_OTHER := LicenseLoadingType():jinit_LicenseLoadingType_1( e"Other/Usually The First Non Demo Level" )
   RETURN Self

METHOD jinit_LicenseLoadingTypeFactory_0() CLASS LicenseLoadingTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseLoadingTypeFactory()
   RETURN Self

    
METHOD getIntance_0() CLASS LicenseLoadingTypeFactory_jstatics
        RETURN LicenseLoadingTypeFactory_jcls():f_instance



