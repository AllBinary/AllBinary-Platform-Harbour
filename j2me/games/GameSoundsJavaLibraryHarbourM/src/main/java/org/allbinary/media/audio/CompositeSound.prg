// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS CompositeSound INHERIT Sound
   METHOD initFields_CompositeSound()
   METHOD jinit_CompositeSound_1(l_resource)
   METHOD init_0()
ENDCLASS

CREATE CLASS CompositeSound_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompositeSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompositeSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompositeSound_jstatics
   RETURN Self

METHOD initFields_CompositeSound() CLASS CompositeSound
   CompositeSound_jcls()
   RETURN Self

    
METHOD jinit_CompositeSound_1(l_resource) CLASS CompositeSound
        ::Sound:jinit_Sound_1( l_resource )
        ::initFields_CompositeSound()
   RETURN Self

    
METHOD init_0() CLASS CompositeSound
        ::setPlayerP_1( PlayerComposite():jinit_PlayerComposite_2( AllBinaryMediaManager_jcls():createPlayer_1( ::getResource_0() ), 570 ) )
    RETURN NIL



