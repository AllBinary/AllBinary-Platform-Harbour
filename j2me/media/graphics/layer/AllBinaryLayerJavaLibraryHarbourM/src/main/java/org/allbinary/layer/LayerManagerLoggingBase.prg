// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerManagerLoggingBase INHERIT JObject
   METHOD initFields_LayerManagerLoggingBase()
   METHOD jinit_LayerManagerLoggingBase_0()
   METHOD append_1(l_layerInterface)
   METHOD appendAt_2(l_layerInterface, l_index)
   METHOD remove_1(l_layerInterface)
   METHOD removeResult_3(l_layerManager, l_layerInterface, l_result)
   METHOD clear_0()
ENDCLASS

CREATE CLASS LayerManagerLoggingBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerManagerLoggingBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerLoggingBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerLoggingBase_jstatics
   RETURN Self

METHOD initFields_LayerManagerLoggingBase() CLASS LayerManagerLoggingBase
   LayerManagerLoggingBase_jcls()
   RETURN Self

METHOD jinit_LayerManagerLoggingBase_0() CLASS LayerManagerLoggingBase
   ::JObject:jinit_JObject_0()
   ::initFields_LayerManagerLoggingBase()
   RETURN Self

    
METHOD append_1(l_layerInterface) CLASS LayerManagerLoggingBase
    RETURN NIL

    
METHOD appendAt_2(l_layerInterface, l_index) CLASS LayerManagerLoggingBase
    RETURN NIL

    
METHOD remove_1(l_layerInterface) CLASS LayerManagerLoggingBase
    RETURN NIL

    
METHOD removeResult_3(l_layerManager, l_layerInterface, l_result) CLASS LayerManagerLoggingBase
    RETURN NIL

    
METHOD clear_0() CLASS LayerManagerLoggingBase
    RETURN NIL



