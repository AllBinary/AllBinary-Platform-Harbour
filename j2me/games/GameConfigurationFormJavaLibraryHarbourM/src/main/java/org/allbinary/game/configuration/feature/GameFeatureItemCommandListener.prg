// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureItemCommandListener INHERIT JObject
   VAR f_logUtil
   VAR f_gameOptionsForm
   MESSAGE initFields_GameFeatureItemCommandListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GameFeatureItemCommandListener_1 METHOD jm2(l_gameOptionsForm)
   METHOD commandAction_2(l_command, l_item)
ENDCLASS

CREATE CLASS GameFeatureItemCommandListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFeatureItemCommandListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureItemCommandListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureItemCommandListener_jstatics
   RETURN Self

METHOD jm1() CLASS GameFeatureItemCommandListener
   GameFeatureItemCommandListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GameFeatureItemCommandListener
   RETURN " ItemCommandListener " + ::JObject:jifaces()

    
METHOD jm2(l_gameOptionsForm) CLASS GameFeatureItemCommandListener
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureItemCommandListener()
        Self:f_gameOptionsForm := l_gameOptionsForm
   RETURN Self

    
METHOD commandAction_2(l_command, l_item) CLASS GameFeatureItemCommandListener
   LOCAL l_itemLabel, jvcN77252, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_itemLabel := l_item:getLabel_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_ITEM_LABEL ):append_1( l_itemLabel ):toString_0(), Self, MidletStrings_jcls():getInstance_0():f_COMMAND_ACTION )
            IF JR_InstanceOf( l_item, "GameConfigurationGauge" )
                GameConfigurationUtil_jcls():getInstance_0():change_2( Self:f_gameOptionsForm, l_item )
            ENDIF
        RECOVER USING jvcN77252
            IF ValType( jvcN77252 ) != "C"
                jvcN77252 := JR_Caught( jvcN77252 )
                IF JR_InstanceOf( jvcN77252, "Exception" )
                l_e := jvcN77252
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, MidletStrings_jcls():getInstance_0():f_COMMAND_ACTION, l_e )
                ELSE
                    Break( jvcN77252 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



