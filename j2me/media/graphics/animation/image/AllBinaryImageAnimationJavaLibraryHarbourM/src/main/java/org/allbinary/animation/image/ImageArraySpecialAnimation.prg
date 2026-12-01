// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArraySpecialAnimation INHERIT ImageArrayAnimation
   VAR f_timeDelayHelper
   VAR f_loopCount INIT 0
   VAR f_loopCountTotal INIT 0
   MESSAGE initFields_ImageArraySpecialAnimation METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ImageArraySpecialAnimation_2(l_imageArray, l_animationBehavior)
   METHOD getLoopCount_0()
   METHOD setLastFrame_0()
   METHOD reset_0()
   METHOD nextFrame_0()
   METHOD isComplete_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS ImageArraySpecialAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArraySpecialAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArraySpecialAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArraySpecialAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArraySpecialAnimation
   ImageArraySpecialAnimation_jcls()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 270 )
    ::f_loopCount := 0
    ::f_loopCountTotal := 1
   RETURN Self

METHOD jifaces() CLASS ImageArraySpecialAnimation
   RETURN " SpecialAnimationInterface " + ::ImageArrayAnimation:jifaces()

    
METHOD jinit_ImageArraySpecialAnimation_2(l_imageArray, l_animationBehavior) CLASS ImageArraySpecialAnimation
        ::ImageArrayAnimation:jinit_ImageArrayAnimation_2( l_imageArray, l_animationBehavior )
        ::initFields_ImageArraySpecialAnimation()
        ::reset_0()
   RETURN Self

    
METHOD getLoopCount_0() CLASS ImageArraySpecialAnimation
        RETURN Self:f_loopCount

    
METHOD setLastFrame_0() CLASS ImageArraySpecialAnimation
        Self:f_circularIndexUtil:setIndex_1( JR_I32( Self:f_circularIndexUtil:getSize_0() - 1 ) )
    RETURN NIL

    
METHOD reset_0() CLASS ImageArraySpecialAnimation
        ::setFrame_1( JR_I32( ::getSize_0() - 1 ) )
        Self:f_loopCount := 0
    RETURN NIL

    
METHOD nextFrame_0() CLASS ImageArraySpecialAnimation
        IF ( ::getFrame_0() > 0 )
            IF Self:f_timeDelayHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
                ::previousFrame_0()
                IF ( ::getFrame_0() == 0 )
                    Self:f_loopCount++
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD isComplete_0() CLASS ImageArraySpecialAnimation
        IF ( ( Self:f_loopCount < Self:f_loopCountTotal ) .OR. ( ::getFrame_0() != 0 ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ImageArraySpecialAnimation
        l_x := JR_I32( DisplayInfoSingleton_jcls():getInstance_0():getLastHalfWidth_0() - (hb_bitShift( ::getImage_1( Self:f_circularIndexUtil:getIndex_0() ):getWidth_0(), - hb_bitAnd( 1, 31 ) )) )
        l_y := 5
        ::ImageArrayAnimation:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL



