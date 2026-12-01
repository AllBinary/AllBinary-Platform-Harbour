// Generated Code Do Not Modify
// package org.allbinary.logic.string.tokens
#include "hbclass.ch"

CREATE CLASS UniqueTokens INHERIT JObject
   VAR f_specialCharacters
   METHOD initFields_UniqueTokens()
   METHOD jinit_UniqueTokens_0()
   METHOD getWhithoutDashesAndSkipNumberOnlyTokens_1(l_stringVector)
   METHOD numberOnly_1(l_subCleaningString)
   METHOD isSpecialCharacter_1(l_subCleaningString)
ENDCLASS

CREATE CLASS UniqueTokens_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UniqueTokens_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UniqueTokens_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UniqueTokens_jstatics
   RETURN Self

METHOD initFields_UniqueTokens() CLASS UniqueTokens
   UniqueTokens_jcls()
    ::f_specialCharacters := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_UniqueTokens_0() CLASS UniqueTokens
   ::JObject:jinit_JObject_0()
   ::initFields_UniqueTokens()
        Self:f_specialCharacters:add_1( e"!" )
        Self:f_specialCharacters:add_1( e"@" )
        Self:f_specialCharacters:add_1( CommonPhoneStrings_jcls():getInstance_0():f_POUND )
        Self:f_specialCharacters:add_1( e"$" )
        Self:f_specialCharacters:add_1( e"%" )
        Self:f_specialCharacters:add_1( e"^" )
        Self:f_specialCharacters:add_1( CommonSeps_jcls():getInstance_0():f_AMPERSAND )
        Self:f_specialCharacters:add_1( CommonPhoneStrings_jcls():getInstance_0():f_STAR )
        Self:f_specialCharacters:add_1( e"(" )
        Self:f_specialCharacters:add_1( e")" )
        Self:f_specialCharacters:add_1( e"-" )
        Self:f_specialCharacters:add_1( e"_" )
        Self:f_specialCharacters:add_1( e"+" )
        Self:f_specialCharacters:add_1( e"=" )
        Self:f_specialCharacters:add_1( e"\\" )
        Self:f_specialCharacters:add_1( e"|" )
        Self:f_specialCharacters:add_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
        Self:f_specialCharacters:add_1( e"," )
        Self:f_specialCharacters:add_1( e"<" )
        Self:f_specialCharacters:add_1( e">" )
        Self:f_specialCharacters:add_1( e"?" )
        Self:f_specialCharacters:add_1( e"/" )
        Self:f_specialCharacters:add_1( e"~" )
        Self:f_specialCharacters:add_1( e"`" )
   RETURN Self

    
METHOD getWhithoutDashesAndSkipNumberOnlyTokens_1(l_stringVector) CLASS UniqueTokens
   LOCAL l_hashSet, l_index, l_commonSeps, l_keywords, l_tokenizer, l_keywordVector, l_forIndex, jvforN68820, l_cleanString, l_spaceTokenizer, l_subKeywordVector, l_spaceIndex, jvforN69239, l_subCleanString, jvrv, jvx := "", jvcN68505, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_hashSet := HashSet():jinit_HashSet_0()
            l_index := 0
            l_commonSeps := CommonSeps_jcls():getInstance_0()
            DO WHILE ( l_index < l_stringVector:size_0() )
                l_keywords := l_stringVector:get_1( l_index )
                l_tokenizer := Tokenizer():jinit_Tokenizer_1( l_commonSeps:f_COMMA )
                l_keywordVector := l_tokenizer:getTokensFromString_2( l_keywords, BasicArrayListD():jinit_BasicArrayListD_0() )
                l_forIndex := 0
                jvforN68820 := .T.
                DO WHILE IIF( jvforN68820, ( jvforN68820 := .F., .T. ), ( l_forIndex++, .T. ) ) .AND. ( ( l_forIndex < l_keywordVector:size_0() ) )
                    l_cleanString := l_keywordVector:get_1( l_forIndex )
                    l_cleanString := l_cleanString:trim_0()
                    IF ( l_cleanString:indexOf_1( JR_CharString( 45 ) ) != JR_I32( - ( 1 ) ) )
                        l_cleanString := Replace():jinit_Replace_2( e"-", l_commonSeps:f_SPACE ):all_1( l_cleanString )
                    ENDIF
                    l_hashSet:add_1( l_cleanString )
                    IF ( l_cleanString:indexOf_1( JR_CharString( 32 ) ) != JR_I32( - ( 1 ) ) )
                        l_spaceTokenizer := Tokenizer():jinit_Tokenizer_1( l_commonSeps:f_SPACE )
                        l_subKeywordVector := l_spaceTokenizer:getTokensFromString_2( l_cleanString, BasicArrayListD():jinit_BasicArrayListD_0() )
                        l_spaceIndex := 0
                        jvforN69239 := .T.
                        DO WHILE IIF( jvforN69239, ( jvforN69239 := .F., .T. ), ( l_spaceIndex++, .T. ) ) .AND. ( ( l_spaceIndex < l_subKeywordVector:size_0() ) )
                            l_subCleanString := l_subKeywordVector:get_1( l_spaceIndex )
                            IF ( ( ! ::isSpecialCharacter_1( l_subCleanString ) ) .AND. ( ! ::numberOnly_1( l_subCleanString ) ) )
                                l_hashSet:add_1( l_subCleanString )
                            ENDIF
                        ENDDO
                    ENDIF
                ENDDO
                l_index++
            ENDDO
            jvrv := l_hashSet
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68505
            IF ValType( jvcN68505 ) != "C"
                jvcN68505 := JR_Caught( jvcN68505 )
                IF JR_InstanceOf( jvcN68505, "Exception" )
                l_e := jvcN68505
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68505 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD numberOnly_1(l_subCleaningString) CLASS UniqueTokens
   LOCAL jvrv, jvx := "", jvcN69728, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Integer_jcls():parseInt_1( l_subCleaningString )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69728
            IF ValType( jvcN69728 ) != "C"
                jvcN69728 := JR_Caught( jvcN69728 )
                IF JR_InstanceOf( jvcN69728, "NumberFormatException" )
                l_e := jvcN69728
            RETURN .F.
                ELSE
                    Break( jvcN69728 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isSpecialCharacter_1(l_subCleaningString) CLASS UniqueTokens
   LOCAL l_index, jvforN69871
        l_index := 0
        jvforN69871 := .T.
        DO WHILE IIF( jvforN69871, ( jvforN69871 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_specialCharacters:size_0() ) )
            IF ( l_subCleaningString:compareTo_1( Self:f_specialCharacters:get_1( l_index ) ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.



