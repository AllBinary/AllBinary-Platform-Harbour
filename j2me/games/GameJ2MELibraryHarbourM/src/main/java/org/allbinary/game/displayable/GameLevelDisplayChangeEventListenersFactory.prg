// Generated Code Do Not Modify
// package org.allbinary.game.displayable
#include "hbclass.ch"

CREATE CLASS GameLevelDisplayChangeEventListenersFactory INHERIT JObject
   VAR f_list
   MESSAGE initFields_GameLevelDisplayChang_5dd533b994 METHOD jm1()
   MESSAGE jinit_GameLevelDisplayChangeEven_869906622c METHOD jm2()
   METHOD add_1(l_displayChangeEventListener)
   METHOD clear_0()
ENDCLASS

CREATE CLASS GameLevelDisplayChangeEventListenersFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION GameLevelDisplayChangeEventListenersFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameLevelDisplayChangeEventListenersFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameLevelDisplayChangeEventListenersFactory_jstatics
    ::f_instance := GameLevelDisplayChangeEventListenersFactory():jinit_GameLevelDisplayChangeEven_869906622c()
   RETURN Self

METHOD jm1() CLASS GameLevelDisplayChangeEventListenersFactory
   GameLevelDisplayChangeEventListenersFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jm2() CLASS GameLevelDisplayChangeEventListenersFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameLevelDisplayChang_5dd533b994()
   RETURN Self

    
METHOD jm1() CLASS GameLevelDisplayChangeEventListenersFactory_jstatics
        RETURN GameLevelDisplayChangeEventListenersFactory_jcls():f_instance

    
METHOD add_1(l_displayChangeEventListener) CLASS GameLevelDisplayChangeEventListenersFactory
        Self:f_list:add_1( l_displayChangeEventListener )
        DisplayChangeEventHandler_jcls():getInstance_0():addListenerInterface_1( l_displayChangeEventListener )
    RETURN NIL

    
METHOD clear_0() CLASS GameLevelDisplayChangeEventListenersFactory
   LOCAL l_displayChangeEventHandler, l_displayChangeEventListener, l_index
        l_displayChangeEventHandler := DisplayChangeEventHandler_jcls():getInstance_0()
        l_displayChangeEventListener := NIL
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_displayChangeEventListener := Self:f_list:f_objectArray[ l_index + 1 ]
            l_displayChangeEventHandler:removeListener_1( l_displayChangeEventListener )
        ENDDO
        Self:f_list:clear_0()
    RETURN NIL



