// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS InventoryTag INHERIT TableTag
   VAR f_storeName
   METHOD initFields_InventoryTag()
   METHOD jinit_InventoryTag_0()
   METHOD setStoreName_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS InventoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryTag_jstatics
   RETURN Self

METHOD initFields_InventoryTag() CLASS InventoryTag
   InventoryTag_jcls()
   RETURN Self

    
METHOD jinit_InventoryTag_0() CLASS InventoryTag
        ::TableTag:jinit_TableTag_0(  )
        ::initFields_InventoryTag()
        ::setTagHelperFactory_1( InventoryHelperFactory():jinit_InventoryHelperFactory_0() )
        ::setTagRequestHelperFactory_1( InventoryRequestHelperFactory():jinit_InventoryRequestHelperFactory_0() )
   RETURN Self

    
METHOD setStoreName_1(l_value) CLASS InventoryTag
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD doStartTag_0() CLASS InventoryTag
   LOCAL l_parentTag, jvrv, jvx := "", jvcN68686, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    IF ( ( ( ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_BACKUP ) != 0 ) .AND. ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_RESTORE ) != 0 ) ) .AND. ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_CREATE ) != 0 ) ) .AND. ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DROP ) != 0 ) )
                        l_parentTag := ::getParent_0()
                        ParentInventoryTagHelper_jcls():getInstance_0():isValid_2( Self, l_parentTag )
                        ::getPropertiesHashMap_0():put_2( AbTagData_jcls():f_PARENT, l_parentTag )
                        ::getPropertiesHashMap_0():put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                    ENDIF
                    jvrv := ::TableTag:doStartTag_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "InventoryTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68686
            IF ValType( jvcN68686 ) != "C"
                jvcN68686 := JR_Caught( jvcN68686 )
                IF JR_InstanceOf( jvcN68686, "Exception" )
                l_e := jvcN68686
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "InventoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN68686 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



