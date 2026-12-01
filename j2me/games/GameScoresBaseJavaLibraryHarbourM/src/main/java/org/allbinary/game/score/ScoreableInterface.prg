// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS ScoreableInterface INHERIT JObject
   METHOD jinit_ScoreableInterface_0()
   METHOD getPoints_0()
   METHOD addPoints_1(l_points)
   METHOD removePoints_1(l_points)
ENDCLASS

CREATE CLASS ScoreableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScoreableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScoreableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScoreableInterface_jstatics
   RETURN Self

METHOD jinit_ScoreableInterface_0() CLASS ScoreableInterface
   RETURN Self

    
METHOD getPoints_0() CLASS ScoreableInterface
   Break( JR_AbstractMethod( "getPoints" ) )
   RETURN NIL

    
METHOD addPoints_1(l_points) CLASS ScoreableInterface
   Break( JR_AbstractMethod( "addPoints" ) )
   RETURN NIL

    
METHOD removePoints_1(l_points) CLASS ScoreableInterface
   Break( JR_AbstractMethod( "removePoints" ) )
   RETURN NIL



