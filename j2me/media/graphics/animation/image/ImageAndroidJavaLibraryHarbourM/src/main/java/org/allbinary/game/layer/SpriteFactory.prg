// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SpriteFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_SpriteFactory()
   METHOD jifaces()
   METHOD jinit_SpriteFactory_0()
   METHOD createSprite_3(l_image, l_frameWidth, l_frameHeight)
ENDCLASS

CREATE CLASS SpriteFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SpriteFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteFactory_jstatics
    ::f_instance := SpriteFactory():jinit_SpriteFactory_0()
   RETURN Self

METHOD initFields_SpriteFactory() CLASS SpriteFactory
   SpriteFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS SpriteFactory
   RETURN " SpriteFactoryInterface " + ::JObject:jifaces()

METHOD jinit_SpriteFactory_0() CLASS SpriteFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS SpriteFactory_jstatics
        RETURN SpriteFactory_jcls():f_instance

    
METHOD createSprite_3(l_image, l_frameWidth, l_frameHeight) CLASS SpriteFactory
        RETURN Sprite():jinit_Sprite_5( l_image, l_frameWidth, l_frameHeight, JR_IDiv( l_image:getWidth_0(), l_frameWidth ), JR_IDiv( l_image:getHeight_0(), l_frameHeight ) )



