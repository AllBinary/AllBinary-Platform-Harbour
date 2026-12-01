// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS GameKeyEvent INHERIT AllBinaryEventObject
   VAR f_sourceId INIT 0
   VAR f_repeated INIT .F.
   VAR f_key INIT 0
   VAR f_gameActionKey INIT 0
   VAR f_originalKey INIT 0
   METHOD initFields_GameKeyEvent()
   METHOD jinit_GameKeyEvent_6(l_anyType, l_sourceId, l_originalKey, l_gameActionKey, l_key, l_repeated)
   METHOD init_1(l_anyType)
   METHOD setRepeatEvents_1(l_repeated)
   METHOD hasRepeatEvents_0()
   METHOD getKey_0()
   METHOD toString_0()
   METHOD getOriginalKey_0()
   METHOD setOriginalKey_1(l_originalKey)
   METHOD getGameActionKey_0()
   METHOD setGameActionKey_1(l_gameActionKey)
   METHOD getSourceId_0()
ENDCLASS

CREATE CLASS GameKeyEvent_jstatics
   VAR f_NONE
   METHOD jclinit()
   METHOD createEvent_3(l_anyType, l_sourceId, l_key)
ENDCLASS

FUNCTION GameKeyEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyEvent_jstatics
    ::f_NONE := GameKeyEvent():jinit_GameKeyEvent_6( NullUtil_jcls():getInstance_0():f_NULL_OBJECT, JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), .F. )
   RETURN Self

METHOD initFields_GameKeyEvent() CLASS GameKeyEvent
   GameKeyEvent_jcls()
   RETURN Self

    
METHOD createEvent_3(l_anyType, l_sourceId, l_key) CLASS GameKeyEvent_jstatics
        RETURN GameKeyEvent():jinit_GameKeyEvent_6( l_anyType, l_sourceId, 0, 0, l_key, .F. )

    
METHOD jinit_GameKeyEvent_6(l_anyType, l_sourceId, l_originalKey, l_gameActionKey, l_key, l_repeated) CLASS GameKeyEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_GameKeyEvent()
        Self:f_sourceId := l_sourceId
        ::setOriginalKey_1( l_originalKey )
        Self:f_key := l_key
        ::setGameActionKey_1( l_gameActionKey )
        ::setRepeatEvents_1( l_repeated )
   RETURN Self

    
METHOD init_1(l_anyType) CLASS GameKeyEvent
        ::setSource_1( l_anyType )
    RETURN NIL

    
METHOD setRepeatEvents_1(l_repeated) CLASS GameKeyEvent
        Self:f_repeated := l_repeated
    RETURN NIL

    
METHOD hasRepeatEvents_0() CLASS GameKeyEvent
        RETURN Self:f_repeated

    
METHOD getKey_0() CLASS GameKeyEvent
        RETURN Self:f_key

    
METHOD toString_0() CLASS GameKeyEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"\nKey: " )
        l_stringBuffer:appendint_1( ::getKey_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD getOriginalKey_0() CLASS GameKeyEvent
        RETURN Self:f_originalKey

    
METHOD setOriginalKey_1(l_originalKey) CLASS GameKeyEvent
        Self:f_originalKey := l_originalKey
    RETURN NIL

    
METHOD getGameActionKey_0() CLASS GameKeyEvent
        RETURN Self:f_gameActionKey

    
METHOD setGameActionKey_1(l_gameActionKey) CLASS GameKeyEvent
        Self:f_gameActionKey := l_gameActionKey
    RETURN NIL

    
METHOD getSourceId_0() CLASS GameKeyEvent
        RETURN Self:f_sourceId



