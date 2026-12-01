// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureControlledInterface INHERIT JObject
   MESSAGE jinit_GameFeatureControlledInterface_0 METHOD jm1()
   METHOD init_1(l_level)
   METHOD isFeature_0()
   METHOD isLoadingLevel_1(l_level)
ENDCLASS

CREATE CLASS GameFeatureControlledInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFeatureControlledInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureControlledInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureControlledInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GameFeatureControlledInterface
   RETURN Self

    
METHOD init_1(l_level) CLASS GameFeatureControlledInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL

    
METHOD isFeature_0() CLASS GameFeatureControlledInterface
   Break( JR_AbstractMethod( "isFeature" ) )
   RETURN NIL

    
METHOD isLoadingLevel_1(l_level) CLASS GameFeatureControlledInterface
   Break( JR_AbstractMethod( "isLoadingLevel" ) )
   RETURN NIL



