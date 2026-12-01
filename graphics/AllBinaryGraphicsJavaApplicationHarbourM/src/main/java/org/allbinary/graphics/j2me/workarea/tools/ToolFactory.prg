// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS ToolFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_selectedTool
   VAR f_tool
   VAR f_SELECTED_LABEL
   METHOD initFields_ToolFactory()
   METHOD jinit_ToolFactory_0()
   METHOD setSelectedTool_1(l_tool)
   METHOD getSelectedToolFactory_0()
ENDCLASS

CREATE CLASS ToolFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ToolFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolFactory_jstatics
    ::f_instance := ToolFactory():jinit_ToolFactory_0()
   RETURN Self

METHOD initFields_ToolFactory() CLASS ToolFactory
   ToolFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_selectedTool := NIL
    ::f_tool := NIL
    ::f_SELECTED_LABEL := e"Selected: "
   RETURN Self

METHOD jinit_ToolFactory_0() CLASS ToolFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ToolFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ToolFactory_jstatics
        RETURN ToolFactory_jcls():f_instance

    
METHOD setSelectedTool_1(l_tool) CLASS ToolFactory
   LOCAL jvcN67926, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            StatusFactory_jcls():getInstance_0():setStatus_1( ( Self:f_SELECTED_LABEL + l_tool ) )
            Self:f_tool := l_tool
        RECOVER USING jvcN67926
            IF ValType( jvcN67926 ) != "C"
                jvcN67926 := JR_Caught( jvcN67926 )
                IF JR_InstanceOf( jvcN67926, "Exception" )
                l_e := jvcN67926
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setSelectionTool", l_e )
                ELSE
                    Break( jvcN67926 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getSelectedToolFactory_0() CLASS ToolFactory
        StatusFactory_jcls():getInstance_0():setStatus_1( ( e"Tool In Use: " + Self:f_tool ) )
        IF ( Self:f_tool != NIL )
            Self:f_selectedTool := GraphicItemFactory_jcls():getInstance_0():getInstance_1( Self:f_tool )
            Self:f_logUtil:putF_3( ( e"New Tool: " + JR_Str( Self:f_selectedTool ) ), Self, e"getSelectedToolFactory" )
            RETURN Self:f_selectedTool
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL



