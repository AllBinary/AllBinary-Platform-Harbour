// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerManagerNoDebug INHERIT LayerManagerLoggingBase
   METHOD initFields_LayerManagerNoDebug()
   METHOD jinit_LayerManagerNoDebug_0()
ENDCLASS

CREATE CLASS LayerManagerNoDebug_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerManagerNoDebug_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerNoDebug_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerNoDebug_jstatics
    ::f_instance := LayerManagerNoDebug():jinit_LayerManagerNoDebug_0()
   RETURN Self

METHOD initFields_LayerManagerNoDebug() CLASS LayerManagerNoDebug
   LayerManagerNoDebug_jcls()
   RETURN Self

METHOD jinit_LayerManagerNoDebug_0() CLASS LayerManagerNoDebug
   ::LayerManagerLoggingBase:jinit_LayerManagerLoggingBase_0()
   ::initFields_LayerManagerNoDebug()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerManagerNoDebug_jstatics
        RETURN LayerManagerNoDebug_jcls():f_instance



