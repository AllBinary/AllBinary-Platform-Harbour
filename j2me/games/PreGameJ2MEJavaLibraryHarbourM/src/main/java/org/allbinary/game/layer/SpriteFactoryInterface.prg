// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SpriteFactoryInterface INHERIT JObject
   METHOD jinit_SpriteFactoryInterface_0()
   METHOD createSprite_3(l_image, l_frameWidth, l_frameHeight)
ENDCLASS

CREATE CLASS SpriteFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteFactoryInterface_jstatics
   RETURN Self

METHOD jinit_SpriteFactoryInterface_0() CLASS SpriteFactoryInterface
   RETURN Self

    
METHOD createSprite_3(l_image, l_frameWidth, l_frameHeight) CLASS SpriteFactoryInterface
   Break( JR_AbstractMethod( "createSprite" ) )
   RETURN NIL



