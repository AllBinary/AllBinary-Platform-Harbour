// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS TestRemoteHighScoresNotFinished INHERIT JObject
   MESSAGE initFields_TestRemoteHighScoresNotFinished METHOD jm1()
   MESSAGE jinit_TestRemoteHighScoresNotFinished_0 METHOD jm2()
ENDCLASS

CREATE CLASS TestRemoteHighScoresNotFinished_jstatics
   VAR f_PATH INIT e"G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION TestRemoteHighScoresNotFinished_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestRemoteHighScoresNotFinished_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestRemoteHighScoresNotFinished_jstatics
   RETURN Self

METHOD jm1() CLASS TestRemoteHighScoresNotFinished
   TestRemoteHighScoresNotFinished_jcls()
   RETURN Self

    
METHOD jm2() CLASS TestRemoteHighScoresNotFinished
   ::JObject:jinit_JObject_0()
   ::initFields_TestRemoteHighScoresNotFinished()
   RETURN Self

    
METHOD main_1(l_args) CLASS TestRemoteHighScoresNotFinished_jstatics
        TestRemoteHighScoresNotFinished():jinit_TestRemoteHighScoresNotFinished_0()
    RETURN NIL



