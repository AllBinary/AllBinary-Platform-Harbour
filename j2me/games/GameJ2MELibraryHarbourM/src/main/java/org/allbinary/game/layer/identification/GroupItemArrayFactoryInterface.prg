// Generated Code Do Not Modify
// package org.allbinary.game.layer.identification
#include "hbclass.ch"

CREATE CLASS GroupItemArrayFactoryInterface INHERIT JObject
   MESSAGE jinit_GroupItemArrayFactoryInterface_0 METHOD jm1()
   METHOD getInstance_1(l_groupInterface)
ENDCLASS

CREATE CLASS GroupItemArrayFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GroupItemArrayFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupItemArrayFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupItemArrayFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GroupItemArrayFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_groupInterface) CLASS GroupItemArrayFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



