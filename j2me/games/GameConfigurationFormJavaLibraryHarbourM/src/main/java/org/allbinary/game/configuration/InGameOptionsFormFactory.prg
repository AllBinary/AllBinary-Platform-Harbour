// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS InGameOptionsFormFactory INHERIT JObject
   VAR f_logUtil
   VAR f_SINGLETON
   METHOD initFields_InGameOptionsFormFactory()
   METHOD jinit_InGameOptionsFormFactory_0()
   METHOD init_5(l_commandListener, l_initInterface, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD get_0()
ENDCLASS

CREATE CLASS InGameOptionsFormFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InGameOptionsFormFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InGameOptionsFormFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InGameOptionsFormFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_InGameOptionsFormFactory() CLASS InGameOptionsFormFactory
   InGameOptionsFormFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_SINGLETON := CommandForm_jcls():getNullCommandForm_0()
   RETURN Self

METHOD jinit_InGameOptionsFormFactory_0() CLASS InGameOptionsFormFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InGameOptionsFormFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS InGameOptionsFormFactory_jstatics
        IF ( JR_Eq( InGameOptionsFormFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            InGameOptionsFormFactory_jcls():f_instance := InGameOptionsFormFactory():jinit_InGameOptionsFormFactory_0()
        ENDIF
        RETURN InGameOptionsFormFactory_jcls():f_instance

    
METHOD init_5(l_commandListener, l_initInterface, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS InGameOptionsFormFactory
   LOCAL jvcN75715, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( Self:f_SINGLETON, CommandForm_jcls():getNullCommandForm_0() ) )
                l_initInterface:init_0()
                Self:f_SINGLETON := InGameOptionsForm():jinit_InGameOptionsForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
            ENDIF
        RECOVER USING jvcN75715
            IF ValType( jvcN75715 ) != "C"
                jvcN75715 := JR_Caught( jvcN75715 )
                IF JR_InstanceOf( jvcN75715, "Exception" )
                l_e := jvcN75715
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN75715 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_0() CLASS InGameOptionsFormFactory
        RETURN Self:f_SINGLETON



