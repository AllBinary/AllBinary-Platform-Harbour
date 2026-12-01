// Generated Code Do Not Modify
// package org.allbinary.bounds
#include "hbclass.ch"

CREATE CLASS LayerBounds INHERIT JObject
   VAR f_logUtil
   VAR f_rectangle
   METHOD initFields_LayerBounds()
   METHOD jifaces()
   METHOD jinit_LayerBounds_1(l_rectangle)
   METHOD getRectangleP_0()
   METHOD visit_1(l_boundsVisitorInterface)
   METHOD onEvent_1(l_eventObject)
   METHOD onBoundsChangeEvent_1(l_boundsChangeEvent)
ENDCLASS

CREATE CLASS LayerBounds_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerBounds_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerBounds_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerBounds_jstatics
   RETURN Self

METHOD initFields_LayerBounds() CLASS LayerBounds
   LayerBounds_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS LayerBounds
   RETURN " BoundsChangeEventListener " + ::JObject:jifaces()

    
METHOD jinit_LayerBounds_1(l_rectangle) CLASS LayerBounds
   ::JObject:jinit_JObject_0()
   ::initFields_LayerBounds()
        Self:f_rectangle := l_rectangle
   RETURN Self

    
METHOD getRectangleP_0() CLASS LayerBounds
        RETURN Self:f_rectangle

    
METHOD visit_1(l_boundsVisitorInterface) CLASS LayerBounds
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS LayerBounds
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onBoundsChangeEvent_1(l_boundsChangeEvent) CLASS LayerBounds
        Self:f_rectangle := l_boundsChangeEvent:getRectangle_0()
    RETURN NIL



