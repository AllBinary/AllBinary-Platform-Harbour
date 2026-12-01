// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS Features INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_list
   VAR f_defaultList
   METHOD initFields_Features()
   METHOD jinit_Features_0()
   METHOD addDefault_1(l_gameFeature)
   METHOD add_1(l_gameFeature)
   METHOD removeDefault_1(l_gameFeature)
   METHOD remove_1(l_gameFeature)
   METHOD init_0()
   METHOD isDefault_1(l_gameFeature)
   METHOD isFeature_1(l_gameFeature)
   METHOD toggle_1(l_gameFeature)
ENDCLASS

CREATE CLASS Features_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Features_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Features_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Features_jstatics
    ::f_SINGLETON := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_Features() CLASS Features
   Features_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS Features_jstatics
        IF ( JR_Eq( Features_jcls():f_SINGLETON, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            Features_jcls():f_SINGLETON := Features():jinit_Features_0()
        ENDIF
        RETURN Features_jcls():f_SINGLETON

    
METHOD jinit_Features_0() CLASS Features
   ::JObject:jinit_JObject_0()
   ::initFields_Features()
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_defaultList := BasicArrayListD():jinit_BasicArrayListD_0()
        ::init_0()
   RETURN Self

    
METHOD addDefault_1(l_gameFeature) CLASS Features
        ::add_1( l_gameFeature )
        IF ( ! Self:f_defaultList:contains_1( l_gameFeature ) )
            Self:f_defaultList:add_1( l_gameFeature )
        ENDIF
    RETURN NIL

    
METHOD add_1(l_gameFeature) CLASS Features
        IF ( ! Self:f_list:contains_1( l_gameFeature ) )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( l_gameFeature:toString_0() ):toString_0(), Self, Self:f_commonStrings:f_ADD )
            Self:f_list:add_1( l_gameFeature )
            GameFeatureEventHandler_jcls():getInstance_0():fireEvent_1( GameFeatureEvent():jinit_GameFeatureEvent_2( l_gameFeature, l_gameFeature:toString_0() ) )
        ENDIF
    RETURN NIL

    
METHOD removeDefault_1(l_gameFeature) CLASS Features
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( l_gameFeature:toString_0() ):toString_0(), Self, e"removeDefault" )
        ::remove_1( l_gameFeature )
        Self:f_defaultList:remove_1( l_gameFeature )
    RETURN NIL

    
METHOD remove_1(l_gameFeature) CLASS Features
        IF Self:f_list:contains_1( l_gameFeature )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_REMOVE )
            Self:f_list:remove_1( l_gameFeature )
            GameFeatureEventHandler_jcls():getInstance_0():fireEvent_1( GameFeatureEvent():jinit_GameFeatureEvent_2( l_gameFeature, l_gameFeature:toString_0() ) )
        ENDIF
    RETURN NIL

    
METHOD init_0() CLASS Features
   LOCAL l_gameFeatureFactory, l_inputFeatureFactory, l_sensorFeatureFactory, l_touchFeatureFactory, l_operatingSystemInterface, jvcN71031, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
            l_inputFeatureFactory := InputFeatureFactory_jcls():getInstance_0()
            l_sensorFeatureFactory := SensorFeatureFactory_jcls():getInstance_0()
            l_touchFeatureFactory := TouchFeatureFactory_jcls():getInstance_0()
            ::addDefault_1( l_gameFeatureFactory:f_ARTIFICIAL_INTELLEGENCE_PROCESSOR )
            ::addDefault_1( l_gameFeatureFactory:f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR )
            ::addDefault_1( l_gameFeatureFactory:f_GAME_INPUT_LAYER_PROCESSOR )
            ::addDefault_1( l_gameFeatureFactory:f_TICKABLE_LAYER_PROCESSOR )
            ::addDefault_1( l_inputFeatureFactory:f_MULTI_KEY_PRESS )
            ::addDefault_1( l_inputFeatureFactory:f_REMOVE_DUPLICATE_KEY_PRESSES )
            ::addDefault_1( l_gameFeatureFactory:f_SCREEN_SHAKE )
            ::addDefault_1( l_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION )
            l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
            IF l_operatingSystemInterface:isOverScan_0()
                ::addDefault_1( l_sensorFeatureFactory:f_NO_ORIENTATION )
                ::addDefault_1( l_touchFeatureFactory:f_HIDE_SCREEN_BUTTONS )
            ELSE
                ::addDefault_1( l_sensorFeatureFactory:f_ORIENTATION_SENSORS )
                ::addDefault_1( l_touchFeatureFactory:f_AUTO_HIDE_SHOW_SCREEN_BUTTONS )
            ENDIF
            ::addDefault_1( l_touchFeatureFactory:f_TOUCH_ENABLED )
            ::addDefault_1( MainFeatureFactory_jcls():getInstance_0():f_FULL_SCREEN )
            ::addDefault_1( MainFeatureFactory_jcls():getInstance_0():f_LOAD_ONDEMAND )
        RECOVER USING jvcN71031
            IF ValType( jvcN71031 ) != "C"
                jvcN71031 := JR_Caught( jvcN71031 )
                IF JR_InstanceOf( jvcN71031, "Exception" )
                l_e := jvcN71031
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN71031 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isDefault_1(l_gameFeature) CLASS Features
        RETURN Self:f_defaultList:contains_1( l_gameFeature )

    
METHOD isFeature_1(l_gameFeature) CLASS Features
        RETURN Self:f_list:contains_1( l_gameFeature )

    
METHOD toggle_1(l_gameFeature) CLASS Features
        IF ::isFeature_1( l_gameFeature )
            ::remove_1( l_gameFeature )
        ELSE
            ::add_1( l_gameFeature )
        ENDIF
    RETURN NIL



