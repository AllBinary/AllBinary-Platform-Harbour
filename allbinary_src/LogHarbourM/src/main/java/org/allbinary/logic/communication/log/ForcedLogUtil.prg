// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS ForcedLogUtil INHERIT JObject
   METHOD initFields_ForcedLogUtil()
   METHOD jinit_ForcedLogUtil_0()
ENDCLASS

CREATE CLASS ForcedLogUtil_jstatics
   METHOD jclinit()
   METHOD log_2(l_message, l_anyType)
ENDCLASS

FUNCTION ForcedLogUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ForcedLogUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ForcedLogUtil_jstatics
   RETURN Self

METHOD initFields_ForcedLogUtil() CLASS ForcedLogUtil
   ForcedLogUtil_jcls()
   RETURN Self

METHOD jinit_ForcedLogUtil_0() CLASS ForcedLogUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ForcedLogUtil()
   RETURN Self

    
METHOD log_2(l_message, l_anyType) CLASS ForcedLogUtil_jstatics
   LOCAL jvcN66471, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Break( JR_Throwable( Exception():jinit_Exception_1( l_message ) ) )
        RECOVER USING jvcN66471
            IF ValType( jvcN66471 ) != "C"
                jvcN66471 := JR_Caught( jvcN66471 )
                IF JR_InstanceOf( jvcN66471, "Exception" )
                l_e := jvcN66471
            PreLogUtil_jcls():putOE_4( CommonStrings_jcls():getInstance_0():f_EXCEPTION, l_anyType, e"log", l_e )
                ELSE
                    Break( jvcN66471 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



