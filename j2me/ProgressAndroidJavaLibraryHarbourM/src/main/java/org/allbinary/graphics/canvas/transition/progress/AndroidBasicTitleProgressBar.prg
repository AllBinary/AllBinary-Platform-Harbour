// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS AndroidBasicTitleProgressBar INHERIT ProgressCanvas
   VAR f_showTitleProgressBarRunnable
   VAR f_dismissTitleProgressBarRunnable
   VAR f_titleProgressDialogPortionSetP_5aedb39714
   VAR f_titleProgressDialogSetProgressRunnable
   VAR f_midletActivity
   VAR f_portion INIT 0
   VAR f_IMAGE_5
   VAR f_image_0
   VAR f_animation
   MESSAGE initFields_AndroidBasicTitleProgressBar METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidBasicTitleProgressBar_3 METHOD jm2(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD init_0()
   METHOD initActivity_1(l_activity)
   METHOD updateCurrent_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD loadProgressImages_0()
   METHOD isInitialized_0()
   METHOD start_0()
   METHOD end_0()
   METHOD addEarlyPortion_3(l_value, l_text, l_index)
   METHOD addPortion_3(l_value, l_text, l_index)
   METHOD addNormalPortion_2(l_value, l_text)
   METHOD setValue_1(l_value)
   METHOD waitUntilDisplayed_0()
   METHOD setImages_3(l_index, l_lastWidth, l_lastHeight)
   METHOD initOpenGL_1(l_graphics)
   METHOD update_1(l_graphics)
   METHOD getImage_1(l_index)
   METHOD paint2_1(l_graphics)
   METHOD setBackground_1(l_background)
   METHOD setPortion_1(l_portion)
   METHOD getPortion_0()
ENDCLASS

CREATE CLASS AndroidBasicTitleProgressBar_jstatics
   VAR f_RESOURCE INIT e"ProgressImage"
   VAR f_background INIT 0
   METHOD jclinit()
   METHOD setBackgroundResource_1(l_background)
ENDCLASS

FUNCTION AndroidBasicTitleProgressBar_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidBasicTitleProgressBar_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidBasicTitleProgressBar_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidBasicTitleProgressBar
   AndroidBasicTitleProgressBar_jcls()
    ::f_showTitleProgressBarRunnable := NullRunnable_jcls():getInstance_0()
    ::f_dismissTitleProgressBarRunnable := NullRunnable_jcls():getInstance_0()
    ::f_titleProgressDialogPortionSetP_5aedb39714 := NullRunnable_jcls():getInstance_0()
    ::f_titleProgressDialogSetProgressRunnable := NullRunnable_jcls():getInstance_0()
    ::f_midletActivity := AndroidUtil_jcls():f_NULL_ACTIVITY
    ::f_portion := 0
    ::f_IMAGE_5 := JR_NewArray( 4, NIL )
    ::f_image_0 := NullImage_jcls():f_NULL_IMAGE
    ::f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
   RETURN Self

METHOD jifaces() CLASS AndroidBasicTitleProgressBar
   RETURN " DisplayChangeEventListener " + ::ProgressCanvas:jifaces()

    
METHOD jm2(l_title, l_backgroundBasicColor, l_foregroundBasicColor) CLASS AndroidBasicTitleProgressBar
   LOCAL l_size, l_index, jvforN86439
        ::ProgressCanvas:jinit_ProgressCanvas_3( l_title, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_AndroidBasicTitleProgressBar()
        ::init_0()
        DisplayChangeEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        l_size := Len( Self:f_IMAGE_5 )
        l_index := 0
        jvforN86439 := .T.
        DO WHILE IIF( jvforN86439, ( jvforN86439 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_IMAGE_5[ l_index + 1 ] := NullImage_jcls():f_NULL_IMAGE
        ENDDO
   RETURN Self

    
METHOD init_0() CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN86635, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( AndroidBasicTitleProgressBar_jcls():f_background != 0 )
                ResourceUtil_jcls():getInstance_0():addResource_2( AndroidBasicTitleProgressBar_jcls():f_RESOURCE, AndroidBasicTitleProgressBar_jcls():f_background )
                GameFeatureImageCacheFactory_jcls():init_0()
                Self:f_image_0 := ImageCacheFactory_jcls():getInstance_0():getWithKey_1( AndroidBasicTitleProgressBar_jcls():f_RESOURCE )
            ENDIF
        RECOVER USING jvcN86635
            IF ValType( jvcN86635 ) != "C"
                jvcN86635 := JR_Caught( jvcN86635 )
                IF JR_InstanceOf( jvcN86635, "Exception" )
                l_e := jvcN86635
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN86635 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD initActivity_1(l_activity) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN86975, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! JR_Eq( Self:f_midletActivity, l_activity ) )
                Self:f_midletActivity := l_activity
                Self:f_showTitleProgressBarRunnable := ShowTitleProgressBarRunnable():jinit_ShowTitleProgressBarRunnable_2( Self:f_midletActivity, Self )
                Self:f_dismissTitleProgressBarRunnable := DismissTitleProgressBarRunnable():jinit_DismissTitleProgressBarRunnable_2( Self:f_midletActivity, Self )
                Self:f_titleProgressDialogSetProgressRunnable := TitleProgressBarSetProgressRunnable():jinit_TitleProgressBarSetProgressRunnable_2( Self:f_midletActivity, Self )
                Self:f_titleProgressDialogPortionSetP_5aedb39714 := TitleProgressBarPortionSetProgressRunnable():jinit_TitleProgressBarPortionSet_698a5b60b0( Self:f_midletActivity, Self )
                ::loadProgressImages_0()
            ENDIF
            ::updateCurrent_0()
        RECOVER USING jvcN86975
            IF ValType( jvcN86975 ) != "C"
                jvcN86975 := JR_Caught( jvcN86975 )
                IF JR_InstanceOf( jvcN86975, "Exception" )
                l_e := jvcN86975
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN86975 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateCurrent_0() CLASS AndroidBasicTitleProgressBar
   LOCAL l_displayInfo, l_currentImage, jvcN87427, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! ::isBackground_0() )
                Self:f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
            ELSEIF ( AndroidBasicTitleProgressBar_jcls():f_background != 0 )
                l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
                l_currentImage := NIL
                IF l_displayInfo:isPortrait_0()
                    l_currentImage := ::getImage_1( 0 )
                ELSE
                    l_currentImage := ::getImage_1( 2 )
                ENDIF
                IF ( l_currentImage == NIL )
                    Self:f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
                ELSE
                    Self:f_animation := ImageAnimation():jinit_ImageAnimation_2( l_currentImage, AnimationBehavior_jcls():getInstance_0() )
                ENDIF
            ENDIF
        RECOVER USING jvcN87427
            IF ValType( jvcN87427 ) != "C"
                jvcN87427 := JR_Caught( jvcN87427 )
                IF JR_InstanceOf( jvcN87427, "Exception" )
                l_e := jvcN87427
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN87427 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS AndroidBasicTitleProgressBar
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN88109, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::loadProgressImages_0()
            ::updateCurrent_0()
        RECOVER USING jvcN88109
            IF ValType( jvcN88109 ) != "C"
                jvcN88109 := JR_Caught( jvcN88109 )
                IF JR_InstanceOf( jvcN88109, "Exception" )
                l_e := jvcN88109
            Self:f_logUtil:putF_3( ( Self:f_commonStrings:f_EXCEPTION_LABEL + ExceptionUtil_jcls():getInstance_0():getStackTrace_1( l_e ) ), Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT )
            Self:f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
                ELSE
                    Break( jvcN88109 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD loadProgressImages_0() CLASS AndroidBasicTitleProgressBar
   LOCAL l_displayInfo, l_lastWidth, l_lastHeight, jvcN88396, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
            l_lastWidth := l_displayInfo:getLastWidth_0()
            l_lastHeight := l_displayInfo:getLastHeight_0()
            IF l_displayInfo:isPortraitWH_2( l_lastWidth, l_lastHeight )
                ::setImages_3( 0, l_lastWidth, l_lastHeight )
            ELSE
                ::setImages_3( 2, l_lastWidth, l_lastHeight )
            ENDIF
        RECOVER USING jvcN88396
            IF ValType( jvcN88396 ) != "C"
                jvcN88396 := JR_Caught( jvcN88396 )
                IF JR_InstanceOf( jvcN88396, "IllegalArgumentException" )
                l_e := jvcN88396
            Self:f_logUtil:putF_3( ( e"IllegalArgumentException " + ExceptionUtil_jcls():getInstance_0():getStackTrace_1( l_e ) ), Self, e"loadProgressImages" )
            Self:f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
                ELSEIF JR_InstanceOf( jvcN88396, "Exception" )
                l_e := jvcN88396
            Self:f_logUtil:putF_3( ( Self:f_commonStrings:f_EXCEPTION_LABEL + ExceptionUtil_jcls():getInstance_0():getStackTrace_1( l_e ) ), Self, e"loadProgressImages" )
            Self:f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
                ELSE
                    Break( jvcN88396 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isInitialized_0() CLASS AndroidBasicTitleProgressBar
        IF ( ! JR_Eq( Self:f_midletActivity, AndroidUtil_jcls():f_NULL_ACTIVITY ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD start_0() CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN89110, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_START_METHOD_NAME )
            ::ProgressCanvas:start_0()
            Self:f_midletActivity:runOnUiThread_1( Self:f_showTitleProgressBarRunnable )
        RECOVER USING jvcN89110
            IF ValType( jvcN89110 ) != "C"
                jvcN89110 := JR_Caught( jvcN89110 )
                IF JR_InstanceOf( jvcN89110, "Exception" )
                l_e := jvcN89110
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_START_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN89110 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD end_0() CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN89383, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_END_METHOD_NAME )
            Self:f_midletActivity:runOnUiThread_1( Self:f_dismissTitleProgressBarRunnable )
            ::ProgressCanvas:end_0()
        RECOVER USING jvcN89383
            IF ValType( jvcN89383 ) != "C"
                jvcN89383 := JR_Caught( jvcN89383 )
                IF JR_InstanceOf( jvcN89383, "Exception" )
                l_e := jvcN89383
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_END_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN89383 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD addEarlyPortion_3(l_value, l_text, l_index) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN89656, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_portion := l_value
            ::ProgressCanvas:addEarlyPortion_3( l_value, l_text, l_index )
            IF ( ! JR_Eq( Self:f_midletActivity, AndroidUtil_jcls():f_NULL_ACTIVITY ) )
                Self:f_midletActivity:runOnUiThread_1( Self:f_titleProgressDialogPortionSetP_5aedb39714 )
            ENDIF
        RECOVER USING jvcN89656
            IF ValType( jvcN89656 ) != "C"
                jvcN89656 := JR_Caught( jvcN89656 )
                IF JR_InstanceOf( jvcN89656, "Exception" )
                l_e := jvcN89656
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_ADD_PORTION, l_e )
                ELSE
                    Break( jvcN89656 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD addPortion_3(l_value, l_text, l_index) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN90002, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_portion := l_value
            ::ProgressCanvas:addPortion_3( l_value, l_text, l_index )
            Self:f_midletActivity:runOnUiThread_1( Self:f_titleProgressDialogPortionSetP_5aedb39714 )
        RECOVER USING jvcN90002
            IF ValType( jvcN90002 ) != "C"
                jvcN90002 := JR_Caught( jvcN90002 )
                IF JR_InstanceOf( jvcN90002, "Exception" )
                l_e := jvcN90002
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_ADD_PORTION, l_e )
                ELSE
                    Break( jvcN90002 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD addNormalPortion_2(l_value, l_text) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN90305, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_portion := l_value
            ::ProgressCanvas:addNormalPortion_2( l_value, l_text )
            Self:f_midletActivity:runOnUiThread_1( Self:f_titleProgressDialogPortionSetP_5aedb39714 )
        RECOVER USING jvcN90305
            IF ValType( jvcN90305 ) != "C"
                jvcN90305 := JR_Caught( jvcN90305 )
                IF JR_InstanceOf( jvcN90305, "Exception" )
                l_e := jvcN90305
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_ADD_PORTION, l_e )
                ELSE
                    Break( jvcN90305 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setValue_1(l_value) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN90587, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::ProgressCanvas:setValue_1( l_value )
            Self:f_midletActivity:runOnUiThread_1( Self:f_titleProgressDialogSetProgressRunnable )
        RECOVER USING jvcN90587
            IF ValType( jvcN90587 ) != "C"
                jvcN90587 := JR_Caught( jvcN90587 )
                IF JR_InstanceOf( jvcN90587, "Exception" )
                l_e := jvcN90587
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setValue", l_e )
                ELSE
                    Break( jvcN90587 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD waitUntilDisplayed_0() CLASS AndroidBasicTitleProgressBar
    RETURN NIL

    
METHOD setImages_3(l_index, l_lastWidth, l_lastHeight) CLASS AndroidBasicTitleProgressBar
   LOCAL l_image, l_nextIndex
        l_image := Self:f_image_0
        IF ( ! JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
            IF Features_jcls():getInstance_0():isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_FULL_SCREEN )
                IF ( JR_Eq( Self:f_IMAGE_5[ l_index + 1 ], NullImage_jcls():f_NULL_IMAGE ) )
                    Self:f_IMAGE_5[ l_index + 1 ] := ImageScaleUtil_jcls():getInstance_0():createImage2_7( ImageCacheFactory_jcls():getInstance_0(), l_image, JR_F32( l_lastWidth ), JR_F32( l_image:getWidth_0() ), JR_F32( JR_F32( l_lastHeight ) - 20.0 ), JR_F32( l_image:getHeight_0() ), .F. )
                ENDIF
            ELSE
                l_nextIndex := JR_I32( l_index + 1 )
                IF ( JR_Eq( Self:f_IMAGE_5[ l_nextIndex + 1 ], NullImage_jcls():f_NULL_IMAGE ) )
                    Self:f_IMAGE_5[ l_nextIndex + 1 ] := ImageScaleUtil_jcls():getInstance_0():createImage2_7( ImageCacheFactory_jcls():getInstance_0(), l_image, JR_F32( l_lastWidth ), JR_F32( l_image:getWidth_0() ), JR_F32( JR_F32( l_lastHeight ) - 28.0 ), JR_F32( l_image:getHeight_0() ), .F. )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD initOpenGL_1(l_graphics) CLASS AndroidBasicTitleProgressBar
   LOCAL l_preResourceImageUtil, l_size, l_index, jvforN91781
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_INIT )
        Self:f_image_0 := GameFeatureImageCacheFactory_jcls():getInstance_0():getWithKey_1( AndroidBasicTitleProgressBar_jcls():f_RESOURCE )
        l_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
        l_size := Len( Self:f_IMAGE_5 )
        l_index := 0
        jvforN91781 := .T.
        DO WHILE IIF( jvforN91781, ( jvforN91781 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( ! JR_Eq( Self:f_IMAGE_5[ l_index + 1 ], NullImage_jcls():f_NULL_IMAGE ) )
                Self:f_IMAGE_5[ l_index + 1 ] := l_preResourceImageUtil:encapsulate_1( Self:f_IMAGE_5[ l_index + 1 ] )
            ENDIF
        ENDDO
        ::updateCurrent_0()
    RETURN NIL

    
METHOD update_1(l_graphics) CLASS AndroidBasicTitleProgressBar
   LOCAL l_preResourceImageUtil, l_size, l_index, jvforN92297
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_UPDATE )
        ::initOpenGL_1( l_graphics )
        Self:f_image_0 := GameFeatureImageCacheFactory_jcls():getInstance_0():getWithKey_1( AndroidBasicTitleProgressBar_jcls():f_RESOURCE )
        l_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
        l_size := Len( Self:f_IMAGE_5 )
        l_index := 0
        jvforN92297 := .T.
        DO WHILE IIF( jvforN92297, ( jvforN92297 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( ! JR_Eq( Self:f_IMAGE_5[ l_index + 1 ], NullImage_jcls():f_NULL_IMAGE ) )
                l_preResourceImageUtil:update_2( l_graphics, Self:f_IMAGE_5[ l_index + 1 ] )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getImage_1(l_index) CLASS AndroidBasicTitleProgressBar
   LOCAL l_image
        l_image := NullImage_jcls():f_NULL_IMAGE
        IF Features_jcls():getInstance_0():isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_FULL_SCREEN )
            l_image := Self:f_IMAGE_5[ l_index + 1 ]
        ELSE
            l_image := Self:f_IMAGE_5[ JR_I32( l_index + 1 ) + 1 ]
        ENDIF
        RETURN l_image

    
METHOD paint2_1(l_graphics) CLASS AndroidBasicTitleProgressBar
   LOCAL jvcN92819, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_animation:paintXY_3( l_graphics, 0, 20 )
            ::ProgressCanvas:paint2_1( l_graphics )
        RECOVER USING jvcN92819
            IF ValType( jvcN92819 ) != "C"
                jvcN92819 := JR_Caught( jvcN92819 )
                IF JR_InstanceOf( jvcN92819, "Exception" )
                l_e := jvcN92819
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_PAINT, l_e )
                ELSE
                    Break( jvcN92819 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setBackgroundResource_1(l_background) CLASS AndroidBasicTitleProgressBar_jstatics
        AndroidBasicTitleProgressBar_jcls():f_background := l_background
    RETURN NIL

    
METHOD setBackground_1(l_background) CLASS AndroidBasicTitleProgressBar
        ::ProgressCanvas:setBackground_1( l_background )
        ::updateCurrent_0()
    RETURN NIL

    
METHOD setPortion_1(l_portion) CLASS AndroidBasicTitleProgressBar
        Self:f_portion := l_portion
    RETURN NIL

    
METHOD getPortion_0() CLASS AndroidBasicTitleProgressBar
        RETURN Self:f_portion



