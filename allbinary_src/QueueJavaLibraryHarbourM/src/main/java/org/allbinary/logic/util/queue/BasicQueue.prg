// Generated Code Do Not Modify
// package org.allbinary.logic.util.queue
#include "hbclass.ch"

CREATE CLASS BasicQueue INHERIT JObject
   VAR f_queueVector
   METHOD initFields_BasicQueue()
   METHOD jinit_BasicQueue_0()
   METHOD offer_1(l_anyType)
   METHOD remove_1(l_anyType)
   METHOD removeLast_0()
ENDCLASS

CREATE CLASS BasicQueue_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicQueue_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicQueue_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicQueue_jstatics
   RETURN Self

METHOD initFields_BasicQueue() CLASS BasicQueue
   BasicQueue_jcls()
    ::f_queueVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_BasicQueue_0() CLASS BasicQueue
   ::JObject:jinit_JObject_0()
   ::initFields_BasicQueue()
   RETURN Self

    
METHOD offer_1(l_anyType) CLASS BasicQueue
        Self:f_queueVector:add_1( l_anyType )
        RETURN .T.

    
METHOD remove_1(l_anyType) CLASS BasicQueue
        Self:f_queueVector:remove_1( l_anyType )
    RETURN NIL

    
METHOD removeLast_0() CLASS BasicQueue
   LOCAL l_anyType
        l_anyType := Self:f_queueVector:get_1( JR_I32( Self:f_queueVector:size_0() - 1 ) )
        Self:f_queueVector:remove_1( l_anyType )
        RETURN l_anyType



