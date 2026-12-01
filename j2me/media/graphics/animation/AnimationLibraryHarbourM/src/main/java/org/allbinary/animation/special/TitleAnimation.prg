// Generated Code Do Not Modify
// package org.allbinary.animation.special
#include "hbclass.ch"

CREATE CLASS TitleAnimation INHERIT SpecialAnimation
   VAR f_systemWrapper
   VAR f_deltaX INIT 0.0
   VAR f_deltaY INIT 0.0
   VAR f_deltaZ INIT 0.0
   VAR f_basicColorArray
   VAR f_dxArray
   VAR f_dyArray
   VAR f_widthP INIT 0
   VAR f_animationInterfaceArray
   VAR f_sizeP INIT 0
   VAR f_y INIT 0
   VAR f_lastFrameStartTime INIT 0
   VAR f_displayInfoSingleton
   VAR f_CLEAR_COLOR
   METHOD initFields_TitleAnimation()
   METHOD jinit_TitleAnimation_7(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, l_animationBehavior)
   METHOD nextFrame_0()
   METHOD isComplete_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD getSize_0()
   METHOD getFrame_0()
   METHOD setFrame_1(l_frame)
   METHOD setLastFrame_0()
   METHOD reset_0()
   METHOD previousFrame_0()
   METHOD paintFrameXY_4(l_graphics, l_frame, l_x, l_y)
   METHOD paintXY_3(l_graphics, l_ax, l_ay)
ENDCLASS

CREATE CLASS TitleAnimation_jstatics
   METHOD jclinit()
   METHOD createAnimation_6(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width)
ENDCLASS

FUNCTION TitleAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleAnimation_jstatics
   RETURN Self

METHOD initFields_TitleAnimation() CLASS TitleAnimation
   TitleAnimation_jcls()
    ::f_systemWrapper := ABSystemWrapper_jcls():getInstance_0()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_CLEAR_COLOR := BasicColorFactory_jcls():getInstance_0():f_CLEAR_COLOR
   RETURN Self

    
METHOD createAnimation_6(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width) CLASS TitleAnimation_jstatics
        RETURN TitleAnimation():jinit_TitleAnimation_7( l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, IndexedAnimationBehavior():jinit_IndexedAnimationBehavior_2( 1, 250 ) )

    
METHOD jinit_TitleAnimation_7(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, l_animationBehavior) CLASS TitleAnimation
        ::SpecialAnimation:jinit_SpecialAnimation_1( l_animationBehavior )
        ::initFields_TitleAnimation()
        Self:f_lastFrameStartTime := Self:f_systemWrapper:currentTimeMillis_0()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
        Self:f_sizeP := Len( Self:f_animationInterfaceArray )
        Self:f_basicColorArray := l_basicColorArray
        Self:f_dxArray := l_dxArray
        Self:f_dyArray := l_dyArray
        Self:f_y := l_y
        Self:f_widthP := l_width
        ::reset_0()
   RETURN Self

    
METHOD nextFrame_0() CLASS TitleAnimation
   LOCAL l_currentTime, l_totalTimeElapsed, l_indexedAnimationBehavior
        l_currentTime := Self:f_systemWrapper:currentTimeMillis_0()
        l_totalTimeElapsed := JR_I64( l_currentTime - Self:f_lastFrameStartTime )
        l_indexedAnimationBehavior := ::getAnimationBehavior_0()
        IF ( l_totalTimeElapsed > l_indexedAnimationBehavior:f_frameDelayTime )
            ::previousFrame_0()
            Self:f_lastFrameStartTime := l_currentTime
        ENDIF
        IF ( JR_Eq( Self:f_animationInterfaceArray[ 1 ]:getFrame_0(), 0 ) )
            l_indexedAnimationBehavior:f_loopIndex++
        ENDIF
    RETURN NIL

    
METHOD isComplete_0() CLASS TitleAnimation
   LOCAL l_indexedAnimationBehavior
        l_indexedAnimationBehavior := ::getAnimationBehavior_0()
        IF ( ( ( l_indexedAnimationBehavior:f_loopTotal == JR_I32( - ( 1 ) ) ) .OR. ( l_indexedAnimationBehavior:f_loopIndex < l_indexedAnimationBehavior:f_loopTotal ) ) .OR. ( ::getFrame_0() != 0 ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS TitleAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS TitleAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD getSize_0() CLASS TitleAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getSize_0()

    
METHOD getFrame_0() CLASS TitleAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getFrame_0()

    
METHOD setFrame_1(l_frame) CLASS TitleAnimation
   LOCAL l_index, jvforN71375
        l_index := 0
        jvforN71375 := .T.
        DO WHILE IIF( jvforN71375, ( jvforN71375 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_sizeP ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:setFrame_1( l_frame )
        ENDDO
    RETURN NIL

    
METHOD setLastFrame_0() CLASS TitleAnimation
        ::setFrame_1( JR_I32( ::getSize_0() - 1 ) )
    RETURN NIL

    
METHOD reset_0() CLASS TitleAnimation
   LOCAL l_indexedAnimationBehavior
        ::setLastFrame_0()
        l_indexedAnimationBehavior := (::getAnimationBehavior_0())
        l_indexedAnimationBehavior:reset_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS TitleAnimation
   LOCAL l_index, jvforN71770
        l_index := 0
        jvforN71770 := .T.
        DO WHILE IIF( jvforN71770, ( jvforN71770 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_sizeP ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:previousFrame_0()
        ENDDO
    RETURN NIL

    
METHOD paintFrameXY_4(l_graphics, l_frame, l_x, l_y) CLASS TitleAnimation
        ::setFrame_1( l_frame )
        ::paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_ax, l_ay) CLASS TitleAnimation
   LOCAL l_x, l_deltaX, l_deltaY, l_index, jvforN72355
        l_x := 0
        IF ( Self:f_widthP != Integer_jcls():f_MIN_VALUE )
            l_x := (JR_IDiv( (JR_I32( Self:f_displayInfoSingleton:getLastWidth_0() - Self:f_widthP )), 2 ))
        ENDIF
        l_deltaX := 0
        l_deltaY := 0
        l_index := 0
        jvforN72355 := .T.
        DO WHILE IIF( jvforN72355, ( jvforN72355 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_sizeP ) )
            l_deltaX := JR_I32( Self:f_dxArray[ l_index + 1 ] + l_x )
            l_deltaY := JR_I32( Self:f_dyArray[ l_index + 1 ] + Self:f_y )
            IF ( ! JR_Eq( Self:f_basicColorArray[ l_index + 1 ], Self:f_CLEAR_COLOR ) )
                Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_basicColorArray[ l_index + 1 ] )
            ENDIF
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintXY_3( l_graphics, l_deltaX, l_deltaY )
        ENDDO
    RETURN NIL



