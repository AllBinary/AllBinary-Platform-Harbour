// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABStack INHERIT Stack
   METHOD initFields_ABStack()
   METHOD jinit_ABStack_0()
   METHOD push_1_E(l_item)
   METHOD pop_0()
   METHOD peek_0()
   METHOD empty_0()
   METHOD search_1(l_obj)
   METHOD removeElement_1(l_obj)
   METHOD push_1_Any(a1)
   METHOD push_1(a1)
ENDCLASS

CREATE CLASS ABStack_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABStack_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABStack_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABStack_jstatics
   RETURN Self

METHOD initFields_ABStack() CLASS ABStack
   ABStack_jcls()
   RETURN Self

METHOD jinit_ABStack_0() CLASS ABStack
   ::Stack:jinit_Stack_0()
   ::initFields_ABStack()
   RETURN Self

    
METHOD push_1_E(l_item) CLASS ABStack
        RETURN ::Stack:push_1( l_item )

    
METHOD pop_0() CLASS ABStack
        RETURN ::Stack:pop_0()

    
METHOD peek_0() CLASS ABStack
        RETURN ::Stack:peek_0()

    
METHOD empty_0() CLASS ABStack
        RETURN ::Stack:empty_0()

    
METHOD search_1(l_obj) CLASS ABStack
        RETURN ::Stack:search_1( l_obj )

    
METHOD removeElement_1(l_obj) CLASS ABStack
        RETURN ::Stack:removeElement_1( l_obj )


METHOD push_1_Any(a1) CLASS ABStack
    RETURN __objSendMsg( ::Stack, "push_1", a1 )

METHOD push_1(a1) CLASS ABStack
    RETURN ::push_1_E(a1)


