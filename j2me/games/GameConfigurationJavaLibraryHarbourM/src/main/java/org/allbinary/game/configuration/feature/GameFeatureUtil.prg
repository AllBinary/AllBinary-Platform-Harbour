// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureUtil INHERIT JObject
   VAR f_logUtil
   VAR f_tsUtil
   VAR f_enumerationUtil
   VAR f_ON_GAME_FEATURE_CHANGE
   VAR f_GAME_FEATURE_CHANGED
   METHOD initFields_GameFeatureUtil()
   METHOD jinit_GameFeatureUtil_0()
   METHOD setDefault_1(l_choiceGroup)
   METHOD updateMultiple_1(l_choiceGroup)
   METHOD updateExclusiveForChoiceGroup_1(l_choiceGroup)
   METHOD isExclusive_1(l_itemLabel)
   METHOD updateExclusive_1(l_selectedChoiceLabel)
   METHOD updateExclusiveList_2(l_gameFeature, l_list)
ENDCLASS

CREATE CLASS GameFeatureUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameFeatureUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureUtil_jstatics
    ::f_instance := GameFeatureUtil():jinit_GameFeatureUtil_0()
   RETURN Self

METHOD initFields_GameFeatureUtil() CLASS GameFeatureUtil
   GameFeatureUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
    ::f_ON_GAME_FEATURE_CHANGE := e"onGameFeatureChange"
    ::f_GAME_FEATURE_CHANGED := e"Game Feature Changed: "
   RETURN Self

METHOD jinit_GameFeatureUtil_0() CLASS GameFeatureUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS GameFeatureUtil_jstatics
        RETURN GameFeatureUtil_jcls():f_instance

    
METHOD setDefault_1(l_choiceGroup) CLASS GameFeatureUtil
   LOCAL l_stringBuffer, l_METHOD_NAME, l_SELECTED_ARRAY_RETURN, l_SELECTED_SEP, l_selectedArray_return, l_total, l_features, l_index, jvforN75212, l_isSelected, l_selectedChoiceLabel, l_gameFeature
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_METHOD_NAME := e"setDefault"
        l_SELECTED_ARRAY_RETURN := e"selectedArray_return["
        l_SELECTED_SEP := e"] = "
        l_selectedArray_return := JR_NewArray( l_choiceGroup:size_0(), .F. )
        l_total := l_choiceGroup:getSelectedFlags_1( l_selectedArray_return )
        l_stringBuffer:append_1( e"Multiple Total Choices: " )
        l_stringBuffer:appendint_1( l_total )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
        l_features := Features_jcls():getInstance_0()
        l_index := 0
        jvforN75212 := .T.
        DO WHILE IIF( jvforN75212, ( jvforN75212 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_selectedArray_return ) ) )
            l_isSelected := l_selectedArray_return[ l_index + 1 ]
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_SELECTED_ARRAY_RETURN )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( l_SELECTED_SEP )
            l_stringBuffer:appendboolean_1( l_isSelected )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
            l_selectedChoiceLabel := l_choiceGroup:getString_1( l_index )
            l_gameFeature := Feature_jcls():getInstance_1( l_selectedChoiceLabel )
            IF l_features:isDefault_1( l_gameFeature )
                l_features:add_1( l_gameFeature )
                l_choiceGroup:setSelectedIndex_2( l_index, .T. )
            ELSE
                l_features:remove_1( l_gameFeature )
                l_choiceGroup:setSelectedIndex_2( l_index, .F. )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD updateMultiple_1(l_choiceGroup) CLASS GameFeatureUtil
   LOCAL l_stringBuffer, l_METHOD_NAME, l_SELECTED_ARRAY_RETURN, l_SELECTED_SEP, l_selectedArray_return, l_total, l_features, l_index, jvforN76315, l_isSelected, l_selectedChoiceLabel, l_gameFeature
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_METHOD_NAME := e"updateMultiple"
        l_SELECTED_ARRAY_RETURN := e"selectedArray_return["
        l_SELECTED_SEP := e"] = "
        l_selectedArray_return := JR_NewArray( l_choiceGroup:size_0(), .F. )
        l_total := l_choiceGroup:getSelectedFlags_1( l_selectedArray_return )
        l_stringBuffer:append_1( e"Multiple Total Choices: " )
        l_stringBuffer:appendint_1( l_total )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
        l_features := Features_jcls():getInstance_0()
        l_index := 0
        jvforN76315 := .T.
        DO WHILE IIF( jvforN76315, ( jvforN76315 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_selectedArray_return ) ) )
            l_isSelected := l_selectedArray_return[ l_index + 1 ]
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_SELECTED_ARRAY_RETURN )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( l_SELECTED_SEP )
            l_stringBuffer:appendboolean_1( l_isSelected )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
            l_selectedChoiceLabel := l_choiceGroup:getString_1( l_index )
            l_gameFeature := Feature_jcls():getInstance_1( l_selectedChoiceLabel )
            IF ( ( ! l_isSelected ) .AND. l_features:isFeature_1( l_gameFeature ) )
                l_features:remove_1( l_gameFeature )
            ELSEIF ( l_isSelected .AND. ( ! l_features:isFeature_1( l_gameFeature ) ) )
                l_features:add_1( l_gameFeature )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD updateExclusiveForChoiceGroup_1(l_choiceGroup) CLASS GameFeatureUtil
   LOCAL l_stringBuffer, l_METHOD_NAME, l_SELECTED_ARRAY_RETURN, l_SELECTED_SEP, l_selectedArray_return, l_total, l_index, jvforN77372, l_isSelected, l_selectedChoiceLabel
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_METHOD_NAME := e"updateExclusive"
        l_SELECTED_ARRAY_RETURN := e"selectedArray_return["
        l_SELECTED_SEP := e"] = "
        l_selectedArray_return := JR_NewArray( l_choiceGroup:size_0(), .F. )
        l_total := l_choiceGroup:getSelectedFlags_1( l_selectedArray_return )
        l_stringBuffer:append_1( e"Exclusive Total Choices: 1==" )
        l_stringBuffer:appendint_1( l_total )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
        l_index := 0
        jvforN77372 := .T.
        DO WHILE IIF( jvforN77372, ( jvforN77372 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_selectedArray_return ) ) )
            l_isSelected := l_selectedArray_return[ l_index + 1 ]
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_SELECTED_ARRAY_RETURN )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( l_SELECTED_SEP )
            l_stringBuffer:appendboolean_1( l_isSelected )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
            IF l_isSelected
                l_selectedChoiceLabel := l_choiceGroup:getString_1( l_index )
                ::updateExclusive_1( l_selectedChoiceLabel )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD isExclusive_1(l_itemLabel) CLASS GameFeatureUtil
   LOCAL l_enumeration, l_name
        l_enumeration := GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0():keys_0()
        l_name := NIL
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_name := Self:f_enumerationUtil:nextElement_1( l_enumeration )
            IF ( Self:f_tsUtil:compareTo_2( l_itemLabel, l_name ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD updateExclusive_1(l_selectedChoiceLabel) CLASS GameFeatureUtil
   LOCAL l_gameFeature, l_hashtable, l_objectArray, l_basicArrayList, l_anyType, l_size, l_index, jvforN78599
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_ITEM_LABEL ):append_1( l_selectedChoiceLabel ):toString_0(), Self, e"updateExclusive" )
        l_gameFeature := Feature_jcls():getInstance_1( l_selectedChoiceLabel )
        l_hashtable := GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0()
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
        l_basicArrayList := NIL
        l_anyType := NIL
        l_size := Len( l_objectArray )
        l_index := 0
        jvforN78599 := .T.
        DO WHILE IIF( jvforN78599, ( jvforN78599 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_objectArray[ l_index + 1 ]
            l_basicArrayList := l_hashtable:get_1( l_anyType )
            ::updateExclusiveList_2( l_gameFeature, l_basicArrayList )
        ENDDO
    RETURN NIL

    
METHOD updateExclusiveList_2(l_gameFeature, l_list) CLASS GameFeatureUtil
   LOCAL l_features, l_addIndex, l_size, l_index, jvforN79043
        IF l_list:contains_1( l_gameFeature )
            l_features := Features_jcls():getInstance_0()
            l_addIndex := l_list:indexOf_1( l_gameFeature )
            l_size := l_list:size_0()
            l_index := 0
            jvforN79043 := .T.
            DO WHILE IIF( jvforN79043, ( jvforN79043 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                IF ( l_addIndex != l_index )
                    l_features:remove_1( l_list:f_objectArray[ l_index + 1 ] )
                ELSE
                    l_features:add_1( l_list:f_objectArray[ l_index + 1 ] )
                ENDIF
            ENDDO
        ENDIF
    RETURN NIL



