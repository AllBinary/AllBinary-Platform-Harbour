// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS IndexedAnimation INHERIT Animation
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_animationBehaviorP
   METHOD initFields_IndexedAnimation()
   METHOD jifaces()
   METHOD jinit_IndexedAnimation_1(l_animationBehavior)
   METHOD getAnimationBehavior_0()
   METHOD reset_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getAnimationSize_0()
   METHOD getSize_0()
   METHOD previousFrame_0()
   METHOD isLastFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD setState_1(l_indexedAnimation)
   METHOD getWidth_0()
   METHOD getHeight_0()
ENDCLASS

CREATE CLASS IndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndexedAnimation_jstatics
   RETURN Self

METHOD initFields_IndexedAnimation() CLASS IndexedAnimation
   IndexedAnimation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS IndexedAnimation
   RETURN " IndexedAnimationInterface " + ::Animation:jifaces()

    
METHOD jinit_IndexedAnimation_1(l_animationBehavior) CLASS IndexedAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_IndexedAnimation()
        Self:f_animationBehaviorP := l_animationBehavior
   RETURN Self

    
METHOD getAnimationBehavior_0() CLASS IndexedAnimation
        RETURN Self:f_animationBehaviorP

    
METHOD reset_0() CLASS IndexedAnimation
        Self:f_animationBehaviorP:reset_0()
        ::setFrame_1( 0 )
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS IndexedAnimation
    RETURN NIL

    
METHOD getFrame_0() CLASS IndexedAnimation
        RETURN 0

    
METHOD getAnimationSize_0() CLASS IndexedAnimation
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD getSize_0() CLASS IndexedAnimation
        RETURN 0

    
METHOD previousFrame_0() CLASS IndexedAnimation
    RETURN NIL

    
METHOD isLastFrame_0() CLASS IndexedAnimation
        IF ( ::getFrame_0() == JR_I32( ::getSize_0() - 1 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS IndexedAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS IndexedAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD setState_1(l_indexedAnimation) CLASS IndexedAnimation
        ::setFrame_1( l_indexedAnimation:getFrame_0() )
        ::setDx_1( l_indexedAnimation:getDx_0() )
        ::setDy_1( l_indexedAnimation:getDy_0() )
    RETURN NIL

    
METHOD getWidth_0() CLASS IndexedAnimation
        RETURN 0

    
METHOD getHeight_0() CLASS IndexedAnimation
        RETURN 0



