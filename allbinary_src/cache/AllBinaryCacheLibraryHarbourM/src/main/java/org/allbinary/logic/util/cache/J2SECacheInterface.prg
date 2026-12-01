// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS J2SECacheInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_J2SECacheInterface_0()
   METHOD keySet_0()
ENDCLASS

CREATE CLASS J2SECacheInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION J2SECacheInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2SECacheInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2SECacheInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS J2SECacheInterface
   RETURN " AutomaticCacheInterface " + ::JObject:jifaces()

METHOD jinit_J2SECacheInterface_0() CLASS J2SECacheInterface
   RETURN Self

    
METHOD keySet_0() CLASS J2SECacheInterface
   Break( JR_AbstractMethod( "keySet" ) )
   RETURN NIL



