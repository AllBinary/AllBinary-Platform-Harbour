// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS SpriteIndexedAnimation INHERIT IndexedAnimation
   VAR f_sprite
   VAR f_image
   VAR f_basicColorArray
   METHOD initFields_SpriteIndexedAnimation()
   METHOD jifaces()
   METHOD jinit_SpriteIndexedAnimation_4(l_sprite, l_image, l_basicColorArray, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD paintFrame_4(l_graphics, l_frame, l_x, l_y)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paint_1(l_graphics)
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD getSize_0()
   METHOD setFrame_1(l_frame)
   METHOD getFrame_0()
   METHOD isLastFrame_0()
   METHOD getLastFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD close_0()
   METHOD finalize_0()
ENDCLASS

CREATE CLASS SpriteIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteIndexedAnimation_jstatics
   RETURN Self

METHOD initFields_SpriteIndexedAnimation() CLASS SpriteIndexedAnimation
   SpriteIndexedAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteIndexedAnimation
   RETURN " ColorCompositeInterface " + ::IndexedAnimation:jifaces()

    
METHOD jinit_SpriteIndexedAnimation_4(l_sprite, l_image, l_basicColorArray, l_animationBehavior) CLASS SpriteIndexedAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_SpriteIndexedAnimation()
        Self:f_sprite := l_sprite
        Self:f_image := l_image
        Self:f_basicColorArray := l_basicColorArray
        IF ( ( Len( Self:f_basicColorArray ) != 0 ) .AND. ( ::getSize_0() != Len( Self:f_basicColorArray ) ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_TOTAL_LABEL ):appendint_1( ::getSize_0() ):append_1( e"!=" ):appendint_1( Len( Self:f_basicColorArray ) ):toString_0() ) ) )
        ENDIF
   RETURN Self

    
METHOD getAnimationSize_0() CLASS SpriteIndexedAnimation
        RETURN ::getSize_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS SpriteIndexedAnimation
   LOCAL l_index, jvforN73768
        l_index := 0
        jvforN73768 := .T.
        DO WHILE IIF( jvforN73768, ( jvforN73768 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_basicColorArray ) ) )
            IF ( JR_Eq( l_basicColor, Self:f_basicColorArray[ l_index + 1 ] ) )
                ::setFrame_1( l_index )
                EXIT
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS SpriteIndexedAnimation
        IF ( Len( Self:f_basicColorArray ) < ::getFrame_0() )
            RETURN Self:f_basicColorArray[ ::getFrame_0() + 1 ]
        ELSE
            RETURN BasicColorFactory_jcls():getInstance_0():f_WHITE
        ENDIF
    RETURN NIL

    
METHOD paintFrame_4(l_graphics, l_frame, l_x, l_y) CLASS SpriteIndexedAnimation
        ::setFrame_1( l_frame )
        Self:f_sprite:setPosition_2( l_x, l_y )
        Self:f_sprite:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS SpriteIndexedAnimation
        Self:f_sprite:setPosition_2( l_x, l_y )
        Self:f_sprite:paint_1( l_graphics )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS SpriteIndexedAnimation
        Self:f_sprite:paint_1( l_graphics )
    RETURN NIL

    
METHOD nextFrame_0() CLASS SpriteIndexedAnimation
        Self:f_sprite:nextFrame_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS SpriteIndexedAnimation
        Self:f_sprite:prevFrame_0()
    RETURN NIL

    
METHOD getSize_0() CLASS SpriteIndexedAnimation
        RETURN Self:f_sprite:getRawFrameCount_0()

    
METHOD setFrame_1(l_frame) CLASS SpriteIndexedAnimation
        Self:f_sprite:setFrame_1( l_frame )
    RETURN NIL

    
METHOD getFrame_0() CLASS SpriteIndexedAnimation
        RETURN Self:f_sprite:getFrame_0()

    
METHOD isLastFrame_0() CLASS SpriteIndexedAnimation
        IF ( JR_Eq( Self:f_sprite:getFrame_0(), JR_I32( ::getSize_0() - 1 ) ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getLastFrame_0() CLASS SpriteIndexedAnimation
        RETURN ::getSize_0()

    
METHOD setSequence_1(l_sequence) CLASS SpriteIndexedAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS SpriteIndexedAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD close_0() CLASS SpriteIndexedAnimation
    RETURN NIL

    
METHOD finalize_0() CLASS SpriteIndexedAnimation
    RETURN NIL



