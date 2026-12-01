// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS ProgressRunnable INHERIT ARunnable
   VAR f_midletActivity
   VAR f_progressCanvas
   METHOD initFields_ProgressRunnable()
   METHOD jinit_ProgressRunnable_2(l_midletActivity, l_progressCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS ProgressRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressRunnable_jstatics
   RETURN Self

METHOD initFields_ProgressRunnable() CLASS ProgressRunnable
   ProgressRunnable_jcls()
   RETURN Self

    
METHOD jinit_ProgressRunnable_2(l_midletActivity, l_progressCanvas) CLASS ProgressRunnable
   LOCAL l_midletActivity2
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_ProgressRunnable()
        l_midletActivity2 := l_midletActivity
        Self:f_midletActivity := l_midletActivity2
        Self:f_progressCanvas := l_progressCanvas
   RETURN Self

    
METHOD run_0() CLASS ProgressRunnable
    RETURN NIL



