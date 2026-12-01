// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS SingleAnalogControllerVisitor INHERIT AnalogControllerVisitor
   VAR f_playerInputId INIT 0
   MESSAGE initFields_SingleAnalogControllerVisitor METHOD jm1()
   MESSAGE jinit_SingleAnalogControllerVisitor_1 METHOD jm2(l_playerInputId)
   METHOD process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor)
ENDCLASS

CREATE CLASS SingleAnalogControllerVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SingleAnalogControllerVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SingleAnalogControllerVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SingleAnalogControllerVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS SingleAnalogControllerVisitor
   SingleAnalogControllerVisitor_jcls()
   RETURN Self

    
METHOD jm2(l_playerInputId) CLASS SingleAnalogControllerVisitor
   ::AnalogControllerVisitor:jinit_AnalogControllerVisitor_0()
   ::initFields_SingleAnalogControllerVisitor()
        Self:f_playerInputId := l_playerInputId
   RETURN Self

    
METHOD process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor) CLASS SingleAnalogControllerVisitor
   LOCAL l_analogLocationInput
        l_analogLocationInput := AnalogLocationInputFactory_jcls():getInstance_0():getInstanceForPlayer_1( Self:f_playerInputId )
        l_analogLocationInputProcessor:process_2( l_allbinaryLayerManager, l_analogLocationInput )
    RETURN NIL



