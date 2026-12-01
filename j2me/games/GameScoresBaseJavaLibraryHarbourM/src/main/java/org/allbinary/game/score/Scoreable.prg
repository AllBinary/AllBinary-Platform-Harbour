// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS Scoreable INHERIT JObject
   VAR f_points INIT 0
   METHOD initFields_Scoreable()
   METHOD jifaces()
   METHOD jinit_Scoreable_1(l_points)
   METHOD addPoints_1(l_points)
   METHOD removePoints_1(l_points)
   METHOD setPoints_1(l_points)
   METHOD getPoints_0()
ENDCLASS

CREATE CLASS Scoreable_jstatics
   VAR f_ID
   METHOD jclinit()
ENDCLASS

FUNCTION Scoreable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Scoreable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Scoreable_jstatics
    ::f_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 3 )
   RETURN Self

METHOD initFields_Scoreable() CLASS Scoreable
   Scoreable_jcls()
   RETURN Self

METHOD jifaces() CLASS Scoreable
   RETURN " ScoreableInterface " + ::JObject:jifaces()

    
METHOD jinit_Scoreable_1(l_points) CLASS Scoreable
   ::JObject:jinit_JObject_0()
   ::initFields_Scoreable()
        Self:f_points := l_points
   RETURN Self

    
METHOD addPoints_1(l_points) CLASS Scoreable
        Self:f_points := JR_I32( Self:f_points + l_points )
    RETURN NIL

    
METHOD removePoints_1(l_points) CLASS Scoreable
        Self:f_points := JR_I32( Self:f_points - l_points )
    RETURN NIL

    
METHOD setPoints_1(l_points) CLASS Scoreable
        Self:f_points := l_points
    RETURN NIL

    
METHOD getPoints_0() CLASS Scoreable
        RETURN Self:f_points



