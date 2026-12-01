// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping
#include "hbclass.ch"

CREATE CLASS InputMapping INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_hashtable
   VAR f_mappedList
   METHOD initFields_InputMapping()
   METHOD jinit_InputMapping_0()
   METHOD getTotalMapped_0()
   METHOD isDefaultNew_0()
   METHOD getDefault_0()
   METHOD removeAll_0()
   METHOD remove_2(l_input, l_mappedToInput)
   METHOD addMapping_1(l_inputToGameKeyMapping)
   METHOD add_2(l_input, l_mappedToInput)
   METHOD isMapped_1(l_input)
   METHOD getMappedInput_1(l_id)
   METHOD getHashtable_0()
ENDCLASS

CREATE CLASS InputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputMapping_jstatics
   RETURN Self

METHOD initFields_InputMapping() CLASS InputMapping
   InputMapping_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_mappedList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_InputMapping_0() CLASS InputMapping
   ::JObject:jinit_JObject_0()
   ::initFields_InputMapping()
   RETURN Self

    
METHOD getTotalMapped_0() CLASS InputMapping
        RETURN Self:f_hashtable:size_0()

    
METHOD isDefaultNew_0() CLASS InputMapping
        RETURN .F.

    
METHOD getDefault_0() CLASS InputMapping
        RETURN InputToGameKeyMapping_jcls():getNullInstance_0()

    
METHOD removeAll_0() CLASS InputMapping
        Self:f_hashtable:clear_0()
        Self:f_mappedList:clear_0()
    RETURN NIL

    
METHOD remove_2(l_input, l_mappedToInput) CLASS InputMapping
   LOCAL l_stringBuffer, l_stringUtil, l_list
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL )
        l_stringBuffer:append_1( l_stringUtil:toString_1( l_input ) )
        l_stringBuffer:append_1( e" == " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( l_mappedToInput ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"InputMapping::remove" )
        l_list := ::getMappedInput_1( l_input )
        IF l_list:contains_1( l_mappedToInput )
            l_list:remove_1( l_mappedToInput )
            Self:f_mappedList:remove_1( l_mappedToInput )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"Removed: " )
            l_stringBuffer:append_1( l_stringUtil:toString_1( l_input ) )
            l_stringBuffer:append_1( e" == " )
            l_stringBuffer:append_1( l_stringUtil:toString_1( l_mappedToInput ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"InputMapping::remove" )
        ELSE
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"Not Deleted: " )
            l_stringBuffer:append_1( l_stringUtil:toString_1( l_input ) )
            l_stringBuffer:append_1( e" == " )
            l_stringBuffer:append_1( l_stringUtil:toString_1( l_mappedToInput ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"InputMapping::remove" )
        ENDIF
    RETURN NIL

    
METHOD addMapping_1(l_inputToGameKeyMapping) CLASS InputMapping
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD add_2(l_input, l_mappedToInput) CLASS InputMapping
   LOCAL l_list
        l_list := ::getMappedInput_1( l_input )
        IF ( ! l_list:contains_1( l_mappedToInput ) )
            l_list:add_1( l_mappedToInput )
            Self:f_mappedList:add_1( l_mappedToInput )
        ENDIF
    RETURN NIL

    
METHOD isMapped_1(l_input) CLASS InputMapping
        RETURN Self:f_mappedList:contains_1( l_input )

    
METHOD getMappedInput_1(l_id) CLASS InputMapping
   LOCAL l_mappingInputCanBeNullList, l_list
        l_mappingInputCanBeNullList := Self:f_hashtable:get_1( l_id )
        IF ( l_mappingInputCanBeNullList == NIL )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_hashtable:put_2( l_id, l_list )
            RETURN l_list
        ENDIF
        RETURN l_mappingInputCanBeNullList

    
METHOD getHashtable_0() CLASS InputMapping
        RETURN Self:f_hashtable



