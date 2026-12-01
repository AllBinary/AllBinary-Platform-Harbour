// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS AllAnalogControllerVisitor INHERIT AnalogControllerVisitor
   MESSAGE initFields_AllAnalogControllerVisitor METHOD jm1()
   METHOD jinit_AllAnalogControllerVisitor_0()
   METHOD process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor)
ENDCLASS

CREATE CLASS AllAnalogControllerVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllAnalogControllerVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllAnalogControllerVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllAnalogControllerVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS AllAnalogControllerVisitor
   AllAnalogControllerVisitor_jcls()
   RETURN Self

METHOD jinit_AllAnalogControllerVisitor_0() CLASS AllAnalogControllerVisitor
   ::AnalogControllerVisitor:jinit_AnalogControllerVisitor_0()
   ::initFields_AllAnalogControllerVisitor()
   RETURN Self

    
METHOD process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor) CLASS AllAnalogControllerVisitor
   LOCAL l_analogLocationInputList, l_analogLocationInput, l_index, jvforN68349
        l_analogLocationInputList := AnalogLocationInputFactory_jcls():getInstance_0():getList_0()
        l_analogLocationInput := NIL
        l_index := JR_I32( l_analogLocationInputList:size_0() - 1 )
        jvforN68349 := .T.
        DO WHILE IIF( jvforN68349, ( jvforN68349 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_analogLocationInput := l_analogLocationInputList:get_1( l_index )
            l_analogLocationInputProcessor:process_2( l_allbinaryLayerManager, l_analogLocationInput )
        ENDDO
    RETURN NIL



