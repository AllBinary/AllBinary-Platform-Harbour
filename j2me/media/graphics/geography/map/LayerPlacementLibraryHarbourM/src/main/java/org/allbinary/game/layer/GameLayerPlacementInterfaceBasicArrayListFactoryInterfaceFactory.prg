// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS GameLayerPlacementInterfaceBasic_2235c7df84 INHERIT JObject
   MESSAGE jinit_GameLayerPlacementInterfac_240bd0dc5a METHOD jm1()
   METHOD getInstance_1(l_level)
   METHOD size_0()
ENDCLASS

CREATE CLASS GameLayerPlacementInterfaceBasic_2235c7df84_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameLayerPlacementInterfaceBasic_2235c7df84_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameLayerPlacementInterfaceBasic_2235c7df84_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameLayerPlacementInterfaceBasic_2235c7df84_jstatics
   RETURN Self

METHOD jm1() CLASS GameLayerPlacementInterfaceBasic_2235c7df84
   RETURN Self

    
METHOD getInstance_1(l_level) CLASS GameLayerPlacementInterfaceBasic_2235c7df84
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD size_0() CLASS GameLayerPlacementInterfaceBasic_2235c7df84
   Break( JR_AbstractMethod( "size" ) )
   RETURN NIL



