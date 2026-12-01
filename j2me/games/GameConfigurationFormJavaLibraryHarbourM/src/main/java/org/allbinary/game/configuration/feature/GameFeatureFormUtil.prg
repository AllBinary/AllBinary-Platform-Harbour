// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureFormUtil INHERIT JObject
   VAR f_logUtil
   VAR f_meUtil
   METHOD initFields_GameFeatureFormUtil()
   METHOD jinit_GameFeatureFormUtil_0()
   METHOD getChoiceGroup_3(l_hashtable, l_name, l_option)
   METHOD addChoiceGroup_3(l_form, l_hashtable, l_option)
   METHOD setDefault_1(l_form)
ENDCLASS

CREATE CLASS GameFeatureFormUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameFeatureFormUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureFormUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureFormUtil_jstatics
    ::f_instance := GameFeatureFormUtil():jinit_GameFeatureFormUtil_0()
   RETURN Self

METHOD initFields_GameFeatureFormUtil() CLASS GameFeatureFormUtil
   GameFeatureFormUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_meUtil := MIDPUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_GameFeatureFormUtil_0() CLASS GameFeatureFormUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureFormUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS GameFeatureFormUtil_jstatics
        RETURN GameFeatureFormUtil_jcls():f_instance

    
METHOD getChoiceGroup_3(l_hashtable, l_name, l_option) CLASS GameFeatureFormUtil
   LOCAL l_stringMaker, l_choiceGroup, l_list, l_features, l_ADD_CHOICE, l_GET_CHOICE_GROUP, l_size, l_index, jvforN80681, l_gameFeature
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_choiceGroup := ChoiceGroup():jinit_ChoiceGroup_4( l_name, l_option, StringUtil_jcls():getInstance_0():getArrayInstance_0(), NullImage_jcls():f_NULL_IMAGE_ARRAY )
        l_list := l_hashtable:get_1( l_name )
        l_features := Features_jcls():getInstance_0()
        l_ADD_CHOICE := e": Adding Choice: "
        l_GET_CHOICE_GROUP := e"getChoiceGroup"
        l_size := l_list:size_0()
        l_index := 0
        jvforN80681 := .T.
        DO WHILE IIF( jvforN80681, ( jvforN80681 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameFeature := l_list:f_objectArray[ l_index + 1 ]
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            Self:f_logUtil:putF_3( l_stringMaker:append_1( l_name ):append_1( l_ADD_CHOICE ):append_1( l_gameFeature:toString_0() ):toString_0(), Self, l_GET_CHOICE_GROUP )
            l_choiceGroup:append_2( l_gameFeature:toString_0(), NullImage_jcls():f_NULL_IMAGE )
            IF l_features:isFeature_1( l_gameFeature )
                l_choiceGroup:setSelectedIndex_2( l_index, .T. )
            ENDIF
        ENDDO
        RETURN l_choiceGroup

    
METHOD addChoiceGroup_3(l_form, l_hashtable, l_option) CLASS GameFeatureFormUtil
   LOCAL l_stringMaker, l_ADDING_CHOICE_GROUP, l_ADD_CHOICE_GROUP, l_size, l_objectArray, l_name, l_index, jvforN81499
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_ADDING_CHOICE_GROUP := e"Adding Choice Group: "
        l_ADD_CHOICE_GROUP := e"addChoiceGroup"
        l_size := l_hashtable:size_0()
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
        l_name := NIL
        l_index := 0
        jvforN81499 := .T.
        DO WHILE IIF( jvforN81499, ( jvforN81499 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_name := l_objectArray[ l_index + 1 ]
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            Self:f_logUtil:putF_3( l_stringMaker:append_1( l_ADDING_CHOICE_GROUP ):append_1( l_name ):toString_0(), Self, l_ADD_CHOICE_GROUP )
            Self:f_meUtil:appendItem_2( l_form, ::getChoiceGroup_3( l_hashtable, l_name, l_option ) )
        ENDDO
    RETURN NIL

    
METHOD setDefault_1(l_form) CLASS GameFeatureFormUtil
   LOCAL l_size, l_index, jvforN81990, l_item
        l_size := l_form:size_0()
        l_index := 0
        jvforN81990 := .T.
        DO WHILE IIF( jvforN81990, ( jvforN81990 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_form:get_1( l_index )
            IF JR_InstanceOf( l_item, "GameConfigurationGauge" )
                GameConfigurationUtil_jcls():getInstance_0():setDefault_1( l_item )
            ELSEIF JR_InstanceOf( l_item, "ChoiceGroup" )
                GameFeatureUtil_jcls():getInstance_0():setDefault_1( l_item )
            ENDIF
        ENDDO
    RETURN NIL



