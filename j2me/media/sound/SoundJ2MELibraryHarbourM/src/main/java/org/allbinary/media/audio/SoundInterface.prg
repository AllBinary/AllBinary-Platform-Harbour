// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS SoundInterface INHERIT JObject
   METHOD jinit_SoundInterface_0()
   METHOD getResource_0()
   METHOD getPlayerP_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS SoundInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SoundInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SoundInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SoundInterface_jstatics
   RETURN Self

METHOD jinit_SoundInterface_0() CLASS SoundInterface
   RETURN Self

    
METHOD getResource_0() CLASS SoundInterface
   Break( JR_AbstractMethod( "getResource" ) )
   RETURN NIL

    
METHOD getPlayerP_0() CLASS SoundInterface
   Break( JR_AbstractMethod( "getPlayerP" ) )
   RETURN NIL

    
METHOD init_0() CLASS SoundInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL



