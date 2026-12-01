// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABPriorityQueue INHERIT PriorityQueue
   METHOD initFields_ABPriorityQueue()
   METHOD jinit_ABPriorityQueue_0()
ENDCLASS

CREATE CLASS ABPriorityQueue_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABPriorityQueue_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABPriorityQueue_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABPriorityQueue_jstatics
   RETURN Self

METHOD initFields_ABPriorityQueue() CLASS ABPriorityQueue
   ABPriorityQueue_jcls()
   RETURN Self

METHOD jinit_ABPriorityQueue_0() CLASS ABPriorityQueue
   ::PriorityQueue:jinit_PriorityQueue_0()
   ::initFields_ABPriorityQueue()
   RETURN Self



