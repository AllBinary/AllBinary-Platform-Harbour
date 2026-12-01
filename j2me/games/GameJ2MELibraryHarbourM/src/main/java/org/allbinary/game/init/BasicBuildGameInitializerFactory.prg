// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS BasicBuildGameInitializerFactory INHERIT JObject
   MESSAGE initFields_BasicBuildGameInitializerFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicBuildGameInitializerFactory_0 METHOD jm2()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS BasicBuildGameInitializerFactory_jstatics
   VAR f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION BasicBuildGameInitializerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicBuildGameInitializerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicBuildGameInitializerFactory_jstatics
    ::f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY := BasicBuildGameInitializerFactory():jinit_BasicBuildGameInitializerFactory_0()
   RETURN Self

METHOD jm1() CLASS BasicBuildGameInitializerFactory
   BasicBuildGameInitializerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicBuildGameInitializerFactory
   RETURN " GameInitializationInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS BasicBuildGameInitializerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicBuildGameInitializerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicBuildGameInitializerFactory
        RETURN BaseGameInitialization_jcls():f_NULL_BASE_GAME_INITIALIZATION



