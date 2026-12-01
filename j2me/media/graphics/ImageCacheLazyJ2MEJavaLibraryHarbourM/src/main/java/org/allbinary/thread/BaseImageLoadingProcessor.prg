// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS BaseImageLoadingProcessor INHERIT JObject
   METHOD initFields_BaseImageLoadingProcessor()
   METHOD jinit_BaseImageLoadingProcessor_0()
   METHOD runTask_0()
ENDCLASS

CREATE CLASS BaseImageLoadingProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BaseImageLoadingProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseImageLoadingProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseImageLoadingProcessor_jstatics
    ::f_instance := BaseImageLoadingProcessor():jinit_BaseImageLoadingProcessor_0()
   RETURN Self

METHOD initFields_BaseImageLoadingProcessor() CLASS BaseImageLoadingProcessor
   BaseImageLoadingProcessor_jcls()
   RETURN Self

METHOD jinit_BaseImageLoadingProcessor_0() CLASS BaseImageLoadingProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_BaseImageLoadingProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS BaseImageLoadingProcessor_jstatics
        RETURN BaseImageLoadingProcessor_jcls():f_instance

    
METHOD runTask_0() CLASS BaseImageLoadingProcessor
    RETURN NIL



