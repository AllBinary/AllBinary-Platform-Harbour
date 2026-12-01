// Generated Code Do Not Modify
// package org.allbinary.game.ag.life
#include "hbclass.ch"

CREATE CLASS Life INHERIT JObject
   VAR f_lives INIT 0
   VAR f_startLives INIT 0
   VAR f_maxlives INIT 0
   METHOD initFields_Life()
   METHOD jifaces()
   METHOD jinit_Life_2(l_lives, l_maxlives)
   METHOD get_0()
   METHOD set_1(l_lives)
   METHOD reset_0()
   METHOD add_1(l_lives)
   METHOD isAlive_0()
   METHOD getMaxlives_0()
   METHOD reachedLimit_0()
   METHOD deaths_1(l_lives)
   METHOD getStartLives_0()
   METHOD setStartLives_1(l_startLives)
ENDCLASS

CREATE CLASS Life_jstatics
   VAR f_NO_LIFE
   METHOD jclinit()
   METHOD createLife_0()
ENDCLASS

FUNCTION Life_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Life_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Life_jstatics
    ::f_NO_LIFE := Life_jcls():createLife_0()
   RETURN Self

METHOD initFields_Life() CLASS Life
   Life_jcls()
   RETURN Self

METHOD jifaces() CLASS Life
   RETURN " LifeInterface " + ::JObject:jifaces()

    
METHOD createLife_0() CLASS Life_jstatics
   LOCAL jvrv, jvx := "", jvcN66085, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Life():jinit_Life_2( JR_I16( 0 ), JR_I16( 0 ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN66085
            IF ValType( jvcN66085 ) != "C"
                jvcN66085 := JR_Caught( jvcN66085 )
                IF JR_InstanceOf( jvcN66085, "Exception" )
                l_e := jvcN66085
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN66085 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jinit_Life_2(l_lives, l_maxlives) CLASS Life
   ::JObject:jinit_JObject_0()
   ::initFields_Life()
        Self:f_maxlives := l_maxlives
        IF ( l_lives > Self:f_maxlives )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"To Many Lives" ) ) )
        ENDIF
        Self:f_lives := l_lives
        Self:f_startLives := l_lives
   RETURN Self

    
METHOD get_0() CLASS Life
        RETURN Self:f_lives

    
METHOD set_1(l_lives) CLASS Life
        Self:f_lives := l_lives
    RETURN NIL

    
METHOD reset_0() CLASS Life
        Self:f_lives := Self:f_startLives
    RETURN NIL

    
METHOD add_1(l_lives) CLASS Life
        IF ( ! ::reachedLimit_0() )
            IF ( JR_I32( Self:f_lives + l_lives ) <= ::getMaxlives_0() )
                Self:f_lives := JR_I16( (JR_I32( Self:f_lives + l_lives )) )
            ELSE
                Self:f_lives := ::getMaxlives_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD isAlive_0() CLASS Life
        IF ( Self:f_lives <= 0 )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD getMaxlives_0() CLASS Life
        RETURN Self:f_maxlives

    
METHOD reachedLimit_0() CLASS Life
        IF ( ( Self:f_lives > Self:f_maxlives ) .OR. ( Self:f_lives < 0 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD deaths_1(l_lives) CLASS Life
        IF ( ! ::reachedLimit_0() )
            IF ( JR_I32( Self:f_lives - l_lives ) >= 0 )
                Self:f_lives := JR_I16( (JR_I32( Self:f_lives - l_lives )) )
            ELSE
                Self:f_lives := 0
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getStartLives_0() CLASS Life
        RETURN Self:f_startLives

    
METHOD setStartLives_1(l_startLives) CLASS Life
        Self:f_startLives := l_startLives
    RETURN NIL



