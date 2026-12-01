// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS MirrorSpriteImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageStrings
   VAR f_imageProcessorInput
   VAR f_result
   VAR f_generateJButton
   VAR f_horizontalJCheckBox
   VAR f_imageHeightIsFrameSizeJCheckBox
   VAR f_jLabel2
   VAR f_jLayeredPane1
   VAR f_jPanel1
   VAR f_jPanel2
   VAR f_jPanel3
   VAR f_verticleJCheckBox
   VAR f_writeOverOriginalJCheckBox
   METHOD initFields_MirrorSpriteImageJPanel()
   METHOD jifaces()
   METHOD jinit_MirrorSpriteImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD initComponents_0()
   METHOD generateJButtonActionPerformed_1(l_evt)
   MESSAGE imageHeightIsFrameSizeJCheckBoxA_ce9c73b976 METHOD jm1(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
ENDCLASS

CREATE CLASS MirrorSpriteImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorSpriteImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorSpriteImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorSpriteImageJPanel_jstatics
   RETURN Self

METHOD initFields_MirrorSpriteImageJPanel() CLASS MirrorSpriteImageJPanel
   MirrorSpriteImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MirrorSpriteImageJPanel
   RETURN " ImageProcessorInputCompositeInterface " + ::JPanel:jifaces()

    
METHOD jinit_MirrorSpriteImageJPanel_1(l_imageProcessorInput) CLASS MirrorSpriteImageJPanel
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_MirrorSpriteImageJPanel()
        Self:f_logUtil:putF_3( e"Starting", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
   RETURN Self

    
METHOD process_0() CLASS MirrorSpriteImageJPanel
        MirrorSpriteImageJPanel_MirrorSp_738ecb164f():jinit_MirrorSpriteImageJPanel_Mi_701e85d1a6( Self ):start_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS MirrorSpriteImageJPanel
   LOCAL l_jPanel1Layout, l_jPanel2Layout, l_jPanel3Layout, l_layout
        ::f_jLayeredPane1 := JLayeredPane():jinit_JLayeredPane_0()
        Self:f_jPanel1 := MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca():jinit_MirrorSpriteImageJPanel_Mi_0b25709cf7( Self )
        Self:f_jPanel2 := JPanel():jinit_JPanel_0()
        Self:f_imageHeightIsFrameSizeJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_horizontalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_verticleJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_writeOverOriginalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_generateJButton := JButton():jinit_JButton_0()
        Self:f_jPanel3 := JPanel():jinit_JPanel_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 507, Short_jcls():f_MAX_VALUE ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 230, Short_jcls():f_MAX_VALUE ) )
        Self:f_imageHeightIsFrameSizeJCheckBox:setSelected_1( .T. )
        Self:f_imageHeightIsFrameSizeJCheckBox:setText_1( e"Image Height Is Frame Size" )
        Self:f_imageHeightIsFrameSizeJCheckBox:setEnabled_1( .F. )
        Self:f_imageHeightIsFrameSizeJCheckBox:addActionListener_1( MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb():jinit_MirrorSpriteImageJPanel_Mi_0b2570a0b8( Self ) )
        Self:f_horizontalJCheckBox:setSelected_1( .T. )
        Self:f_horizontalJCheckBox:setText_1( e"Horizontal" )
        Self:f_horizontalJCheckBox:setEnabled_1( .F. )
        Self:f_verticleJCheckBox:setText_1( e"Verticle" )
        Self:f_verticleJCheckBox:setEnabled_1( .F. )
        Self:f_writeOverOriginalJCheckBox:setText_1( e"Write Over Original" )
        Self:f_generateJButton:setText_1( e"Generate" )
        Self:f_generateJButton:addActionListener_1( MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc():jinit_MirrorSpriteImageJPanel_Mi_0b2570a479( Self ) )
        l_jPanel2Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel2 )
        Self:f_jPanel2:setLayout_1( l_jPanel2Layout )
        l_jPanel2Layout:setHorizontalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createSequentialGroup_0():addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( ::f_verticleJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_UNRELATED ):add_1( ::f_horizontalJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_imageHeightIsFrameSizeJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_writeOverOriginalJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_generateJButton ) ) )
        l_jPanel2Layout:setVerticalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createSequentialGroup_0():add_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_4( ::f_imageHeightIsFrameSizeJCheckBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( ::f_horizontalJCheckBox ):add_1( ::f_verticleJCheckBox ):add_1( ::f_writeOverOriginalJCheckBox ):add_4( ::f_generateJButton, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, 25, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ) ):addContainerGap_0() ) )
        Self:f_jLabel2:setText_1( e"Results:" )
        l_jPanel3Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel3 )
        Self:f_jPanel3:setLayout_1( l_jPanel3Layout )
        l_jPanel3Layout:setHorizontalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel3Layout:createSequentialGroup_0():add_1( ::f_jLabel2 ):addContainerGap_2( 448, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel3Layout:setVerticalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( ::f_jLabel2 ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, l_layout:createSequentialGroup_0():addContainerGap_0():add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addContainerGap_0() ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( l_layout:createSequentialGroup_0():add_4( ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_layout:createSequentialGroup_0():add_4( ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, 25, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD generateJButtonActionPerformed_1(l_evt) CLASS MirrorSpriteImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD jm1(l_evt) CLASS MirrorSpriteImageJPanel
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS MirrorSpriteImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS MirrorSpriteImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL


CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_738ecb164f INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_MirrorSpriteImageJPan_8d330639fb METHOD jm1()
   MESSAGE jinit_MirrorSpriteImageJPanel_Mi_701e85d1a6 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_738ecb164f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorSpriteImageJPanel_MirrorSp_738ecb164f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorSpriteImageJPanel_MirrorSp_738ecb164f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorSpriteImageJPanel_MirrorSp_738ecb164f_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorSpriteImageJPanel_MirrorSp_738ecb164f
   MirrorSpriteImageJPanel_MirrorSp_738ecb164f_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MirrorSpriteImageJPanel_MirrorSp_738ecb164f
            ::JThread:jinit_JThread_0(  )
            ::initFields_MirrorSpriteImageJPan_8d330639fb()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS MirrorSpriteImageJPanel_MirrorSp_738ecb164f
   LOCAL l_logUtil, l_generatedBufferedImageArray, l_imageProcessorInput, l_bufferedImageArray, l_index, jvforN76214, l_file, l_filePath, l_extensionIndex, l_isWritten, jvcN76071, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_generatedBufferedImageArray := NIL
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
                l_index := 0
                jvforN76214 := .T.
                DO WHILE IIF( jvforN76214, ( jvforN76214 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
                    l_generatedBufferedImageArray := MirrorImageUtil_jcls():getInstance_0():getImages_3( l_bufferedImageArray[ l_index + 1 ], ::f_jouter:f_verticleJCheckBox:isSelected_0(), ::f_jouter:f_horizontalJCheckBox:isSelected_0() )
                    ::f_jouter:f_result := BufferedImageUtil2_jcls():getInstance_0():createSpriteImage_1( l_generatedBufferedImageArray )
                    ::f_jouter:getParent_0():repaint_0()
                    l_file := l_imageProcessorInput:getFiles_0()[ l_index + 1 ]
                    IF ( ! ::f_jouter:f_writeOverOriginalJCheckBox:isSelected_0() )
                        l_filePath := l_file:getAbsolutePath_0()
                        l_extensionIndex := l_filePath:indexOf_1( ::f_jouter:f_imageStrings:f_PNG_EXTENSION )
                        l_filePath := ( ( l_filePath:substring_2( 0, l_extensionIndex ) + e"_mirror" ) + ::f_jouter:f_imageStrings:f_PNG_EXTENSION )
                        l_logUtil:putF_3( ( e"Renamed File: " + l_filePath ), Self, ::f_jouter:f_commonStrings:f_RUN )
                        l_file := JFile():jinit_JFile_1( l_filePath )
                    ENDIF
                    l_isWritten := ImageIO_jcls():write_3( ::f_jouter:f_result, ::f_jouter:f_imageStrings:f_PNG, l_file )
                    l_logUtil:putF_3( ( ( ( e"File: " + JR_Str( l_file ) ) + e" Wrote: " ) + JR_BoolString( l_isWritten ) ), Self, ::f_jouter:f_commonStrings:f_RUN )
                ENDDO
            RECOVER USING jvcN76071
                IF ValType( jvcN76071 ) != "C"
                    jvcN76071 := JR_Caught( jvcN76071 )
                    IF JR_InstanceOf( jvcN76071, "Exception" )
                    l_e := jvcN76071
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN76071 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca INHERIT JPanel
   VAR f_jouter
   MESSAGE initFields_MirrorSpriteImageJPan_26cbd0f19e METHOD jm1()
   MESSAGE jinit_MirrorSpriteImageJPanel_Mi_0b25709cf7 METHOD jm2(l_jouter)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca
   MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca
            ::JPanel:jinit_JPanel_0(  )
            ::initFields_MirrorSpriteImageJPan_26cbd0f19e()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD paint_1(l_graphics) CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4eca
            IF ( ::f_jouter:f_result != NIL )
                l_graphics:drawImage_6( ::f_jouter:f_result, 0, 0, ::f_jouter:f_result:getWidth_1( NIL ), ::f_jouter:f_result:getHeight_1( NIL ), NIL )
            ENDIF
        RETURN NIL


CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MirrorSpriteImageJPan_26cbd0f19f METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MirrorSpriteImageJPanel_Mi_0b2570a0b8 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb
   MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb_jcls()
   RETURN Self

METHOD jifaces() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb
   ::JObject:jinit_JObject_0()
   ::initFields_MirrorSpriteImageJPan_26cbd0f19f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecb
            ::f_jouter:imageHeightIsFrameSizeJCheckBoxA_ce9c73b976( l_evt )
        RETURN NIL


CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MirrorSpriteImageJPan_26cbd0f1a0 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MirrorSpriteImageJPanel_Mi_0b2570a479 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc
   MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc_jcls()
   RETURN Self

METHOD jifaces() CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc
   ::JObject:jinit_JObject_0()
   ::initFields_MirrorSpriteImageJPan_26cbd0f1a0()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MirrorSpriteImageJPanel_MirrorSp_3a03ff4ecc
            ::f_jouter:generateJButtonActionPerformed_1( l_evt )
        RETURN NIL



