// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialGameInputInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_SpecialGameInputInterface_0()
   METHOD up_0()
   METHOD down_0()
   METHOD right_0()
   METHOD left_0()
   METHOD strafeLeft_0()
   METHOD strafeRight_0()
   METHOD fire_2(l_layerManager, l_gameKeyEvent)
   METHOD special1_2(l_layerManager, l_gameKeyEvent)
   METHOD special2_2(l_layerManager, l_gameKeyEvent)
   METHOD special3_2(l_layerManager, l_gameKeyEvent)
   METHOD special4_2(l_layerManager, l_gameKeyEvent)
   METHOD special5_2(l_layerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialGameInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialGameInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialGameInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialGameInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS SpecialGameInputInterface
   RETURN " PaintableInterface " + ::JObject:jifaces()

METHOD jinit_SpecialGameInputInterface_0() CLASS SpecialGameInputInterface
   RETURN Self

    
METHOD up_0() CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "up" ) )
   RETURN NIL

    
METHOD down_0() CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "down" ) )
   RETURN NIL

    
METHOD right_0() CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "right" ) )
   RETURN NIL

    
METHOD left_0() CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "left" ) )
   RETURN NIL

    
METHOD strafeLeft_0() CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "strafeLeft" ) )
   RETURN NIL

    
METHOD strafeRight_0() CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "strafeRight" ) )
   RETURN NIL

    
METHOD fire_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "fire" ) )
   RETURN NIL

    
METHOD special1_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "special1" ) )
   RETURN NIL

    
METHOD special2_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "special2" ) )
   RETURN NIL

    
METHOD special3_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "special3" ) )
   RETURN NIL

    
METHOD special4_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "special4" ) )
   RETURN NIL

    
METHOD special5_2(l_layerManager, l_gameKeyEvent) CLASS SpecialGameInputInterface
   Break( JR_AbstractMethod( "special5" ) )
   RETURN NIL



