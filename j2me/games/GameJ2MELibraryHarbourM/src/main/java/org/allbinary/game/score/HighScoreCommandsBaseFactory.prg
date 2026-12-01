// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoreCommandsBaseFactory INHERIT JObject
   VAR f_logUtil
   VAR f_HIGH_SCORE_COMMANDS
   MESSAGE initFields_HighScoreCommandsBaseFactory METHOD jm1()
   MESSAGE jinit_HighScoreCommandsBaseFactory_1 METHOD jm2(l_HIGH_SCORE_COMMANDS)
   METHOD isHighScoreCommand_1(l_command)
   METHOD getIndex_1(l_command)
ENDCLASS

CREATE CLASS HighScoreCommandsBaseFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoreCommandsBaseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreCommandsBaseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreCommandsBaseFactory_jstatics
   RETURN Self

METHOD jm1() CLASS HighScoreCommandsBaseFactory
   HighScoreCommandsBaseFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_HIGH_SCORE_COMMANDS) CLASS HighScoreCommandsBaseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoreCommandsBaseFactory()
        Self:f_HIGH_SCORE_COMMANDS := l_HIGH_SCORE_COMMANDS
   RETURN Self

    
METHOD isHighScoreCommand_1(l_command) CLASS HighScoreCommandsBaseFactory
   LOCAL l_index, jvforN69097
        l_index := JR_I32( Len( Self:f_HIGH_SCORE_COMMANDS ) - 1 )
        jvforN69097 := .T.
        DO WHILE IIF( jvforN69097, ( jvforN69097 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( JR_Eq( l_command, Self:f_HIGH_SCORE_COMMANDS[ l_index + 1 ] ) )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getIndex_1(l_command) CLASS HighScoreCommandsBaseFactory
   LOCAL l_index, jvforN69301
        l_index := JR_I32( Len( Self:f_HIGH_SCORE_COMMANDS ) - 1 )
        jvforN69301 := .T.
        DO WHILE IIF( jvforN69301, ( jvforN69301 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( JR_Eq( l_command, Self:f_HIGH_SCORE_COMMANDS[ l_index + 1 ] ) )
                RETURN l_index
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such Command" ) ) )



