// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureItemStateListener INHERIT JObject
   VAR f_logUtil
   VAR f_gameOptionsForm
   MESSAGE initFields_GameFeatureItemStateListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GameFeatureItemStateListener_1 METHOD jm2(l_gameOptionsForm)
   METHOD itemStateChanged_1(l_item)
ENDCLASS

CREATE CLASS GameFeatureItemStateListener_jstatics
   VAR f_toggleList
   METHOD jclinit()
   METHOD add_1(l_gameFeature)
ENDCLASS

FUNCTION GameFeatureItemStateListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureItemStateListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureItemStateListener_jstatics
    ::f_toggleList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jm1() CLASS GameFeatureItemStateListener
   GameFeatureItemStateListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GameFeatureItemStateListener
   RETURN " ItemStateListener " + ::JObject:jifaces()

    
METHOD jm2(l_gameOptionsForm) CLASS GameFeatureItemStateListener
   LOCAL l_gameFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureItemStateListener()
        Self:f_gameOptionsForm := l_gameOptionsForm
        l_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_ARTIFICIAL_INTELLEGENCE_PROCESSOR )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_DAMAGE_FLOATERS )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_DROPPED_ITEMS )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_GAME_INPUT_LAYER_PROCESSOR )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_HEALTH_BARS )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_SOUND )
        GameFeatureItemStateListener_jcls():add_1( l_gameFeatureFactory:f_TICKABLE_LAYER_PROCESSOR )
   RETURN Self

    
METHOD add_1(l_gameFeature) CLASS GameFeatureItemStateListener_jstatics
        IF ( ! GameFeatureItemStateListener_jcls():f_toggleList:contains_1( l_gameFeature ) )
            GameFeatureItemStateListener_jcls():f_toggleList:add_1( l_gameFeature )
        ENDIF
    RETURN NIL

    
METHOD itemStateChanged_1(l_item) CLASS GameFeatureItemStateListener
   LOCAL l_itemLabel, l_gameFeatureUtil, jvcN80212, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_itemLabel := l_item:getLabel_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_ITEM_LABEL ):append_1( l_itemLabel ):toString_0(), Self, e"itemStateChanged" )
            IF JR_InstanceOf( l_item, "GameConfigurationGauge" )
                GameConfigurationUtil_jcls():getInstance_0():change_2( Self:f_gameOptionsForm, l_item )
            ELSEIF JR_InstanceOf( l_item, "ChoiceGroup" )
                l_gameFeatureUtil := GameFeatureUtil_jcls():getInstance_0()
                IF l_gameFeatureUtil:isExclusive_1( l_itemLabel )
                    l_gameFeatureUtil:updateExclusiveForChoiceGroup_1( l_item )
                ELSE
                    l_gameFeatureUtil:updateMultiple_1( l_item )
                ENDIF
            ENDIF
        RECOVER USING jvcN80212
            IF ValType( jvcN80212 ) != "C"
                jvcN80212 := JR_Caught( jvcN80212 )
                IF JR_InstanceOf( jvcN80212, "Exception" )
                l_e := jvcN80212
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"itemStateChanged", l_e )
                ELSE
                    Break( jvcN80212 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



