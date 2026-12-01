// Generated Code Do Not Modify
// package org.allbinary.log
#include "hbclass.ch"

CREATE CLASS LOGGING INHERIT JObject
   VAR f_name
   METHOD initFields_LOGGING()
   METHOD jinit_LOGGING_1(l_value)
   METHOD toString_0()
ENDCLASS

CREATE CLASS LOGGING_jstatics
   VAR f_logging
   VAR f_GRAPHICSPAINT
   VAR f_GRAPHICSCREATION
   VAR f_GRAPHICSDELETION
   VAR f_LOADINGERROR
   VAR f_MENUEVENT
   VAR f_MOUSEEVENT
   VAR f_KEYEVENT
   VAR f_ACTIONEVENT
   VAR f_ADJUSTMENTEVENT
   VAR f_COMPONENTEVENT
   VAR f_CONTAINEREVENT
   VAR f_FOCUSEVENT
   VAR f_HIERARCHYEVENT
   VAR f_INPUTEVENT
   VAR f_INVOCATIONEVENT
   VAR f_ITEMEVENT
   VAR f_PAINTEVENT
   VAR f_TEXTEVENT
   VAR f_WINDOWEVENT
   METHOD jclinit()
   METHOD contains_1(l_logType)
ENDCLASS

FUNCTION LOGGING_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LOGGING_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LOGGING_jstatics
    ::f_logging := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_GRAPHICSPAINT := LOGGING():jinit_LOGGING_1( e"Graphics Paint" )
    ::f_GRAPHICSCREATION := LOGGING():jinit_LOGGING_1( e"Graphics Creation" )
    ::f_GRAPHICSDELETION := LOGGING():jinit_LOGGING_1( e"Graphics Deletion" )
    ::f_LOADINGERROR := LOGGING():jinit_LOGGING_1( e"Loading Error" )
    ::f_MENUEVENT := LOGGING():jinit_LOGGING_1( e"Menu Action Event" )
    ::f_MOUSEEVENT := LOGGING():jinit_LOGGING_1( e"Mouse Action Event" )
    ::f_KEYEVENT := LOGGING():jinit_LOGGING_1( e"Keyboard Action Event" )
    ::f_ACTIONEVENT := LOGGING():jinit_LOGGING_1( e"Action Event" )
    ::f_ADJUSTMENTEVENT := LOGGING():jinit_LOGGING_1( e"Adjustment Action Event" )
    ::f_COMPONENTEVENT := LOGGING():jinit_LOGGING_1( e"Component Action Event" )
    ::f_CONTAINEREVENT := LOGGING():jinit_LOGGING_1( e"Container Action Event" )
    ::f_FOCUSEVENT := LOGGING():jinit_LOGGING_1( e"Focus Action Event" )
    ::f_HIERARCHYEVENT := LOGGING():jinit_LOGGING_1( e"Hierarchy Action Event" )
    ::f_INPUTEVENT := LOGGING():jinit_LOGGING_1( e"Input Action Event" )
    ::f_INVOCATIONEVENT := LOGGING():jinit_LOGGING_1( e"Invocation Action Event" )
    ::f_ITEMEVENT := LOGGING():jinit_LOGGING_1( e"Item Action Event" )
    ::f_PAINTEVENT := LOGGING():jinit_LOGGING_1( e"Paint Action Event" )
    ::f_TEXTEVENT := LOGGING():jinit_LOGGING_1( e"Text Action Event" )
    ::f_WINDOWEVENT := LOGGING():jinit_LOGGING_1( e"Window Action Event" )
   RETURN Self

METHOD initFields_LOGGING() CLASS LOGGING
   LOGGING_jcls()
   RETURN Self

    
METHOD jinit_LOGGING_1(l_value) CLASS LOGGING
   ::JObject:jinit_JObject_0()
   ::initFields_LOGGING()
        Self:f_name := l_value
        LOGGING_jcls():f_logging:add_1( l_value )
   RETURN Self

    
METHOD contains_1(l_logType) CLASS LOGGING_jstatics
        RETURN LOGGING_jcls():f_logging:contains_1( l_logType:toString_0() )

    
METHOD toString_0() CLASS LOGGING
        RETURN Self:f_name



