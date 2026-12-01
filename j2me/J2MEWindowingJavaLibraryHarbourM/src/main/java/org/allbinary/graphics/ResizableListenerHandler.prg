// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ResizableListenerHandler INHERIT JObject
   METHOD initFields_ResizableListenerHandler()
   METHOD jinit_ResizableListenerHandler_0()
   METHOD setListener_1(l_resizableListenerInterface)
   METHOD fire_1(l_isFullScreen)
   METHOD fireEvent_1(l_value)
ENDCLASS

CREATE CLASS ResizableListenerHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ResizableListenerHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizableListenerHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizableListenerHandler_jstatics
    ::f_instance := ResizableListenerHandler():jinit_ResizableListenerHandler_0()
   RETURN Self

METHOD initFields_ResizableListenerHandler() CLASS ResizableListenerHandler
   ResizableListenerHandler_jcls()
   RETURN Self

METHOD jinit_ResizableListenerHandler_0() CLASS ResizableListenerHandler
   ::JObject:jinit_JObject_0()
   ::initFields_ResizableListenerHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS ResizableListenerHandler_jstatics
        RETURN ResizableListenerHandler_jcls():f_instance

    
METHOD setListener_1(l_resizableListenerInterface) CLASS ResizableListenerHandler
    RETURN NIL

    
METHOD fire_1(l_isFullScreen) CLASS ResizableListenerHandler
    RETURN NIL

    
METHOD fireEvent_1(l_value) CLASS ResizableListenerHandler
    RETURN NIL



