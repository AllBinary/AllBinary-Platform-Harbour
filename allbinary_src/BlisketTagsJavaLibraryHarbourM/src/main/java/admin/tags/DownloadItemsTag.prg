// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS DownloadItemsTag INHERIT TableTag
   METHOD initFields_DownloadItemsTag()
   METHOD jinit_DownloadItemsTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS DownloadItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsTag_jstatics
   RETURN Self

METHOD initFields_DownloadItemsTag() CLASS DownloadItemsTag
   DownloadItemsTag_jcls()
   RETURN Self

    
METHOD jinit_DownloadItemsTag_0() CLASS DownloadItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_DownloadItemsTag()
        ::setTagHelperFactory_1( DownloadItemsHelperFactory():jinit_DownloadItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( DownloadItemsRequestHelperFactory():jinit_DownloadItemsRequestHelperFactory_0() )
   RETURN Self

    
METHOD doStartTag_0() CLASS DownloadItemsTag
   LOCAL l_parentTag, jvrv, jvx := "", jvcN68338, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    IF ( ( ( ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_BACKUP ) != 0 ) .AND. ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_RESTORE ) != 0 ) ) .AND. ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_CREATE ) != 0 ) ) .AND. ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DROP ) != 0 ) )
                        l_parentTag := ::getParent_0()
                        ParentInventoryTagHelper_jcls():getInstance_0():isValid_2( Self, l_parentTag )
                        ::getPropertiesHashMap_0():put_2( AbTagData_jcls():f_PARENT, l_parentTag )
                    ENDIF
                    jvrv := ::TableTag:doStartTag_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "DownloadItemsTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68338
            IF ValType( jvcN68338 ) != "C"
                jvcN68338 := JR_Caught( jvcN68338 )
                IF JR_InstanceOf( jvcN68338, "Exception" )
                l_e := jvcN68338
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "DownloadItemsTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN68338 )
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



