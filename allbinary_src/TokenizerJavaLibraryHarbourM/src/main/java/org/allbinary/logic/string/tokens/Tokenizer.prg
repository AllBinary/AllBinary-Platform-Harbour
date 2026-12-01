// Generated Code Do Not Modify
// package org.allbinary.logic.string.tokens
#include "hbclass.ch"

CREATE CLASS Tokenizer INHERIT JObject
   VAR f_sep
   VAR f_endSep
   METHOD initFields_Tokenizer()
   METHOD jinit_Tokenizer_1(l_sep)
   METHOD setSep_1(l_sep)
   METHOD setEndSep_1(l_endSep)
   METHOD getInsideSep_1(l_string)
   METHOD getTokensFromString_2(l_string, l_tokenVector)
   METHOD getTokens_1(l_stringVector)
ENDCLASS

CREATE CLASS Tokenizer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Tokenizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Tokenizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Tokenizer_jstatics
   RETURN Self

METHOD initFields_Tokenizer() CLASS Tokenizer
   Tokenizer_jcls()
    ::f_endSep := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_Tokenizer_1(l_sep) CLASS Tokenizer
   ::JObject:jinit_JObject_0()
   ::initFields_Tokenizer()
        IF ( TsUtil_jcls():getInstance_0():compareTo_2( l_sep, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) == 0 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Sep provided is not valid" ) ) )
        ENDIF
        Self:f_sep := l_sep
   RETURN Self

    
METHOD setSep_1(l_sep) CLASS Tokenizer
        Self:f_sep := l_sep
    RETURN NIL

    
METHOD setEndSep_1(l_endSep) CLASS Tokenizer
        Self:f_endSep := l_endSep
    RETURN NIL

    
METHOD getInsideSep_1(l_string) CLASS Tokenizer
   LOCAL l_tokenList, l_index, l_size, l_end
        l_tokenList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_index := 0
        l_size := l_string:length_0()
        DO WHILE ( l_index < l_size )
            l_index := l_string:indexOf_2( Self:f_sep, l_index )
            IF ( l_index != JR_I32( - ( 1 ) ) )
                l_end := l_string:indexOf_2( Self:f_endSep, JR_I32( l_index + Self:f_sep:length_0() ) )
                IF ( l_end != JR_I32( - ( 1 ) ) )
                    l_tokenList:add_1( l_string:substring_2( JR_I32( l_index + Self:f_sep:length_0() ), JR_I32( l_end - (JR_I32( Self:f_endSep:length_0() - 1 )) ) ) )
                    l_index := JR_I32( l_end + Self:f_endSep:length_0() )
                ELSE
                ENDIF
            ELSE
                EXIT
            ENDIF
        ENDDO
        RETURN l_tokenList

    
METHOD getTokensFromString_2(l_string, l_tokenVector) CLASS Tokenizer
   LOCAL l_index, l_end
        l_index := 0
        l_end := 0
        DO WHILE ( l_index < l_string:length_0() )
            l_end := l_string:indexOf_2( Self:f_sep, l_index )
            IF ( l_end != JR_I32( - ( 1 ) ) )
                l_tokenVector:add_1( l_string:substring_2( l_index, l_end ) )
                l_index := JR_I32( l_end + Self:f_sep:length_0() )
            ELSE
                l_tokenVector:add_1( l_string:substring_2( l_index, l_string:length_0() ) )
                EXIT
            ENDIF
        ENDDO
        RETURN l_tokenVector

    
METHOD getTokens_1(l_stringVector) CLASS Tokenizer
   LOCAL l_tokenHashtable, l_string, l_end, l_size, l_index, jvforN69656
        l_tokenHashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_string := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        l_end := 0
        l_size := l_stringVector:size_0()
        l_index := 0
        jvforN69656 := .T.
        DO WHILE IIF( jvforN69656, ( jvforN69656 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_string := l_stringVector:f_objectArray[ l_index + 1 ]
            l_end := l_string:indexOf_1( Self:f_sep )
            IF ( l_end >= 0 )
                l_tokenHashtable:put_2( l_string:substring_2( 0, l_end ), l_string:substring_2( JR_I32( l_end + 1 ), l_string:length_0() ) )
            ENDIF
        ENDDO
        RETURN l_tokenHashtable



