// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS MirrorImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageStrings
   VAR f_imageProcessorInput
   VAR f_result
   VAR f_buttonGroup
   VAR f_generateJButton
   VAR f_horizontalJCheckBox
   VAR f_jLabel2
   VAR f_jLayeredPane1
   VAR f_jPanel1
   VAR f_jPanel2
   VAR f_jPanel3
   VAR f_renameJRadioButton
   VAR f_verticleJCheckBox
   VAR f_writeOverOriginalJRadioButton
   METHOD initFields_MirrorImageJPanel()
   METHOD jifaces()
   METHOD jinit_MirrorImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD initComponents_0()
   METHOD generateJButtonActionPerformed_1(l_evt)
   METHOD renameJRadioButtonActionPerformed_1(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
ENDCLASS

CREATE CLASS MirrorImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorImageJPanel_jstatics
   RETURN Self

METHOD initFields_MirrorImageJPanel() CLASS MirrorImageJPanel
   MirrorImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MirrorImageJPanel
   RETURN " ImageProcessorInputCompositeInterface " + ::JPanel:jifaces()

    
METHOD jinit_MirrorImageJPanel_1(l_imageProcessorInput) CLASS MirrorImageJPanel
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_MirrorImageJPanel()
        Self:f_logUtil:putF_3( e"Starting", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
   RETURN Self

    
METHOD process_0() CLASS MirrorImageJPanel
        MirrorImageJPanel_MirrorImageJPa_8e518160c5():jinit_MirrorImageJPanel_MirrorIm_7092bf861c( Self ):start_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS MirrorImageJPanel
   LOCAL l_jPanel1Layout, l_jPanel2Layout, l_jPanel3Layout, l_layout
        ::f_jLayeredPane1 := JLayeredPane():jinit_JLayeredPane_0()
        Self:f_buttonGroup := ButtonGroup():jinit_ButtonGroup_0()
        Self:f_jPanel1 := MirrorImageJPanel_MirrorImageJPa_f1e14c7394():jinit_MirrorImageJPanel_MirrorIm_81646f17c1( Self )
        Self:f_jPanel2 := JPanel():jinit_JPanel_0()
        Self:f_horizontalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_verticleJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_generateJButton := JButton():jinit_JButton_0()
        Self:f_renameJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_writeOverOriginalJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_jPanel3 := JPanel():jinit_JPanel_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 522, Short_jcls():f_MAX_VALUE ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 230, Short_jcls():f_MAX_VALUE ) )
        Self:f_horizontalJCheckBox:setSelected_1( .T. )
        Self:f_horizontalJCheckBox:setText_1( e"Horizontal" )
        Self:f_horizontalJCheckBox:setEnabled_1( .F. )
        Self:f_verticleJCheckBox:setText_1( e"Verticle" )
        Self:f_verticleJCheckBox:setEnabled_1( .F. )
        Self:f_generateJButton:setText_1( e"Generate" )
        Self:f_generateJButton:addActionListener_1( MirrorImageJPanel_MirrorImageJPa_f1e14c7395():jinit_MirrorImageJPanel_MirrorIm_81646f1b82( Self ) )
        Self:f_renameJRadioButton:setText_1( e"Save As filename_mirror" )
        Self:f_renameJRadioButton:addActionListener_1( MirrorImageJPanel_MirrorImageJPa_f1e14c7396():jinit_MirrorImageJPanel_MirrorIm_81646f1f43( Self ) )
        Self:f_writeOverOriginalJRadioButton:setText_1( e"Write Over Original" )
        l_jPanel2Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel2 )
        Self:f_jPanel2:setLayout_1( l_jPanel2Layout )
        l_jPanel2Layout:setHorizontalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createSequentialGroup_0():addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( ::f_verticleJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_UNRELATED ):add_1( ::f_horizontalJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_writeOverOriginalJRadioButton ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_UNRELATED ):add_1( ::f_renameJRadioButton ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_generateJButton ):add_3( 37, 37, 37 ) ) )
        l_jPanel2Layout:setVerticalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createSequentialGroup_0():add_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_1( ::f_horizontalJCheckBox ):add_1( ::f_verticleJCheckBox ):add_1( ::f_writeOverOriginalJRadioButton ):add_1( ::f_renameJRadioButton ):add_1( ::f_generateJButton ) ):addContainerGap_0() ) )
        Self:f_jLabel2:setText_1( e"Results:" )
        l_jPanel3Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel3 )
        Self:f_jPanel3:setLayout_1( l_jPanel3Layout )
        l_jPanel3Layout:setHorizontalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel3Layout:createSequentialGroup_0():add_1( ::f_jLabel2 ):addContainerGap_2( 433, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel3Layout:setVerticalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( ::f_jLabel2 ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, l_layout:createSequentialGroup_0():addContainerGap_0():add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addContainerGap_0() ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( l_layout:createSequentialGroup_0():add_4( ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_layout:createSequentialGroup_0():add_4( ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, 25, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD generateJButtonActionPerformed_1(l_evt) CLASS MirrorImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD renameJRadioButtonActionPerformed_1(l_evt) CLASS MirrorImageJPanel
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS MirrorImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS MirrorImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL


CREATE CLASS MirrorImageJPanel_MirrorImageJPa_8e518160c5 INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_MirrorImageJPanel_Mir_ba7ff3a671 METHOD jm1()
   MESSAGE jinit_MirrorImageJPanel_MirrorIm_7092bf861c METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS MirrorImageJPanel_MirrorImageJPa_8e518160c5_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorImageJPanel_MirrorImageJPa_8e518160c5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorImageJPanel_MirrorImageJPa_8e518160c5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorImageJPanel_MirrorImageJPa_8e518160c5_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorImageJPanel_MirrorImageJPa_8e518160c5
   MirrorImageJPanel_MirrorImageJPa_8e518160c5_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MirrorImageJPanel_MirrorImageJPa_8e518160c5
            ::JThread:jinit_JThread_0(  )
            ::initFields_MirrorImageJPanel_Mir_ba7ff3a671()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS MirrorImageJPanel_MirrorImageJPa_8e518160c5
   LOCAL l_logUtil, l_imageProcessorInput, l_bufferedImageArray, l_index, jvforN75988, l_file, l_filePath, l_extensionIndex, l_isWritten, jvcN75873, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
                l_index := 0
                jvforN75988 := .T.
                DO WHILE IIF( jvforN75988, ( jvforN75988 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
                    ::f_jouter:f_result := MirrorImageUtil_jcls():getInstance_0():getImage_3( l_bufferedImageArray[ l_index + 1 ], ::f_jouter:f_verticleJCheckBox:isSelected_0(), ::f_jouter:f_horizontalJCheckBox:isSelected_0() )
                    l_file := l_imageProcessorInput:getFiles_0()[ l_index + 1 ]
                    IF ::f_jouter:f_writeOverOriginalJRadioButton:isSelected_0()
                    ELSEIF ::f_jouter:f_renameJRadioButton:isSelected_0()
                        l_filePath := l_file:getAbsolutePath_0()
                        l_extensionIndex := l_filePath:indexOf_1( ::f_jouter:f_imageStrings:f_PNG_EXTENSION )
                        l_filePath := ( ( l_filePath:substring_2( 0, l_extensionIndex ) + e"_mirror" ) + ::f_jouter:f_imageStrings:f_PNG_EXTENSION )
                        l_logUtil:putF_3( ( e"Renamed File: " + l_filePath ), Self, ::f_jouter:f_commonStrings:f_RUN )
                        l_file := JFile():jinit_JFile_1( l_filePath )
                    ENDIF
                    l_isWritten := ImageIO_jcls():write_3( ::f_jouter:f_result, ::f_jouter:f_imageStrings:f_PNG, l_file )
                    l_logUtil:putF_3( ( ( ( e"File: " + JR_Str( l_file ) ) + e" Wrote: " ) + JR_BoolString( l_isWritten ) ), Self, ::f_jouter:f_commonStrings:f_RUN )
                    ::f_jouter:getParent_0():repaint_0()
                ENDDO
            RECOVER USING jvcN75873
                IF ValType( jvcN75873 ) != "C"
                    jvcN75873 := JR_Caught( jvcN75873 )
                    IF JR_InstanceOf( jvcN75873, "Exception" )
                    l_e := jvcN75873
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN75873 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7394 INHERIT JPanel
   VAR f_jouter
   MESSAGE initFields_MirrorImageJPanel_Mir_e96afcb468 METHOD jm1()
   MESSAGE jinit_MirrorImageJPanel_MirrorIm_81646f17c1 METHOD jm2(l_jouter)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7394_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorImageJPanel_MirrorImageJPa_f1e14c7394_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorImageJPanel_MirrorImageJPa_f1e14c7394_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7394_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7394
   MirrorImageJPanel_MirrorImageJPa_f1e14c7394_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7394
            ::JPanel:jinit_JPanel_0(  )
            ::initFields_MirrorImageJPanel_Mir_e96afcb468()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD paint_1(l_graphics) CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7394
            IF ( ::f_jouter:f_result != NIL )
                l_graphics:drawImage_6( ::f_jouter:f_result, 0, 0, ::f_jouter:f_result:getWidth_1( NIL ), ::f_jouter:f_result:getHeight_1( NIL ), NIL )
            ENDIF
        RETURN NIL


CREATE CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MirrorImageJPanel_Mir_e96afcb469 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MirrorImageJPanel_MirrorIm_81646f1b82 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorImageJPanel_MirrorImageJPa_f1e14c7395_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorImageJPanel_MirrorImageJPa_f1e14c7395_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395
   MirrorImageJPanel_MirrorImageJPa_f1e14c7395_jcls()
   RETURN Self

METHOD jifaces() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395
   ::JObject:jinit_JObject_0()
   ::initFields_MirrorImageJPanel_Mir_e96afcb469()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7395
            ::f_jouter:generateJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MirrorImageJPanel_Mir_e96afcb46a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MirrorImageJPanel_MirrorIm_81646f1f43 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MirrorImageJPanel_MirrorImageJPa_f1e14c7396_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorImageJPanel_MirrorImageJPa_f1e14c7396_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396_jstatics
   RETURN Self

METHOD jm1() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396
   MirrorImageJPanel_MirrorImageJPa_f1e14c7396_jcls()
   RETURN Self

METHOD jifaces() CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396
   ::JObject:jinit_JObject_0()
   ::initFields_MirrorImageJPanel_Mir_e96afcb46a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MirrorImageJPanel_MirrorImageJPa_f1e14c7396
            ::f_jouter:renameJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL



