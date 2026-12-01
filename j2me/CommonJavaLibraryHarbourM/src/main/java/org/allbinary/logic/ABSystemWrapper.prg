// Generated Code Do Not Modify
// package org.allbinary.logic
#include "hbclass.ch"

CREATE CLASS ABSystemWrapper INHERIT JObject
   METHOD initFields_ABSystemWrapper()
   METHOD jinit_ABSystemWrapper_0()
   METHOD arraycopy_5(l_src, l_srcPos, l_dest, l_destPos, l_length)
   METHOD currentTimeMillis_0()
ENDCLASS

CREATE CLASS ABSystemWrapper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ABSystemWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABSystemWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABSystemWrapper_jstatics
    ::f_instance := ABSystemWrapper():jinit_ABSystemWrapper_0()
   RETURN Self

METHOD initFields_ABSystemWrapper() CLASS ABSystemWrapper
   ABSystemWrapper_jcls()
   RETURN Self

METHOD jinit_ABSystemWrapper_0() CLASS ABSystemWrapper
   ::JObject:jinit_JObject_0()
   ::initFields_ABSystemWrapper()
   RETURN Self

    
METHOD getInstance_0() CLASS ABSystemWrapper_jstatics
        RETURN ABSystemWrapper_jcls():f_instance

    
METHOD arraycopy_5(l_src, l_srcPos, l_dest, l_destPos, l_length) CLASS ABSystemWrapper
        System_jcls():arraycopy_5( l_src, l_srcPos, l_dest, l_destPos, l_length )
    RETURN NIL

    
METHOD currentTimeMillis_0() CLASS ABSystemWrapper
        RETURN System_jcls():currentTimeMillis_0()



