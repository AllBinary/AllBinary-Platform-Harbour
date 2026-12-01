// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS RunnableCanvasRefreshHelper INHERIT Processor
   VAR f_runnableCanvas
   MESSAGE initFields_RunnableCanvasRefreshHelper METHOD jm1()
   METHOD jinit_RunnableCanvasRefreshHelper_1(l_runnableCanvas)
   METHOD process_0()
ENDCLASS

CREATE CLASS RunnableCanvasRefreshHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RunnableCanvasRefreshHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RunnableCanvasRefreshHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RunnableCanvasRefreshHelper_jstatics
   RETURN Self

METHOD jm1() CLASS RunnableCanvasRefreshHelper
   RunnableCanvasRefreshHelper_jcls()
   RETURN Self

    
METHOD jinit_RunnableCanvasRefreshHelper_1(l_runnableCanvas) CLASS RunnableCanvasRefreshHelper
   ::Processor:jinit_Processor_0()
   ::initFields_RunnableCanvasRefreshHelper()
        Self:f_runnableCanvas := l_runnableCanvas
   RETURN Self

    
METHOD process_0() CLASS RunnableCanvasRefreshHelper
        Self:f_runnableCanvas:repaint_0()
    RETURN NIL



