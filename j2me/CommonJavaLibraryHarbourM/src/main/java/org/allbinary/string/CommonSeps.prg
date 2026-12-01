// Generated Code Do Not Modify
// package org.allbinary.string
#include "hbclass.ch"

CREATE CLASS CommonSeps INHERIT JObject
   VAR f_NEW_LINE
   VAR f_SEMICOLON
   VAR f_EQUALS
   VAR f_SPACE
   VAR f_COMMA
   VAR f_COLON
   VAR f_PERIOD
   VAR f_UNDERSCORE
   VAR f_COLON_SEP
   VAR f_COMMA_SEP
   VAR f_PARENTHESIS_OPEN
   VAR f_PARENTHESIS_CLOSE
   VAR f_BRACE_OPEN
   VAR f_BRACE_CLOSE
   VAR f_BRACKET_OPEN
   VAR f_BRACKET_CLOSE
   VAR f_DASH
   VAR f_PERCENT
   VAR f_AMPERSAND
   VAR f_FORWARD_SLASH
   VAR f_BACK_SLASH
   VAR f_QUESTION
   VAR f_QUOTE
   VAR f_QUOTE_END
   VAR f_COMMENT
   VAR f_INDENT
   METHOD initFields_CommonSeps()
   METHOD jinit_CommonSeps_0()
ENDCLASS

CREATE CLASS CommonSeps_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonSeps_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonSeps_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonSeps_jstatics
    ::f_instance := CommonSeps():jinit_CommonSeps_0()
   RETURN Self

METHOD initFields_CommonSeps() CLASS CommonSeps
   CommonSeps_jcls()
    ::f_NEW_LINE := e"\n"
    ::f_SEMICOLON := e";"
    ::f_EQUALS := e"="
    ::f_SPACE := e" "
    ::f_COMMA := e","
    ::f_COLON := e":"
    ::f_PERIOD := e"."
    ::f_UNDERSCORE := e"_"
    ::f_COLON_SEP := StringMaker():jinit_StringMaker_0():append_1( Self:f_COLON ):append_1( Self:f_SPACE ):toString_0()
    ::f_COMMA_SEP := StringMaker():jinit_StringMaker_0():append_1( Self:f_COMMA ):append_1( Self:f_SPACE ):toString_0()
    ::f_PARENTHESIS_OPEN := e"("
    ::f_PARENTHESIS_CLOSE := e")"
    ::f_BRACE_OPEN := e"{"
    ::f_BRACE_CLOSE := e"}"
    ::f_BRACKET_OPEN := e"["
    ::f_BRACKET_CLOSE := e"]"
    ::f_DASH := e"-"
    ::f_PERCENT := e"%"
    ::f_AMPERSAND := ( e"" + Chr( 38 ) + e"" )
    ::f_FORWARD_SLASH := e"/"
    ::f_BACK_SLASH := e"\\"
    ::f_QUESTION := e"?"
    ::f_QUOTE := e"\""
    ::f_QUOTE_END := e"\","
    ::f_COMMENT := e"//"
    ::f_INDENT := e"    "
   RETURN Self

METHOD jinit_CommonSeps_0() CLASS CommonSeps
   ::JObject:jinit_JObject_0()
   ::initFields_CommonSeps()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonSeps_jstatics
        RETURN CommonSeps_jcls():f_instance



