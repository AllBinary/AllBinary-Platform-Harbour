// Generated Code Do Not Modify
// package org.allbinary.data
#include "hbclass.ch"

CREATE CLASS CamelCaseUtil INHERIT JObject
   VAR f_commonSeps
   METHOD initFields_CamelCaseUtil()
   METHOD jinit_CamelCaseUtil_0()
   METHOD getAsCamelCase_2(l_string, l_stringBuilder)
ENDCLASS

CREATE CLASS CamelCaseUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CamelCaseUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CamelCaseUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CamelCaseUtil_jstatics
    ::f_instance := CamelCaseUtil():jinit_CamelCaseUtil_0()
   RETURN Self

METHOD initFields_CamelCaseUtil() CLASS CamelCaseUtil
   CamelCaseUtil_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
   RETURN Self

METHOD jinit_CamelCaseUtil_0() CLASS CamelCaseUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CamelCaseUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS CamelCaseUtil_jstatics
        RETURN CamelCaseUtil_jcls():f_instance

    
METHOD getAsCamelCase_2(l_string, l_stringBuilder) CLASS CamelCaseUtil
   LOCAL l_stringValidationUtil, l_list, l_tokenizer, l_size, l_word, l_i, jvforN68091
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_stringBuilder:delete_2( 0, l_stringBuilder:length_0() )
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_tokenizer := Tokenizer():jinit_Tokenizer_1( Self:f_commonSeps:f_UNDERSCORE )
        l_tokenizer:getTokensFromString_2( l_string, l_list )
        l_size := l_list:size_0()
        l_word := NIL
        l_i := 0
        jvforN68091 := .T.
        DO WHILE IIF( jvforN68091, ( jvforN68091 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_word := l_list:get_1( l_i )
            l_word := IIF( l_stringValidationUtil:isEmpty_1( l_word ), l_word, StringMaker():jinit_StringMaker_0():appendchar_1( Character_jcls():toUpperCase_1( l_word:charAt_1( 0 ) ) ):append_1( l_word:substring_1( 1 ):toLowerCase_0() ):toString_0() )
            l_stringBuilder:append_1( l_word )
        ENDDO
        RETURN l_stringBuilder:toString_0()



