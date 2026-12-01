// Generated Code Do Not Modify
// package org.allbinary.game.init
#include "hbclass.ch"

CREATE CLASS GameInitializationInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_GameInitializationInterfac_1dee24509d METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS GameInitializationInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInitializationInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInitializationInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInitializationInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GameInitializationInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS GameInitializationInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



