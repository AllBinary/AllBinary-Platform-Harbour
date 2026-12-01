// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS MultiPlayerGameFeatureFactory INHERIT JObject
   MESSAGE initFields_MultiPlayerGameFeatureFactory METHOD jm1()
   MESSAGE jinit_MultiPlayerGameFeatureFactory_0 METHOD jm2()
   METHOD addCommands_1(l_anyType)
ENDCLASS

CREATE CLASS MultiPlayerGameFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MultiPlayerGameFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiPlayerGameFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiPlayerGameFeatureFactory_jstatics
    ::f_instance := MultiPlayerGameFeatureFactory():jinit_MultiPlayerGameFeatureFactory_0()
   RETURN Self

METHOD jm1() CLASS MultiPlayerGameFeatureFactory
   MultiPlayerGameFeatureFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS MultiPlayerGameFeatureFactory_jstatics
        RETURN MultiPlayerGameFeatureFactory_jcls():f_instance

    
METHOD jm2() CLASS MultiPlayerGameFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MultiPlayerGameFeatureFactory()
   RETURN Self

    
METHOD addCommands_1(l_anyType) CLASS MultiPlayerGameFeatureFactory
   LOCAL l_gameCommandsFactory, l_canvas
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        l_canvas := l_anyType
        l_canvas:addCommand_1( l_gameCommandsFactory:f_QUIT_COMMAND )
    RETURN NIL



