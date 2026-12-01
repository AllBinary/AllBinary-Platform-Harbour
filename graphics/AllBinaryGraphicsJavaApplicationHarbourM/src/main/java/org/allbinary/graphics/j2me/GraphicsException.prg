// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me
#include "hbclass.ch"

CREATE CLASS GraphicsException INHERIT Exception
   VAR f_logUtil
   VAR f_guiLog
   METHOD initFields_GraphicsException()
   METHOD jinit_GraphicsException_3_String_Any_String(l_msg, l_obj, l_method)
   METHOD jinit_GraphicsException_3_String_cc78dabb02(l_msg, l_className, l_method)
   METHOD jinit_GraphicsException_3(a1, a2, a3)
ENDCLASS

CREATE CLASS GraphicsException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GraphicsException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsException_jstatics
   RETURN Self

METHOD initFields_GraphicsException() CLASS GraphicsException
   GraphicsException_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_guiLog := GuiLog_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GraphicsException_3_String_Any_String(l_msg, l_obj, l_method) CLASS GraphicsException
   LOCAL jvcN67553, l_e
        ::Exception:jinit_Exception_1( l_msg )
        ::initFields_GraphicsException()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_guiLog:showDialog_1( l_msg )
            Self:f_logUtil:put_4( l_msg, l_obj, l_method, Self )
        RECOVER USING jvcN67553
            IF ValType( jvcN67553 ) != "C"
                jvcN67553 := JR_Caught( jvcN67553 )
                IF JR_InstanceOf( jvcN67553, "Exception" )
                l_e := jvcN67553
                ELSE
                    Break( jvcN67553 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jinit_GraphicsException_3_String_cc78dabb02(l_msg, l_className, l_method) CLASS GraphicsException
   LOCAL jvcN67771, l_e
        ::Exception:jinit_Exception_1( l_msg )
        ::initFields_GraphicsException()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_guiLog:showDialog_1( l_msg )
            Self:f_logUtil:put_4( l_msg, l_className, l_method, Self )
        RECOVER USING jvcN67771
            IF ValType( jvcN67771 ) != "C"
                jvcN67771 := JR_Caught( jvcN67771 )
                IF JR_InstanceOf( jvcN67771, "Exception" )
                l_e := jvcN67771
                ELSE
                    Break( jvcN67771 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self


METHOD jinit_GraphicsException_3(a1, a2, a3) CLASS GraphicsException
    IF JR_IsStr(a1) .AND. JR_IsStr(a2) .AND. JR_IsStr(a3)
        RETURN ::jinit_GraphicsException_3_String_cc78dabb02(a1, a2, a3)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsStr(a3)
        RETURN ::jinit_GraphicsException_3_String_Any_String(a1, a2, a3)
    ENDIF
    RETURN ::jinit_GraphicsException_3_String_cc78dabb02(a1, a2, a3)


