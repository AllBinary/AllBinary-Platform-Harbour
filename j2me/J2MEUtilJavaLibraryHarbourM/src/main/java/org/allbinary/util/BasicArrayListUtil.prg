// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS BasicArrayListUtil INHERIT JObject
   VAR f_NULL_ARRAY_OF_ARRAY
   VAR f_myRandomFactory
   VAR f_immutableInstance
   METHOD initFields_BasicArrayListUtil()
   METHOD jinit_BasicArrayListUtil_0()
   METHOD getRandom_1(l_list)
   METHOD getRandomIndex_1(l_list)
   METHOD reverse_1(l_list)
   METHOD log_1(l_list)
   METHOD getImmutableInstance_0()
ENDCLASS

CREATE CLASS BasicArrayListUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION BasicArrayListUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListUtil_jstatics
    ::f_instance := BasicArrayListUtil():jinit_BasicArrayListUtil_0()
   RETURN Self

METHOD initFields_BasicArrayListUtil() CLASS BasicArrayListUtil
   BasicArrayListUtil_jcls()
    ::f_NULL_ARRAY_OF_ARRAY := JR_NewArray2( 0, 0, NIL )
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
    ::f_immutableInstance := ImmutableBasicArrayList():jinit_ImmutableBasicArrayList_2( e"Immutable", 0 )
   RETURN Self

METHOD jinit_BasicArrayListUtil_0() CLASS BasicArrayListUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicArrayListUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicArrayListUtil_jstatics
        RETURN BasicArrayListUtil_jcls():f_instance

    
METHOD getRandom_1(l_list) CLASS BasicArrayListUtil
   LOCAL l_i_random
        l_i_random := ::getRandomIndex_1( l_list )
        RETURN l_list:f_objectArray[ l_i_random + 1 ]

    
METHOD getRandomIndex_1(l_list) CLASS BasicArrayListUtil
        RETURN Self:f_myRandomFactory:getAbsoluteNextInt_1( l_list:size_0() )

    
METHOD reverse_1(l_list) CLASS BasicArrayListUtil
   LOCAL l_lastMinusOneIndex, l_temp, l_size, l_secondSwapIndex, l_index, jvforN68135
        l_lastMinusOneIndex := JR_I32( l_list:size_0() - 2 )
        l_temp := NIL
        l_size := JR_IDiv( l_lastMinusOneIndex, 2 )
        l_secondSwapIndex := 0
        l_index := 0
        jvforN68135 := .T.
        DO WHILE IIF( jvforN68135, ( jvforN68135 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_size ) )
            l_secondSwapIndex := JR_I32( l_lastMinusOneIndex - l_index )
            l_temp := l_list:removeAt_1( l_index )
            l_list:addAt_2( l_index, l_list:removeAt_1( l_secondSwapIndex ) )
            l_list:addAt_2( JR_I32( l_secondSwapIndex + 1 ), l_temp )
        ENDDO
    RETURN NIL

    
METHOD log_1(l_list) CLASS BasicArrayListUtil
   LOCAL l_S_LABEL, l_size, l_stringBuffer, l_index, jvforN68662, l_usedList
        l_S_LABEL := e" s: "
        l_size := l_list:size_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_TOTAL_LABEL )
        l_stringBuffer:appendint_1( l_size )
        l_index := JR_I32( l_size - 1 )
        jvforN68662 := .T.
        DO WHILE IIF( jvforN68662, ( jvforN68662 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_usedList := l_list:f_objectArray[ l_index + 1 ]
            l_stringBuffer:append_1( l_S_LABEL )
            l_stringBuffer:appendint_1( l_usedList:size_0() )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD getImmutableInstance_0() CLASS BasicArrayListUtil
        RETURN Self:f_immutableInstance

    
METHOD main_1(l_args) CLASS BasicArrayListUtil_jstatics
   LOCAL l_commonPhoneStrings, l_list
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_list:add_1( l_commonPhoneStrings:f_ONE )
        l_list:add_1( l_commonPhoneStrings:f_TWO )
        l_list:add_1( l_commonPhoneStrings:f_THREE )
        l_list:add_1( l_commonPhoneStrings:f_FOUR )
        l_list:add_1( l_commonPhoneStrings:f_FIVE )
        l_list:add_1( l_commonPhoneStrings:f_SIX )
        l_list:add_1( l_commonPhoneStrings:f_SEVEN )
        l_list:add_1( l_commonPhoneStrings:f_EIGHT )
        l_list:add_1( l_commonPhoneStrings:f_NINE )
        BasicArrayListUtil_jcls():getInstance_0():reverse_1( l_list )
        System_jcls():f_out:println_1( l_list:toString_0() )
    RETURN NIL



