// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS TopViewGameLayerBehavior INHERIT GameLayerBehavior
   VAR f_maxGravityActionIndex INIT 0
   VAR f_isJumpAction INIT .F.
   VAR f_isJumpOver INIT .F.
   VAR f_isFallingWithoutJumpAttempt INIT .F.
   VAR f_gravityActionIndex INIT 0
   METHOD initFields_TopViewGameLayerBehavior()
   METHOD jinit_TopViewGameLayerBehavior_1(l_maxGravityActionIndex)
   METHOD gravity_0()
   METHOD land_1(l_velocityProperties)
   METHOD landReset_0()
   METHOD up_4(l_velocityProperties, l_acceleration, l_jumpBehavior, l_accelerationMultiplier)
   METHOD inputFrames_1(l_velocityProperties)
ENDCLASS

CREATE CLASS TopViewGameLayerBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopViewGameLayerBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopViewGameLayerBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopViewGameLayerBehavior_jstatics
   RETURN Self

METHOD initFields_TopViewGameLayerBehavior() CLASS TopViewGameLayerBehavior
   TopViewGameLayerBehavior_jcls()
    ::f_isJumpAction := .T.
    ::f_isJumpOver := .F.
    ::f_isFallingWithoutJumpAttempt := .F.
    ::f_gravityActionIndex := 0
   RETURN Self

    
METHOD jinit_TopViewGameLayerBehavior_1(l_maxGravityActionIndex) CLASS TopViewGameLayerBehavior
   ::GameLayerBehavior:jinit_GameLayerBehavior_0()
   ::initFields_TopViewGameLayerBehavior()
        Self:f_maxGravityActionIndex := l_maxGravityActionIndex
   RETURN Self

    
METHOD gravity_0() CLASS TopViewGameLayerBehavior
        IF ( Self:f_gravityActionIndex == 0 )
            Self:f_gravityActionIndex++
            Self:f_isFallingWithoutJumpAttempt := .T.
        ENDIF
    RETURN NIL

    
METHOD land_1(l_velocityProperties) CLASS TopViewGameLayerBehavior
        l_velocityProperties:getVelocityYBasicDecimalP_0():setint_1( 0 )
        ::landReset_0()
    RETURN NIL

    
METHOD landReset_0() CLASS TopViewGameLayerBehavior
        Self:f_gravityActionIndex := 0
        Self:f_isFallingWithoutJumpAttempt := .F.
        Self:f_isJumpAction := .T.
        Self:f_isJumpOver := .F.
    RETURN NIL

    
METHOD up_4(l_velocityProperties, l_acceleration, l_jumpBehavior, l_accelerationMultiplier) CLASS TopViewGameLayerBehavior
   LOCAL l_acceleration2
        IF ( ! Self:f_isJumpOver )
            IF ( Self:f_gravityActionIndex < Self:f_maxGravityActionIndex )
                l_acceleration2 := JR_I32( JR_I32( - ( l_acceleration:getForward_0() ) ) * l_accelerationMultiplier )
                l_velocityProperties:getVelocityYBasicDecimalP_0():addint_1( l_acceleration2 )
                l_velocityProperties:limitXYToForwardAndReverseMaxVelocity_0()
                Self:f_gravityActionIndex++
            ELSE
            ENDIF
        ELSE
        ENDIF
        IF Self:f_isJumpAction
            l_jumpBehavior:process_0()
            Self:f_isJumpAction := .F.
        ENDIF
    RETURN NIL

    
METHOD inputFrames_1(l_velocityProperties) CLASS TopViewGameLayerBehavior
        IF ( ( Self:f_gravityActionIndex > 0 ) .AND. ( l_velocityProperties:getVelocityYBasicDecimalP_0():getUnscaled_0() > 0 ) )
            Self:f_isJumpOver := .T.
        ENDIF
    RETURN NIL



