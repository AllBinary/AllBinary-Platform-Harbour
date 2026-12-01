// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS NoScoreable INHERIT Scoreable
   METHOD initFields_NoScoreable()
   METHOD jinit_NoScoreable_0()
   METHOD addPoints_1(l_points)
   METHOD removePoints_1(l_points)
ENDCLASS

CREATE CLASS NoScoreable_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoScoreable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoScoreable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoScoreable_jstatics
    ::f_SINGLETON := NoScoreable():jinit_NoScoreable_0()
   RETURN Self

METHOD initFields_NoScoreable() CLASS NoScoreable
   NoScoreable_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NoScoreable_jstatics
        RETURN NoScoreable_jcls():f_SINGLETON

    
METHOD jinit_NoScoreable_0() CLASS NoScoreable
        ::Scoreable:jinit_Scoreable_1( 0 )
        ::initFields_NoScoreable()
   RETURN Self

    
METHOD addPoints_1(l_points) CLASS NoScoreable
    RETURN NIL

    
METHOD removePoints_1(l_points) CLASS NoScoreable
    RETURN NIL



