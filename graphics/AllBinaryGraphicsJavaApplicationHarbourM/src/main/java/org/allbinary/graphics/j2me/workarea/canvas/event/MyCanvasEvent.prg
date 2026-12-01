// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas.event
#include "hbclass.ch"

CREATE CLASS MyCanvasEvent INHERIT EventObject
   METHOD initFields_MyCanvasEvent()
   METHOD jinit_MyCanvasEvent_1(l_source)
   METHOD getSource_0()
   METHOD toString_0()
   METHOD getCommand_0()
   METHOD getTreeNode_0()
   METHOD getAngle_0()
ENDCLASS

CREATE CLASS MyCanvasEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyCanvasEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyCanvasEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyCanvasEvent_jstatics
   RETURN Self

METHOD initFields_MyCanvasEvent() CLASS MyCanvasEvent
   MyCanvasEvent_jcls()
   RETURN Self

    
METHOD jinit_MyCanvasEvent_1(l_source) CLASS MyCanvasEvent
        ::EventObject:jinit_EventObject_1( l_source )
        ::initFields_MyCanvasEvent()
   RETURN Self

    
METHOD getSource_0() CLASS MyCanvasEvent
        RETURN ::EventObject:getSource_0()

    
METHOD toString_0() CLASS MyCanvasEvent
        RETURN ::EventObject:toString_0()

    
METHOD getCommand_0() CLASS MyCanvasEvent
   LOCAL l_myEventSource
        l_myEventSource := ::getSource_0()
        RETURN l_myEventSource:getCommand_0()

    
METHOD getTreeNode_0() CLASS MyCanvasEvent
   LOCAL l_myEventSource
        l_myEventSource := ::getSource_0()
        RETURN l_myEventSource:getTreeNode_0()

    
METHOD getAngle_0() CLASS MyCanvasEvent
   LOCAL l_myEventSource
        l_myEventSource := ::getSource_0()
        RETURN l_myEventSource:getAngle_0()



