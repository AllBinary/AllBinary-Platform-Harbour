// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS LazyImageRotationAnimation INHERIT RotationAnimation
   VAR f_logUtil
   VAR f_layoutIndex INIT 0
   VAR f_instanceId INIT 0
   VAR f_animationInterfaceFactoryInterface
   VAR f_NULL_INDEX_ANIMATION
   VAR f_animation
   VAR f_scaleProperties
   MESSAGE initFields_LazyImageRotationAnimation METHOD jm1()
   METHOD jinit_LazyImageRotationAnimation_5(l_layoutIndex, l_instanceId, l_scaleProperties, l_animationInterfaceFactoryInterface, l_animationBehavior)
   METHOD setRealAnimation_0()
   METHOD setScale_2(l_scaleX, l_scaleY)
   METHOD getAnimationBehavior_0()
   METHOD set_1(l_gl)
   METHOD setAlpha_1(l_alpha)
   METHOD setDx_1(l_dx)
   METHOD setDy_1(l_dy)
   METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD nextRotationX_0()
   METHOD previousRotationX_0()
   METHOD nextRotationZ_0()
   METHOD previousRotationZ_0()
   METHOD changeBasicColor_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD getChangeBasicColor_0()
   METHOD getChangeColor_0()
   METHOD getColor_0()
   METHOD getDx_0()
   METHOD getDy_0()
   METHOD isThreed_0()
   METHOD nextFrame_0()
   METHOD reset_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getAnimationSize_0()
   METHOD getSize_0()
   METHOD previousFrame_0()
   METHOD isLastFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD getWidth_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   METHOD toString_0()
ENDCLASS

CREATE CLASS LazyImageRotationAnimation_jstatics
   VAR f_SET_REAL_ANIMATION INIT e"setRealAnimation"
   METHOD jclinit()
ENDCLASS

FUNCTION LazyImageRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LazyImageRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LazyImageRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS LazyImageRotationAnimation
   LazyImageRotationAnimation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_scaleProperties := ScaleProperties_jcls():f_instance
   RETURN Self

    
METHOD jinit_LazyImageRotationAnimation_5(l_layoutIndex, l_instanceId, l_scaleProperties, l_animationInterfaceFactoryInterface, l_animationBehavior) CLASS LazyImageRotationAnimation
   LOCAL l_imageCache
        ::RotationAnimation:jinit_RotationAnimation_3( AngleInfo_jcls():getInstance_1( AngleFactory_jcls():getInstance_0():f_QUARTER_TOTAL_ANGLE ), CircularIndexUtil_jcls():createInstance_1( 4 ), l_animationBehavior )
        ::initFields_LazyImageRotationAnimation()
        Self:f_layoutIndex := l_layoutIndex
        Self:f_instanceId := l_instanceId
        Self:f_animationInterfaceFactoryInterface := l_animationInterfaceFactoryInterface
        l_imageCache := ImageCacheFactory_jcls():getInstance_0()
        l_imageCache:add_1( Self )
        Self:f_scaleProperties := l_scaleProperties
        Self:f_NULL_INDEX_ANIMATION := NullRotationAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        
        Self:f_animation := LazyImageRotationAnimation_Actua_37eb50683d():jinit_LazyImageRotationAnimation_1af4ea8f94( Self )
   RETURN Self

    
METHOD setRealAnimation_0() CLASS LazyImageRotationAnimation
   LOCAL l_animation, jvcN77120, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_animation := Self:f_animation
            Self:f_animationInterfaceFactoryInterface:setInitialScale_1( Self:f_scaleProperties )
            Self:f_animation := Self:f_animationInterfaceFactoryInterface:getInstance_1( Self:f_instanceId )
            Self:f_animation:setState_1( l_animation )
        RECOVER USING jvcN77120
            IF ValType( jvcN77120 ) != "C"
                jvcN77120 := JR_Caught( jvcN77120 )
                IF JR_InstanceOf( jvcN77120, "Exception" )
                l_e := jvcN77120
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, LazyImageRotationAnimation_jcls():f_SET_REAL_ANIMATION, l_e )
                ELSE
                    Break( jvcN77120 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setScale_2(l_scaleX, l_scaleY) CLASS LazyImageRotationAnimation
        Self:f_animation:setScale_2( l_scaleX, l_scaleY )
    RETURN NIL

    
METHOD getAnimationBehavior_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getAnimationBehavior_0()

    
METHOD set_1(l_gl) CLASS LazyImageRotationAnimation
        Self:f_animation:set_1( l_gl )
    RETURN NIL

    
METHOD setAlpha_1(l_alpha) CLASS LazyImageRotationAnimation
        Self:f_animation:setAlpha_1( l_alpha )
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS LazyImageRotationAnimation
        Self:f_animation:setDx_1( l_dx )
    RETURN NIL

    
METHOD setDy_1(l_dy) CLASS LazyImageRotationAnimation
        Self:f_animation:setDy_1( l_dy )
    RETURN NIL

    
METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY) CLASS LazyImageRotationAnimation
        Self:f_animation:setMaxScale_2( l_maxScaleX, l_maxScaleY )
    RETURN NIL

    
METHOD nextRotation_0() CLASS LazyImageRotationAnimation
   LOCAL l_rotationAnimation
        l_rotationAnimation := (Self:f_animation)
        l_rotationAnimation:nextRotation_0()
    RETURN NIL

    
METHOD previousRotation_0() CLASS LazyImageRotationAnimation
   LOCAL l_rotationAnimation
        l_rotationAnimation := (Self:f_animation)
        l_rotationAnimation:previousRotation_0()
    RETURN NIL

    
METHOD nextRotationX_0() CLASS LazyImageRotationAnimation
   LOCAL l_rotationAnimation
        l_rotationAnimation := (Self:f_animation)
        l_rotationAnimation:nextRotationX_0()
    RETURN NIL

    
METHOD previousRotationX_0() CLASS LazyImageRotationAnimation
   LOCAL l_rotationAnimation
        l_rotationAnimation := (Self:f_animation)
        l_rotationAnimation:previousRotationX_0()
    RETURN NIL

    
METHOD nextRotationZ_0() CLASS LazyImageRotationAnimation
   LOCAL l_rotationAnimation
        l_rotationAnimation := (Self:f_animation)
        l_rotationAnimation:nextRotationZ_0()
    RETURN NIL

    
METHOD previousRotationZ_0() CLASS LazyImageRotationAnimation
   LOCAL l_rotationAnimation
        l_rotationAnimation := (Self:f_animation)
        l_rotationAnimation:previousRotationZ_0()
    RETURN NIL

    
METHOD changeBasicColor_1(l_basicColor) CLASS LazyImageRotationAnimation
        Self:f_animation:changeBasicColor_1( l_basicColor )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getBasicColorP_0()

    
METHOD getChangeBasicColor_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getChangeBasicColor_0()

    
METHOD getChangeColor_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getChangeColor_0()

    
METHOD getColor_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getColor_0()

    
METHOD getDx_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getDx_0()

    
METHOD getDy_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getDy_0()

    
METHOD isThreed_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:isThreed_0()

    
METHOD nextFrame_0() CLASS LazyImageRotationAnimation
        Self:f_animation:nextFrame_0()
    RETURN NIL

    
METHOD reset_0() CLASS LazyImageRotationAnimation
        Self:f_animation:reset_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS LazyImageRotationAnimation
        Self:f_animation:setFrame_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getFrame_0()

    
METHOD getAnimationSize_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getAnimationSize_0()

    
METHOD getSize_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getSize_0()

    
METHOD previousFrame_0() CLASS LazyImageRotationAnimation
        Self:f_animation:previousFrame_0()
    RETURN NIL

    
METHOD isLastFrame_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:isLastFrame_0()

    
METHOD setSequence_1(l_sequence) CLASS LazyImageRotationAnimation
        Self:f_animation:setSequence_1( l_sequence )
    RETURN NIL

    
METHOD getSequence_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getSequence_0()

    
METHOD getWidth_0() CLASS LazyImageRotationAnimation
        RETURN Self:f_animation:getWidth_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS LazyImageRotationAnimation
   LOCAL jvcN80152, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_animation:paintXY_3( l_graphics, l_x, l_y )
        RECOVER USING jvcN80152
            IF ValType( jvcN80152 ) != "C"
                jvcN80152 := JR_Caught( jvcN80152 )
                IF JR_InstanceOf( jvcN80152, "Exception" )
                l_e := jvcN80152
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN80152 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS LazyImageRotationAnimation
   LOCAL jvcN80423, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_animation:paintThreedXYZ_4( l_graphics, l_x, l_y, l_z )
        RECOVER USING jvcN80423
            IF ValType( jvcN80423 ) != "C"
                jvcN80423 := JR_Caught( jvcN80423 )
                IF JR_InstanceOf( jvcN80423, "Exception" )
                l_e := jvcN80423
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN80423 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD toString_0() CLASS LazyImageRotationAnimation
   LOCAL l_commonSeps, l_image
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_image := Self:f_animationInterfaceFactoryInterface:getImage_0()
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::RotationAnimation:toString_0() ):append_1( l_commonSeps:f_SPACE ):append_1( l_image:getName_0() ):append_1( l_commonSeps:f_SPACE ):appendint_1( JR_D2I( l_image:getWidth_0() ) ):append_1( l_commonSeps:f_SPACE ):appendint_1( l_image:getHeight_0() ):toString_0()


CREATE CLASS LazyImageRotationAnimation_Actua_37eb50683d INHERIT RotationAnimation
   VAR f_lazyImageRotationAnimation
   VAR f_index INIT 0
   MESSAGE initFields_LazyImageRotationAnim_6419c2ade9 METHOD jm1()
   MESSAGE jinit_LazyImageRotationAnimation_1af4ea8f94 METHOD jm2(l_lazyImageRotationAnimation)
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS LazyImageRotationAnimation_Actua_37eb50683d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LazyImageRotationAnimation_Actua_37eb50683d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LazyImageRotationAnimation_Actua_37eb50683d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LazyImageRotationAnimation_Actua_37eb50683d_jstatics
   RETURN Self

METHOD jm1() CLASS LazyImageRotationAnimation_Actua_37eb50683d
   LazyImageRotationAnimation_Actua_37eb50683d_jcls()
   RETURN Self

            
METHOD jm2(l_lazyImageRotationAnimation) CLASS LazyImageRotationAnimation_Actua_37eb50683d
                ::RotationAnimation:jinit_RotationAnimation_3( AngleInfo_jcls():getInstance_1( AngleFactory_jcls():getInstance_0():f_QUARTER_TOTAL_ANGLE ), CircularIndexUtil_jcls():createInstance_1( 4 ), ::f_animationBehavior )
                ::initFields_LazyImageRotationAnim_6419c2ade9()
                Self:f_lazyImageRotationAnimation := l_lazyImageRotationAnimation
   RETURN Self

            
METHOD setFrame_1(l_index) CLASS LazyImageRotationAnimation_Actua_37eb50683d
                Self:f_index := l_index
            RETURN NIL

            
METHOD getFrame_0() CLASS LazyImageRotationAnimation_Actua_37eb50683d
                RETURN Self:f_index

            
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS LazyImageRotationAnimation_Actua_37eb50683d
   LOCAL jvcN76169, l_e, l_logUtil
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    ImageCacheFactory_jcls():getInstance_0():insertFirst_1( ::jouter )
                    Self:f_lazyImageRotationAnimation:f_animation := Self:f_lazyImageRotationAnimation:f_NULL_INDEX_ANIMATION
                RECOVER USING jvcN76169
                    IF ValType( jvcN76169 ) != "C"
                        jvcN76169 := JR_Caught( jvcN76169 )
                        IF JR_InstanceOf( jvcN76169, "Exception" )
                        l_e := jvcN76169
                    l_logUtil := LogUtil_jcls():getInstance_0()
                    l_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                        ELSE
                            Break( jvcN76169 )
                        ENDIF
                    ENDIF
                END SEQUENCE
            RETURN NIL

            
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS LazyImageRotationAnimation_Actua_37eb50683d
   LOCAL jvcN76523, l_e, l_logUtil
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    ImageCacheFactory_jcls():getInstance_0():insertFirst_1( ::jouter )
                    Self:f_lazyImageRotationAnimation:f_animation := Self:f_lazyImageRotationAnimation:f_NULL_INDEX_ANIMATION
                RECOVER USING jvcN76523
                    IF ValType( jvcN76523 ) != "C"
                        jvcN76523 := JR_Caught( jvcN76523 )
                        IF JR_InstanceOf( jvcN76523, "Exception" )
                        l_e := jvcN76523
                    l_logUtil := LogUtil_jcls():getInstance_0()
                    l_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                        ELSE
                            Break( jvcN76523 )
                        ENDIF
                    ENDIF
                END SEQUENCE
            RETURN NIL



