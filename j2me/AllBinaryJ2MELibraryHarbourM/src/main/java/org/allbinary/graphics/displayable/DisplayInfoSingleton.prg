// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS DisplayInfoSingleton INHERIT JObject
   VAR f_logUtil
   VAR f_commonLabels
   VAR f_commonSeps
   VAR f_commonStrings
   VAR f_ORIENTATION
   VAR f_ADJUSTING_FOR_SCALING_IN_PORTRAIT
   VAR f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE
   VAR f_last_0
   VAR f_lastHalf
   VAR f_full_0
   VAR f_top INIT 0
   VAR f_left INIT 0
   VAR f_xOffset INIT 0
   VAR f_yOffset INIT 0
   VAR f_scaleLargestTo INIT 0.0
   VAR f_WIDTH INIT 0
   VAR f_HEIGHT INIT 0
   VAR f_CUSTOM_WIDTH INIT 0
   VAR f_CUSTOM_HEIGHT INIT 0
   VAR f_scalableListener
   VAR f_displayRatio INIT 0.0
   VAR f_ratio INIT 0.0
   VAR f_SET_LAST_SIZE_METHOD_NAME
   VAR f_FULL_WIDTH
   VAR f_FULL_HEIGHT
   VAR f_LAST_WIDTH
   VAR f_LAST_HEIGHT
   VAR f_PORTRAIT
   VAR f_LANDSCAPE
   VAR f_displayChangeEvent
   VAR f_FIRE_METHOD_NAME
   VAR f_REASON
   VAR f_UPDATE_FROM_ORIENTATION_CHANGE
   VAR f_list
   VAR f_DISPLAY_INFO
   VAR f_FULL_4
   VAR f_LAST_4
   VAR f_LAST_HALF
   METHOD initFields_DisplayInfoSingleton()
   METHOD jinit_DisplayInfoSingleton_0()
   METHOD getLastHalf_0()
   METHOD getLast_0()
   METHOD getFull_0()
   METHOD getScaleLargestTo_0()
   METHOD setScaleLargestTo_1(l_scaleLargestTo)
   METHOD setLastSize_3(l_aLastWidth, l_aLastHeight, l_reason)
   METHOD setLastSizeForce_3(l_aLastWidth, l_aLastHeight, l_reason)
   METHOD isPortraitWH_2(l_lastWidth, l_lastHeight)
   METHOD isPortrait_0()
   METHOD add_1(l_reason)
   METHOD process_0()
   METHOD processForced_0()
   METHOD update_2(l_displayable, l_reason)
   METHOD toString_0()
   METHOD toStringAppend_1(l_stringBuffer)
   METHOD getTop_0()
   METHOD getLeft_0()
   METHOD getLastWidth_0()
   METHOD getLastHeight_0()
   METHOD getLastHalfWidth_0()
   METHOD getLastHalfHeight_0()
   METHOD getCustomLastWidth_0()
   METHOD getCustomLastHeight_0()
   METHOD getRawLastWidth_0()
   METHOD getRawLastHeight_0()
   METHOD setCustom_2(l_width, l_height)
   METHOD setScalableListener_1(l_scalableListener)
   METHOD getScalableListener_0()
   METHOD getRatio_0()
   METHOD getDisplayRatio_0()
   METHOD setOffset_2(l_left, l_top)
   METHOD getxOffset_0()
   METHOD getyOffset_0()
ENDCLASS

CREATE CLASS DisplayInfoSingleton_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DisplayInfoSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayInfoSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayInfoSingleton_jstatics
    ::f_SINGLETON := DisplayInfoSingleton():jinit_DisplayInfoSingleton_0()
   RETURN Self

METHOD initFields_DisplayInfoSingleton() CLASS DisplayInfoSingleton
   DisplayInfoSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonLabels := CommonLabels_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_ORIENTATION := e"ORIENTATION"
    ::f_ADJUSTING_FOR_SCALING_IN_PORTRAIT := e"Adjusting for Scaling in portrait display ratio: "
    ::f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE := e"Adjusting for Scaling in landscape display ratio: "
    ::f_last_0 := JR_NewArray( 4, 0 )
    ::f_lastHalf := JR_NewArray( 4, 0 )
    ::f_full_0 := JR_NewArray( 4, 0 )
    ::f_WIDTH := 0
    ::f_HEIGHT := 1
    ::f_CUSTOM_WIDTH := 2
    ::f_CUSTOM_HEIGHT := 3
    ::f_scalableListener := BaseScalable():jinit_BaseScalable_0()
    ::f_ratio := JR_F32( 1.0 )
    ::f_SET_LAST_SIZE_METHOD_NAME := e"setLastSize"
    ::f_FULL_WIDTH := e" FullWidth: "
    ::f_FULL_HEIGHT := e" FullHeight: "
    ::f_LAST_WIDTH := e"LastWidth: "
    ::f_LAST_HEIGHT := e" LastHeight: "
    ::f_PORTRAIT := e"Portrait"
    ::f_LANDSCAPE := e"Landscape"
    ::f_displayChangeEvent := DisplayChangeEvent():jinit_DisplayChangeEvent_1( Self )
    ::f_FIRE_METHOD_NAME := e"fire"
    ::f_REASON := e"reason: "
    ::f_UPDATE_FROM_ORIENTATION_CHANGE := e"Updating from Orientation Change "
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_DISPLAY_INFO := e"Display Info: "
    ::f_FULL_4 := e"full"
    ::f_LAST_4 := e"last"
    ::f_LAST_HALF := e"lastHalf"
   RETURN Self

    
METHOD getInstance_0() CLASS DisplayInfoSingleton_jstatics
        RETURN DisplayInfoSingleton_jcls():f_SINGLETON

    
METHOD jinit_DisplayInfoSingleton_0() CLASS DisplayInfoSingleton
   LOCAL l_size, l_index, jvforN78947
   ::JObject:jinit_JObject_0()
   ::initFields_DisplayInfoSingleton()
        l_size := Len( Self:f_last_0 )
        l_index := 0
        jvforN78947 := .T.
        DO WHILE IIF( jvforN78947, ( jvforN78947 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_last_0[ l_index + 1 ] := 0
            Self:f_lastHalf[ l_index + 1 ] := 0
            Self:f_full_0[ l_index + 1 ] := 0
        ENDDO
        IF AndroidUtil_jcls():isAndroid_0()
            Self:f_scaleLargestTo := 640.0
        ELSE
            Self:f_scaleLargestTo := 1080.0
        ENDIF
   RETURN Self

    
METHOD getLastHalf_0() CLASS DisplayInfoSingleton
        RETURN Self:f_lastHalf

    
METHOD getLast_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0

    
METHOD getFull_0() CLASS DisplayInfoSingleton
        RETURN Self:f_full_0

    
METHOD getScaleLargestTo_0() CLASS DisplayInfoSingleton
        RETURN Self:f_scaleLargestTo

    
METHOD setScaleLargestTo_1(l_scaleLargestTo) CLASS DisplayInfoSingleton
        Self:f_scaleLargestTo := JR_F32( l_scaleLargestTo )
    RETURN NIL

    
METHOD setLastSize_3(l_aLastWidth, l_aLastHeight, l_reason) CLASS DisplayInfoSingleton
        IF ( ( Self:f_full_0[ Self:f_WIDTH + 1 ] != l_aLastWidth ) .OR. ( Self:f_full_0[ Self:f_HEIGHT + 1 ] != l_aLastHeight ) )
            ::setLastSizeForce_3( l_aLastWidth, l_aLastHeight, l_reason )
        ENDIF
    RETURN NIL

    
METHOD setLastSizeForce_3(l_aLastWidth, l_aLastHeight, l_reason) CLASS DisplayInfoSingleton
   LOCAL l_stringMaker, l_aFullWidth, l_aFullHeight, l_operatingSystemInterface
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        Self:f_logUtil:putF_3( l_stringMaker:append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( l_reason ):toString_0(), Self, Self:f_SET_LAST_SIZE_METHOD_NAME )
        l_aFullWidth := l_aLastWidth
        l_aFullHeight := l_aLastHeight
        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
        Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_FULL_WIDTH ):appendint_1( l_aFullWidth ):append_1( Self:f_FULL_HEIGHT ):appendint_1( l_aFullHeight ):append_1( ::toString_0() ):toString_0(), Self, Self:f_SET_LAST_SIZE_METHOD_NAME )
        l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
        IF l_operatingSystemInterface:isOverScan_0()
            l_aLastWidth := JR_IDiv( JR_I32( l_aLastWidth * l_operatingSystemInterface:getOverScanXPercent_0() ), 100 )
            l_aLastHeight := JR_IDiv( JR_I32( l_aLastHeight * l_operatingSystemInterface:getOverScanYPercent_0() ), 100 )
        ENDIF
        IF l_operatingSystemInterface:isScalable_0()
            IF ::isPortraitWH_2( l_aLastWidth, l_aLastHeight )
                IF ( JR_F32( l_aLastHeight ) > Self:f_scaleLargestTo )
                    Self:f_displayRatio := JR_F32( JR_FDiv( Self:f_scaleLargestTo, JR_F32( l_aLastHeight ) ) )
                    Self:f_ratio := JR_F32( JR_FDiv( JR_F32( l_aLastHeight ), Self:f_scaleLargestTo ) )
                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                    Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_ADJUSTING_FOR_SCALING_IN_PORTRAIT ):appendfloat_1( Self:f_displayRatio ):toString_0(), Self, Self:f_SET_LAST_SIZE_METHOD_NAME )
                    l_aLastWidth := JR_D2I( (JR_F32( JR_F32( l_aLastWidth ) * Self:f_displayRatio )) )
                    l_aLastHeight := JR_D2I( (JR_F32( JR_F32( l_aLastHeight ) * Self:f_displayRatio )) )
                    Self:f_scalableListener:scale_1( Self:f_ratio )
                ELSE
                    Self:f_ratio := JR_F32( 1.0 )
                    Self:f_scalableListener:scale_1( Self:f_ratio )
                ENDIF
            ELSE
                IF ( JR_F32( l_aLastWidth ) > Self:f_scaleLargestTo )
                    Self:f_displayRatio := JR_F32( JR_FDiv( Self:f_scaleLargestTo, JR_F32( l_aLastWidth ) ) )
                    Self:f_ratio := JR_F32( JR_FDiv( JR_F32( l_aLastWidth ), Self:f_scaleLargestTo ) )
                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                    Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE ):appendfloat_1( Self:f_displayRatio ):toString_0(), Self, Self:f_SET_LAST_SIZE_METHOD_NAME )
                    l_aLastWidth := JR_D2I( (JR_F32( JR_F32( l_aLastWidth ) * Self:f_displayRatio )) )
                    l_aLastHeight := JR_D2I( (JR_F32( JR_F32( l_aLastHeight ) * Self:f_displayRatio )) )
                    Self:f_scalableListener:scale_1( Self:f_ratio )
                ELSE
                    Self:f_ratio := JR_F32( 1.0 )
                    Self:f_scalableListener:scale_1( Self:f_ratio )
                ENDIF
            ENDIF
        ENDIF
        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
        Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_LAST_WIDTH ):appendint_1( l_aLastWidth ):append_1( Self:f_LAST_HEIGHT ):appendint_1( l_aLastHeight ):toString_0(), Self, Self:f_SET_LAST_SIZE_METHOD_NAME )
        Self:f_xOffset := JR_I32( l_aFullWidth - l_aLastWidth )
        Self:f_yOffset := JR_I32( l_aFullHeight - l_aLastHeight )
        Self:f_left := Self:f_scalableListener:getLeft_1( Self:f_xOffset )
        Self:f_top := Self:f_scalableListener:getTop_1( Self:f_yOffset )
        Self:f_full_0[ Self:f_WIDTH + 1 ] := l_aFullWidth
        Self:f_full_0[ Self:f_HEIGHT + 1 ] := l_aFullHeight
        Self:f_last_0[ Self:f_WIDTH + 1 ] := l_aLastWidth
        Self:f_lastHalf[ Self:f_WIDTH + 1 ] := (hb_bitShift( Self:f_last_0[ Self:f_WIDTH + 1 ], - hb_bitAnd( 1, 31 ) ))
        Self:f_last_0[ Self:f_HEIGHT + 1 ] := l_aLastHeight
        Self:f_lastHalf[ Self:f_HEIGHT + 1 ] := (hb_bitShift( Self:f_last_0[ Self:f_HEIGHT + 1 ], - hb_bitAnd( 1, 31 ) ))
        SWTJOGLProcessor_jcls():getInstance_0():setCustom_3( l_aLastWidth, l_aLastHeight, Self:f_ratio )
        ::add_1( Self:f_SET_LAST_SIZE_METHOD_NAME )
    RETURN NIL

    
METHOD isPortraitWH_2(l_lastWidth, l_lastHeight) CLASS DisplayInfoSingleton
        IF ( l_lastHeight > l_lastWidth )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isPortrait_0() CLASS DisplayInfoSingleton
        RETURN ::isPortraitWH_2( Self:f_last_0[ Self:f_WIDTH + 1 ], Self:f_last_0[ Self:f_HEIGHT + 1 ] )

    
METHOD add_1(l_reason) CLASS DisplayInfoSingleton
   LOCAL l_stringMaker
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_REASON ):append_1( l_reason ):toString_0(), Self, Self:f_FIRE_METHOD_NAME )
        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
        Self:f_logUtil:putF_3( ::toStringAppend_1( l_stringMaker ), Self, Self:f_FIRE_METHOD_NAME )
        Self:f_list:add_1( l_reason )
    RETURN NIL

    
METHOD process_0() CLASS DisplayInfoSingleton
   LOCAL jvcN83364, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_list:size_0() > 0 )
                ::processForced_0()
            ENDIF
            Self:f_list:clear_0()
        RECOVER USING jvcN83364
            IF ValType( jvcN83364 ) != "C"
                jvcN83364 := JR_Caught( jvcN83364 )
                IF JR_InstanceOf( jvcN83364, "Exception" )
                l_e := jvcN83364
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_FIRE_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN83364 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processForced_0() CLASS DisplayInfoSingleton
   LOCAL l_swtJOGLProcessor, jvcN83573, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_swtJOGLProcessor := SWTJOGLProcessor_jcls():getInstance_0()
            l_swtJOGLProcessor:clear_0()
            DisplayChangeEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_displayChangeEvent )
            LastDisplayChangeEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_displayChangeEvent )
            l_swtJOGLProcessor:onSurfaceChanged_0()
        RECOVER USING jvcN83573
            IF ValType( jvcN83573 ) != "C"
                jvcN83573 := JR_Caught( jvcN83573 )
                IF JR_InstanceOf( jvcN83573, "Exception" )
                l_e := jvcN83573
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_FIRE_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN83573 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_2(l_displayable, l_reason) CLASS DisplayInfoSingleton
   LOCAL l_aLastWidth, l_aLastHeight, l_aFullWidth, l_aFullHeight, l_stringMaker, l_features, l_openGLFeatureFactory, l_operatingSystemInterface
        l_aLastWidth := l_displayable:getWidth_0()
        l_aLastHeight := l_displayable:getHeight_0()
        l_aFullWidth := l_aLastWidth
        l_aFullHeight := l_aLastHeight
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        Self:f_logUtil:putF_3( l_stringMaker:append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( l_reason ):append_1( Self:f_LAST_WIDTH ):appendint_1( l_aLastWidth ):append_1( Self:f_LAST_HEIGHT ):appendint_1( l_aLastHeight ):append_1( Self:f_commonSeps:f_SPACE ):append_1( ::toString_0() ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
        IF ( ( l_aLastWidth > 0 ) .AND. ( l_aLastHeight > 0 ) )
            l_features := Features_jcls():getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
            IF ( ( ( ! l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL ) ) .OR. ( Self:f_last_0[ Self:f_WIDTH + 1 ] != l_aLastWidth ) ) .OR. ( Self:f_last_0[ Self:f_HEIGHT + 1 ] != l_aLastHeight ) )
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_UPDATE_FROM_ORIENTATION_CHANGE ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
                IF l_operatingSystemInterface:isOverScan_0()
                    l_aLastWidth := JR_IDiv( JR_I32( l_aLastWidth * l_operatingSystemInterface:getOverScanXPercent_0() ), 100 )
                    l_aLastHeight := JR_IDiv( JR_I32( l_aLastHeight * l_operatingSystemInterface:getOverScanYPercent_0() ), 100 )
                ENDIF
                IF l_operatingSystemInterface:isScalable_0()
                    IF ::isPortraitWH_2( l_aLastWidth, l_aLastHeight )
                        IF ( JR_F32( l_aLastHeight ) > Self:f_scaleLargestTo )
                            Self:f_displayRatio := JR_F32( JR_FDiv( Self:f_scaleLargestTo, JR_F32( l_aLastHeight ) ) )
                            Self:f_ratio := JR_F32( JR_FDiv( JR_F32( l_aLastHeight ), Self:f_scaleLargestTo ) )
                            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                            Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_ADJUSTING_FOR_SCALING_IN_PORTRAIT ):appendfloat_1( Self:f_displayRatio ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                            l_aLastWidth := JR_D2I( (JR_F32( JR_F32( l_aLastWidth ) * Self:f_displayRatio )) )
                            l_aLastHeight := JR_D2I( (JR_F32( JR_F32( l_aLastHeight ) * Self:f_displayRatio )) )
                            Self:f_scalableListener:scale_1( Self:f_ratio )
                        ELSE
                            Self:f_ratio := JR_F32( 1.0 )
                            Self:f_scalableListener:scale_1( Self:f_ratio )
                        ENDIF
                    ELSE
                        IF ( JR_F32( l_aLastWidth ) > Self:f_scaleLargestTo )
                            Self:f_displayRatio := JR_F32( JR_FDiv( Self:f_scaleLargestTo, JR_F32( l_aLastWidth ) ) )
                            Self:f_ratio := JR_F32( JR_FDiv( JR_F32( l_aLastWidth ), Self:f_scaleLargestTo ) )
                            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                            Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE ):appendfloat_1( Self:f_displayRatio ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                            l_aLastWidth := JR_D2I( (JR_F32( JR_F32( l_aLastWidth ) * Self:f_displayRatio )) )
                            l_aLastHeight := JR_D2I( (JR_F32( JR_F32( l_aLastHeight ) * Self:f_displayRatio )) )
                            Self:f_scalableListener:scale_1( Self:f_ratio )
                        ELSE
                            Self:f_ratio := JR_F32( 1.0 )
                            Self:f_scalableListener:scale_1( Self:f_ratio )
                        ENDIF
                    ENDIF
                ENDIF
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_UPDATE_FROM_ORIENTATION_CHANGE ):append_1( Self:f_LAST_WIDTH ):appendint_1( l_aLastWidth ):append_1( Self:f_LAST_HEIGHT ):appendint_1( l_aLastHeight ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                Self:f_xOffset := JR_I32( l_aFullWidth - l_aLastWidth )
                Self:f_yOffset := JR_I32( l_aFullHeight - l_aLastHeight )
                Self:f_left := Self:f_scalableListener:getLeft_1( Self:f_xOffset )
                Self:f_top := Self:f_scalableListener:getTop_1( Self:f_yOffset )
                Self:f_full_0[ Self:f_WIDTH + 1 ] := l_aFullWidth
                Self:f_full_0[ Self:f_HEIGHT + 1 ] := l_aFullHeight
                Self:f_last_0[ Self:f_WIDTH + 1 ] := l_aLastWidth
                Self:f_lastHalf[ Self:f_WIDTH + 1 ] := (hb_bitShift( Self:f_last_0[ Self:f_WIDTH + 1 ], - hb_bitAnd( 1, 31 ) ))
                Self:f_last_0[ Self:f_HEIGHT + 1 ] := l_aLastHeight
                Self:f_lastHalf[ Self:f_HEIGHT + 1 ] := (hb_bitShift( Self:f_last_0[ Self:f_HEIGHT + 1 ], - hb_bitAnd( 1, 31 ) ))
                SWTJOGLProcessor_jcls():getInstance_0():setCustom_3( l_aLastWidth, l_aLastHeight, Self:f_ratio )
                ::add_1( Self:f_commonStrings:f_UPDATE )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS DisplayInfoSingleton
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        RETURN ::toStringAppend_1( l_stringBuffer )

    
METHOD toStringAppend_1(l_stringBuffer) CLASS DisplayInfoSingleton
        l_stringBuffer:append_1( Self:f_DISPLAY_INFO )
        l_stringBuffer:append_1( Self:f_FULL_4 )
        l_stringBuffer:append_1( Self:f_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( Self:f_full_0[ Self:f_WIDTH + 1 ] )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_FULL_4 )
        l_stringBuffer:append_1( Self:f_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( Self:f_full_0[ Self:f_HEIGHT + 1 ] )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_LAST_4 )
        l_stringBuffer:append_1( Self:f_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( Self:f_last_0[ Self:f_WIDTH + 1 ] )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_LAST_4 )
        l_stringBuffer:append_1( Self:f_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( Self:f_last_0[ Self:f_HEIGHT + 1 ] )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_LAST_HALF )
        l_stringBuffer:append_1( Self:f_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( Self:f_lastHalf[ Self:f_WIDTH + 1 ] )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_LAST_HALF )
        l_stringBuffer:append_1( Self:f_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( Self:f_lastHalf[ Self:f_HEIGHT + 1 ] )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( IIF( ::isPortrait_0(), Self:f_PORTRAIT, Self:f_LANDSCAPE ) )
        RETURN l_stringBuffer:toString_0()

    
METHOD getTop_0() CLASS DisplayInfoSingleton
        RETURN Self:f_top

    
METHOD getLeft_0() CLASS DisplayInfoSingleton
        RETURN Self:f_left

    
METHOD getLastWidth_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0[ Self:f_WIDTH + 1 ]

    
METHOD getLastHeight_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0[ Self:f_HEIGHT + 1 ]

    
METHOD getLastHalfWidth_0() CLASS DisplayInfoSingleton
        RETURN Self:f_lastHalf[ Self:f_WIDTH + 1 ]

    
METHOD getLastHalfHeight_0() CLASS DisplayInfoSingleton
        RETURN Self:f_lastHalf[ Self:f_HEIGHT + 1 ]

    
METHOD getCustomLastWidth_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0[ Self:f_CUSTOM_WIDTH + 1 ]

    
METHOD getCustomLastHeight_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0[ Self:f_CUSTOM_HEIGHT + 1 ]

    
METHOD getRawLastWidth_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0[ Self:f_WIDTH + 1 ]

    
METHOD getRawLastHeight_0() CLASS DisplayInfoSingleton
        RETURN Self:f_last_0[ Self:f_HEIGHT + 1 ]

    
METHOD setCustom_2(l_width, l_height) CLASS DisplayInfoSingleton
        Self:f_last_0[ Self:f_CUSTOM_WIDTH + 1 ] := l_width
        Self:f_lastHalf[ Self:f_CUSTOM_WIDTH + 1 ] := (hb_bitShift( Self:f_last_0[ Self:f_CUSTOM_WIDTH + 1 ], - hb_bitAnd( 1, 31 ) ))
        Self:f_last_0[ Self:f_CUSTOM_HEIGHT + 1 ] := l_height
        Self:f_lastHalf[ Self:f_CUSTOM_HEIGHT + 1 ] := (hb_bitShift( Self:f_last_0[ Self:f_CUSTOM_HEIGHT + 1 ], - hb_bitAnd( 1, 31 ) ))
    RETURN NIL

    
METHOD setScalableListener_1(l_scalableListener) CLASS DisplayInfoSingleton
        Self:f_scalableListener := l_scalableListener
    RETURN NIL

    
METHOD getScalableListener_0() CLASS DisplayInfoSingleton
        RETURN Self:f_scalableListener

    
METHOD getRatio_0() CLASS DisplayInfoSingleton
        RETURN Self:f_ratio

    
METHOD getDisplayRatio_0() CLASS DisplayInfoSingleton
        RETURN Self:f_displayRatio

    
METHOD setOffset_2(l_left, l_top) CLASS DisplayInfoSingleton
        Self:f_left := l_left
    RETURN NIL

    
METHOD getxOffset_0() CLASS DisplayInfoSingleton
        RETURN Self:f_xOffset

    
METHOD getyOffset_0() CLASS DisplayInfoSingleton
        RETURN Self:f_yOffset



