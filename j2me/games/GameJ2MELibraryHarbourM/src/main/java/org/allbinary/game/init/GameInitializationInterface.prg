// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS GameInitializationInterface INHERIT JObject
   METHOD jinit_GameInitializationInterface_0()
   METHOD init_3(l_abeClientInformation, l_commandListener, l_level)
ENDCLASS

CREATE CLASS GameInitializationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInitializationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInitializationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInitializationInterface_jstatics
   RETURN Self

METHOD jinit_GameInitializationInterface_0() CLASS GameInitializationInterface
   RETURN Self

    
METHOD init_3(l_abeClientInformation, l_commandListener, l_level) CLASS GameInitializationInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL



