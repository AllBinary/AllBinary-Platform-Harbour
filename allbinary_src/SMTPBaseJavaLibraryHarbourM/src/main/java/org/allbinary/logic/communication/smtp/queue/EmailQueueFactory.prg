// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.queue
#include "hbclass.ch"

CREATE CLASS EmailQueueFactory INHERIT JObject
   METHOD initFields_EmailQueueFactory()
   METHOD jinit_EmailQueueFactory_0()
ENDCLASS

CREATE CLASS EmailQueueFactory_jstatics
   VAR f_emailQueueInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION EmailQueueFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailQueueFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailQueueFactory_jstatics
    ::f_emailQueueInterface := BasicEmailQueue_jcls():getInstance_0()
   RETURN Self

METHOD initFields_EmailQueueFactory() CLASS EmailQueueFactory
   EmailQueueFactory_jcls()
   RETURN Self

    
METHOD jinit_EmailQueueFactory_0() CLASS EmailQueueFactory
   ::JObject:jinit_JObject_0()
   ::initFields_EmailQueueFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS EmailQueueFactory_jstatics
        RETURN EmailQueueFactory_jcls():f_emailQueueInterface



