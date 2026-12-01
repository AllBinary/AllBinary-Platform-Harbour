// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS InGameFeatures INHERIT Init
   METHOD initFields_InGameFeatures()
   METHOD jinit_InGameFeatures_0()
   METHOD init_0()
   METHOD addToInGameMenu_0()
   METHOD isAny_0()
ENDCLASS

CREATE CLASS InGameFeatures_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InGameFeatures_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InGameFeatures_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InGameFeatures_jstatics
   RETURN Self

METHOD initFields_InGameFeatures() CLASS InGameFeatures
   InGameFeatures_jcls()
   RETURN Self

METHOD jinit_InGameFeatures_0() CLASS InGameFeatures
   ::Init:jinit_Init_0()
   ::initFields_InGameFeatures()
   RETURN Self

    
METHOD init_0() CLASS InGameFeatures
   LOCAL l_LABEL, l_orientationData, l_exclusiveOrientationSensorVector, l_inGameFeatureChoiceGroups, l_inGameExclusiveOrientationSens_0a3cc681fc, l_inGameExclusiveOrientationSensorVector, l_features, l_exclusiveScreenButtonsVector, l_touchFeatureFactory
        l_LABEL := e"Screen Buttons"
        l_orientationData := OrientationData_jcls():getInstance_0()
        l_exclusiveOrientationSensorVector := GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0():get_1( l_orientationData:f_ORIENTATION_SENSOR_INPUT )
        l_inGameFeatureChoiceGroups := InGameFeatureChoiceGroups_jcls():getExclusiveInstance_0()
        IF ( l_exclusiveOrientationSensorVector != NIL )
            l_inGameExclusiveOrientationSens_0a3cc681fc := l_inGameFeatureChoiceGroups:get_0():get_1( l_orientationData:f_ORIENTATION_SENSOR_INPUT )
            IF ( l_inGameExclusiveOrientationSens_0a3cc681fc == NIL )
                ::addToInGameMenu_0()
            ELSE
                l_inGameExclusiveOrientationSensorVector := l_inGameExclusiveOrientationSens_0a3cc681fc
                IF ( l_inGameExclusiveOrientationSensorVector:size_0() == 0 )
                    ::addToInGameMenu_0()
                ENDIF
            ENDIF
        ENDIF
        l_features := Features_jcls():getInstance_0()
        IF ( ( l_features:isFeature_1( TouchFeatureFactory_jcls():getInstance_0():f_SHOW_SCREEN_BUTTONS ) .OR. l_features:isFeature_1( TouchFeatureFactory_jcls():getInstance_0():f_AUTO_HIDE_SHOW_SCREEN_BUTTONS ) ) .OR. l_features:isFeature_1( TouchFeatureFactory_jcls():getInstance_0():f_HIDE_SCREEN_BUTTONS ) )
            l_exclusiveScreenButtonsVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_touchFeatureFactory := TouchFeatureFactory_jcls():getInstance_0()
            l_exclusiveScreenButtonsVector:add_1( l_touchFeatureFactory:f_AUTO_HIDE_SHOW_SCREEN_BUTTONS )
            l_exclusiveScreenButtonsVector:add_1( l_touchFeatureFactory:f_SHOW_SCREEN_BUTTONS )
            l_exclusiveScreenButtonsVector:add_1( l_touchFeatureFactory:f_HIDE_SCREEN_BUTTONS )
            l_inGameFeatureChoiceGroups:add_2( l_LABEL, l_exclusiveScreenButtonsVector )
        ENDIF
    RETURN NIL

    
METHOD addToInGameMenu_0() CLASS InGameFeatures
   LOCAL l_orientationData, l_inGameExclusiveOrientationSensorVector
        l_orientationData := OrientationData_jcls():getInstance_0()
        l_inGameExclusiveOrientationSensorVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_inGameExclusiveOrientationSensorVector:add_1( SensorFeatureFactory_jcls():getInstance_0():f_ORIENTATION_SENSORS )
        l_inGameExclusiveOrientationSensorVector:add_1( SensorFeatureFactory_jcls():getInstance_0():f_NO_ORIENTATION )
        InGameFeatureChoiceGroups_jcls():getExclusiveInstance_0():add_2( l_orientationData:f_ORIENTATION_SENSOR_INPUT, l_inGameExclusiveOrientationSensorVector )
    RETURN NIL

    
METHOD isAny_0() CLASS InGameFeatures
   LOCAL l_features, l_touchFeatureFactory, l_exclusiveOrientationSensorVector
        l_features := Features_jcls():getInstance_0()
        l_touchFeatureFactory := TouchFeatureFactory_jcls():getInstance_0()
        IF ( ( l_features:isFeature_1( l_touchFeatureFactory:f_SHOW_SCREEN_BUTTONS ) .OR. l_features:isFeature_1( l_touchFeatureFactory:f_AUTO_HIDE_SHOW_SCREEN_BUTTONS ) ) .OR. l_features:isFeature_1( l_touchFeatureFactory:f_HIDE_SCREEN_BUTTONS ) )
            RETURN .T.
        ENDIF
        l_exclusiveOrientationSensorVector := GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0():get_1( OrientationData_jcls():getInstance_0():f_ORIENTATION_SENSOR_INPUT )
        IF ( l_exclusiveOrientationSensorVector != NIL )
            RETURN .T.
        ENDIF
        RETURN .F.



