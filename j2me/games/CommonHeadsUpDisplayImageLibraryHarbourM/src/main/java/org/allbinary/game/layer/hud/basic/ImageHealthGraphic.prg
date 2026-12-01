// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS ImageHealthGraphic INHERIT HealthGraphic
   VAR f_image
   METHOD initFields_ImageHealthGraphic()
   METHOD jinit_ImageHealthGraphic_4(l_animationInterface, l_healthInterface, l_location, l_direction)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS ImageHealthGraphic_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageHealthGraphic_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageHealthGraphic_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageHealthGraphic_jstatics
   RETURN Self

METHOD initFields_ImageHealthGraphic() CLASS ImageHealthGraphic
   ImageHealthGraphic_jcls()
   RETURN Self

    
METHOD jinit_ImageHealthGraphic_4(l_animationInterface, l_healthInterface, l_location, l_direction) CLASS ImageHealthGraphic
   LOCAL l_imageCacheFactory, l_numOfHealth, jvforN71183, jvforN71341, l_index, jvforN71349
        ::HealthGraphic:jinit_HealthGraphic_4( l_animationInterface, l_healthInterface, l_location, l_direction )
        ::initFields_ImageHealthGraphic()
        Self:f_image := JR_NewArray( Self:f_healthInterface:getMaxHealth_0(), NIL )
        l_imageCacheFactory := ImageCacheFactory_jcls():getInstance_0()
        l_numOfHealth := 0
        jvforN71183 := .T.
        DO WHILE IIF( jvforN71183, ( jvforN71183 := .F., .T. ), ( l_numOfHealth++, .T. ) ) .AND. ( ( l_numOfHealth <= ::f_max ) )
            Self:f_image[ l_numOfHealth + 1 ] := l_imageCacheFactory:get_3( Self, JR_I32( l_numOfHealth + JR_I32( 1 * 10 ) ), 10 )
        ENDDO
        l_numOfHealth := 0
        jvforN71341 := .T.
        DO WHILE IIF( jvforN71341, ( jvforN71341 := .F., .T. ), ( l_numOfHealth++, .T. ) ) .AND. ( ( l_numOfHealth <= ::f_max ) )
            l_index := 0
            jvforN71349 := .T.
            DO WHILE IIF( jvforN71349, ( jvforN71349 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numOfHealth ) )
                Self:f_animationInterface:paint_3( Self:f_image[ l_numOfHealth + 1 ]:getGraphics_0(), JR_I32( l_numOfHealth * 10 ), 0 )
            ENDDO
        ENDDO
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS ImageHealthGraphic
        l_graphics:drawImage_4( Self:f_image[ ::f_max + 1 ], ::f_x, ::f_y, Anchor_jcls():f_TOP_LEFT )
    RETURN NIL



