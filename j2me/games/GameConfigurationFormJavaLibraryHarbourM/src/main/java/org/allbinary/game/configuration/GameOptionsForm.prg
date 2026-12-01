// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameOptionsForm INHERIT CommandForm
   VAR f_meUtil
   METHOD initFields_GameOptionsForm()
   METHOD jinit_GameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD closeClientInformation_1(l_abeClientInformation)
   METHOD addTextFieldsIfSimulated_0()
   METHOD addTextFields_0()
   METHOD addConfiguration_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD save_1(l_abeClientInformation)
ENDCLASS

CREATE CLASS GameOptionsForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameOptionsForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameOptionsForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameOptionsForm_jstatics
   RETURN Self

METHOD initFields_GameOptionsForm() CLASS GameOptionsForm
   GameOptionsForm_jcls()
    ::f_meUtil := MIDPUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS GameOptionsForm
   LOCAL l_gameFeatureFormUtil
        ::CommandForm:jinit_CommandForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_GameOptionsForm()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::addConfiguration_0()
        l_gameFeatureFormUtil := GameFeatureFormUtil_jcls():getInstance_0()
        l_gameFeatureFormUtil:addChoiceGroup_3( Self, GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0(), Choice_jcls():f_EXCLUSIVE )
        l_gameFeatureFormUtil:addChoiceGroup_3( Self, GameFeatureChoiceGroups_jcls():getMultipleInstance_0():get_0(), Choice_jcls():f_MULTIPLE )
        ::initCommands_1( l_commandListener )
        ::setItemStateListener_1( GameFeatureItemStateListener():jinit_GameFeatureItemStateListener_1( Self ) )
        ::addTextFieldsIfSimulated_0()
   RETURN Self

    
METHOD closeClientInformation_1(l_abeClientInformation) CLASS GameOptionsForm
        ::CommandForm:close_0()
        ::save_1( l_abeClientInformation )
    RETURN NIL

    
METHOD addTextFieldsIfSimulated_0() CLASS GameOptionsForm
   LOCAL l_key, l_hashtable, l_listCanBeNull, l_list
        l_key := OrientationData_jcls():getInstance_0():f_ORIENTATION_SENSOR_INPUT
        l_hashtable := GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0()
        IF ( l_hashtable != NIL )
            l_listCanBeNull := l_hashtable:get_1( l_key )
            IF ( l_listCanBeNull != NIL )
                l_list := l_listCanBeNull
                IF l_list:contains_1( SensorFeatureFactory_jcls():getInstance_0():f_SIMULATED_ORIENTATION_SENSORS )
                    ::addTextFields_0()
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD addTextFields_0() CLASS GameOptionsForm
   LOCAL l_hashtable, l_size, l_objectArray, l_gameConfigurationTextInput, l_textField, l_index, jvforN82428
        l_hashtable := GameConfigurationTextInput_jcls():getHashtable_0()
        l_size := l_hashtable:size_0()
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
        l_gameConfigurationTextInput := NIL
        l_textField := NIL
        l_index := 0
        jvforN82428 := .T.
        DO WHILE IIF( jvforN82428, ( jvforN82428 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameConfigurationTextInput := l_hashtable:get_1( l_objectArray[ l_index + 1 ] )
            l_textField := TextField():jinit_TextField_4( l_gameConfigurationTextInput:getLabel_0(), l_gameConfigurationTextInput:getText_0(), 30, TextField_jcls():f_ANY )
            Self:f_meUtil:appendItem_2( Self, l_textField )
        ENDDO
    RETURN NIL

    
METHOD addConfiguration_0() CLASS GameOptionsForm
   LOCAL l_METHOD_NAME, l_NAME, l_list, l_GAUGE_CHANGE, l_stringMaker, l_size, l_gameConfiguration, l_gauge, l_index, jvforN83067
        l_METHOD_NAME := e"addConfiguration"
        l_NAME := e"Name: "
        l_list := GameConfigurationSingleton_jcls():getInstance_0():getOptionsBasicArrayList_0()
        l_GAUGE_CHANGE := MyCommandsFactory_jcls():getInstance_0():f_GAUGE_CHANGE
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_size := l_list:size_0()
        l_gameConfiguration := NIL
        l_gauge := NIL
        l_index := 0
        jvforN83067 := .T.
        DO WHILE IIF( jvforN83067, ( jvforN83067 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameConfiguration := l_list:f_objectArray[ l_index + 1 ]
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            Self:f_logUtil:putF_3( l_stringMaker:append_1( l_NAME ):append_1( l_gameConfiguration:toString_0() ):toString_0(), Self, l_METHOD_NAME )
            l_gauge := GameConfigurationGauge():jinit_GameConfigurationGauge_1( l_gameConfiguration )
            l_gauge:setDefaultCommand_1( l_GAUGE_CHANGE )
            l_gauge:setItemCommandListener_1( GameFeatureItemCommandListener():jinit_GameFeatureItemCommandListener_1( Self ) )
            Self:f_meUtil:appendItem_2( Self, l_gauge )
        ENDDO
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS GameOptionsForm
   LOCAL l_gameCommandsFactory
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        ::removeAllCommands_0()
        ::addCommand_1( l_gameCommandsFactory:f_CLOSE_OPTIONS )
        ::addCommand_1( l_gameCommandsFactory:f_DEFAULT_OPTIONS )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD save_1(l_abeClientInformation) CLASS GameOptionsForm
   LOCAL l_size, l_item, l_index, jvforN83810, l_hashtable, l_SCALE, l_keyValuePersistance, l_list, l_size2, l_integer, jvforN84587
        l_size := ::size_0()
        l_item := NIL
        l_index := 0
        jvforN83810 := .T.
        DO WHILE IIF( jvforN83810, ( jvforN83810 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := ::get_1( l_index )
            IF JR_InstanceOf( l_item, "GameConfigurationGauge" )
                GameConfigurationUtil_jcls():getInstance_0():update_1( l_item )
            ELSEIF JR_InstanceOf( l_item, "TextField" )
                GameConfigurationTextInput_jcls():update_1( l_item )
            ENDIF
        ENDDO
        GameConfigurationUtil_jcls():getInstance_0():updateCompetitionValue_0()
        l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_SCALE := GameConfigurationCentral_jcls():getInstance_0():f_SCALE
        l_hashtable:put_2( l_SCALE:getName_0(), Integer_jcls():toString_1( l_SCALE:getValue_0():intValue_0() ) )
        l_keyValuePersistance := GameConfigurationPersistanceSingleton_jcls():getInstance_0()
        l_keyValuePersistance:clear_0()
        l_keyValuePersistance:loadAll_1( l_abeClientInformation )
        l_list := l_keyValuePersistance:getIds_0()
        l_keyValuePersistance:save_2( l_abeClientInformation, l_hashtable )
        l_size2 := l_list:size_0()
        l_integer := NIL
        l_index := 0
        jvforN84587 := .T.
        DO WHILE IIF( jvforN84587, ( jvforN84587 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_integer := l_list:f_objectArray[ l_index + 1 ]
            l_keyValuePersistance:delete_2( l_abeClientInformation, l_integer:intValue_0() )
        ENDDO
    RETURN NIL



