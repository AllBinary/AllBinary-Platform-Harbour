// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools.event
#include "hbclass.ch"

CREATE CLASS MyGraphicItemEvent INHERIT EventObject
   METHOD initFields_MyGraphicItemEvent()
   METHOD jinit_MyGraphicItemEvent_1(l_source)
   METHOD getSource_0()
   METHOD toString_0()
   METHOD getCommand_0()
   METHOD getTreeNode_0()
   METHOD getAngle_0()
ENDCLASS

CREATE CLASS MyGraphicItemEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyGraphicItemEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyGraphicItemEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyGraphicItemEvent_jstatics
   RETURN Self

METHOD initFields_MyGraphicItemEvent() CLASS MyGraphicItemEvent
   MyGraphicItemEvent_jcls()
   RETURN Self

    
METHOD jinit_MyGraphicItemEvent_1(l_source) CLASS MyGraphicItemEvent
        ::EventObject:jinit_EventObject_1( l_source )
        ::initFields_MyGraphicItemEvent()
   RETURN Self

    
METHOD getSource_0() CLASS MyGraphicItemEvent
        RETURN ::EventObject:getSource_0()

    
METHOD toString_0() CLASS MyGraphicItemEvent
        RETURN ::EventObject:toString_0()

    
METHOD getCommand_0() CLASS MyGraphicItemEvent
   LOCAL l_myEventSource
        l_myEventSource := ::getSource_0()
        RETURN l_myEventSource:getCommand_0()

    
METHOD getTreeNode_0() CLASS MyGraphicItemEvent
   LOCAL l_myEventSource
        l_myEventSource := ::getSource_0()
        RETURN l_myEventSource:getTreeNode_0()

    
METHOD getAngle_0() CLASS MyGraphicItemEvent
   LOCAL l_myEventSource
        l_myEventSource := ::getSource_0()
        RETURN l_myEventSource:getAngle_0()



