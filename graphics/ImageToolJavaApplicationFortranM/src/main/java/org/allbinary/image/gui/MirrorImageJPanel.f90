!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.image.gui
module MirrorImageJPanel_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use File_m
  use LogUtil_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ImageStrings_m
  use MirrorImageUtil_m
  use CommonStrings_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use Thread_m
  use Graphics_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: MirrorImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(BufferedImage), pointer :: f_result => null()
    class(ButtonGroup), pointer :: f_buttonGroup => null()
    class(JButton), pointer :: f_generateJButton => null()
    class(JCheckBox), pointer :: f_horizontalJCheckBox => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLayeredPane), pointer :: f_jLayeredPane1 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JPanel), pointer :: f_jPanel2 => null()
    class(JPanel), pointer :: f_jPanel3 => null()
    class(JRadioButton), pointer :: f_renameJRadioButton => null()
    class(JCheckBox), pointer :: f_verticleJCheckBox => null()
    class(JRadioButton), pointer :: f_writeOverOriginalJRadioButton => null()
  contains
    procedure :: jm_process_0 => MirrorImageJPanel_jm_process_0
    procedure :: jm_initComponents_0 => MirrorImageJPanel_jm_initComponents_0
    procedure :: jm_generateJButtonActionPerformed_1 => MirrorImageJPanel_jm_generateJButtonActionPerformed_1
    procedure :: jm_renameJRadioButtonActionPerformed_1 => MirrorImageJPanel_jm_renameJRadioButtonActionPerformed_1
    procedure :: jm_getImageProcessorInput_0 => MirrorImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => MirrorImageJPanel_jm_setImageProcessorInput_1
  end type

  ! MirrorImageJPanel used as a ImageProcessorInputCompositeInterface
  type, extends(ImageProcessorInputCompositeInterface) :: MirrorImageJPanel_jas_ImageProcessorInputCompositeInterface
    class(MirrorImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getImageProcessorInput_0 => MirrorImageJPanel_jas_ImageProcessorInputCompositeInte_84846904
    procedure :: jm_setImageProcessorInput_1 => MirrorImageJPanel_jas_ImageProcessorInputCompositeInte_54971b79
  end type


contains

  function MirrorImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MirrorImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MirrorImageJPanel)
      jresult => object
    class is (MirrorImageJPanel_jas_ImageProcessorInputCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function MirrorImageJPanel_jas_ImageProcessorInputCompositeInte_2c74267c(object) result(jresult)
    class(MirrorImageJPanel), target :: object
    class(MirrorImageJPanel_jas_ImageProcessorInputCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MirrorImageJPanel'
    jresult%jtarget => object
  end function

  recursive function MirrorImageJPanel_jas_ImageProcessorInputCompositeInte_84846904(this) result(jresult)
    class(MirrorImageJPanel_jas_ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), pointer :: jresult
    jresult => this%jtarget%jm_getImageProcessorInput_0()
  end function

  recursive subroutine MirrorImageJPanel_jas_ImageProcessorInputCompositeInte_54971b79(this, j_imageProcessorInput)
    class(MirrorImageJPanel_jas_ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    call this%jtarget%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end subroutine

  recursive function MirrorImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(MirrorImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MirrorImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3('Starting', this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
  end function

  recursive subroutine MirrorImageJPanel_jm_process_0(this)
    class(MirrorImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    logical :: j_isWritten
    integer(4) :: j_index
    class(Thread), pointer :: jtemp1
    class(MirrorImageUtil), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => Thread_jnew_0()
        call jtemp1%jm_start_0()
  end subroutine

  recursive subroutine MirrorImageJPanel_jm_initComponents_0(this)
    class(MirrorImageJPanel), target :: this
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_jPanel2Layout
    class(GroupLayout), pointer :: j_jPanel3Layout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jLayeredPane1 => JLayeredPane_jnew_0()
        this%f_buttonGroup => ButtonGroup_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jPanel2 => JPanel_jnew_0()
        this%f_horizontalJCheckBox => JCheckBox_jnew_0()
        this%f_verticleJCheckBox => JCheckBox_jnew_0()
        this%f_generateJButton => JButton_jnew_0()
        this%f_renameJRadioButton => JRadioButton_jnew_0()
        this%f_writeOverOriginalJRadioButton => JRadioButton_jnew_0()
        this%f_jPanel3 => JPanel_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstaticref1 => org_jstatic_jdesktop())
        jtemp4 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref1%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp4%jm_add_3(0, 522, Short_jstatic_MAX_VALUE()))
        associate (jstaticref2 => org_jstatic_jdesktop())
        jtemp5 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref2%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp5%jm_add_3(0, 230, Short_jstatic_MAX_VALUE()))
        call this%f_horizontalJCheckBox%jm_setSelected_1(.true.)
        call this%f_horizontalJCheckBox%jm_setText_1('Horizontal')
        call this%f_horizontalJCheckBox%jm_setEnabled_1(.false.)
        call this%f_verticleJCheckBox%jm_setText_1('Verticle')
        call this%f_verticleJCheckBox%jm_setEnabled_1(.false.)
        call this%f_generateJButton%jm_setText_1('Generate')
        call this%f_generateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_renameJRadioButton%jm_setText_1('Save As filename_mirror')
        call this%f_renameJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_writeOverOriginalJRadioButton%jm_setText_1('Write Over Original')
        j_jPanel2Layout => GroupLayout_jnew_1(this%f_jPanel2)
        call this%f_jPanel2%jm_setLayout_1(j_jPanel2Layout)
        jtemp17 => j_jPanel2Layout%jm_createSequentialGroup_0()
        associate (jstaticref3 => org_jstatic_jdesktop())
        jtemp16 => jtemp17%jm_addContainerGap_2(jstaticref3%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp15 => jtemp16%jm_add_1(this%f_verticleJCheckBox)
        associate (jstaticref4 => org_jstatic_jdesktop())
        jtemp14 => jtemp15%jm_addPreferredGap_1(jstaticref4%f_layout%f_LayoutStyle%f_UNRELATED)
        end associate
        jtemp13 => jtemp14%jm_add_1(this%f_horizontalJCheckBox)
        associate (jstaticref5 => org_jstatic_jdesktop())
        jtemp12 => jtemp13%jm_addPreferredGap_1(jstaticref5%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp11 => jtemp12%jm_add_1(this%f_writeOverOriginalJRadioButton)
        associate (jstaticref6 => org_jstatic_jdesktop())
        jtemp10 => jtemp11%jm_addPreferredGap_1(jstaticref6%f_layout%f_LayoutStyle%f_UNRELATED)
        end associate
        jtemp9 => jtemp10%jm_add_1(this%f_renameJRadioButton)
        associate (jstaticref7 => org_jstatic_jdesktop())
        jtemp8 => jtemp9%jm_addPreferredGap_1(jstaticref7%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp7 => jtemp8%jm_add_1(this%f_generateJButton)
        associate (jstaticref8 => org_jstatic_jdesktop())
        jtemp6 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref8%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel2Layout%jm_setHorizontalGroup_1(jtemp6%jm_add_1(jtemp7%jm_add_3(37, 37, 37)))
        associate (jstaticref9 => org_jstatic_jdesktop())
        jtemp25 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref9%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        jtemp24 => jtemp25%jm_add_1(this%f_horizontalJCheckBox)
        jtemp23 => jtemp24%jm_add_1(this%f_verticleJCheckBox)
        jtemp22 => jtemp23%jm_add_1(this%f_writeOverOriginalJRadioButton)
        jtemp21 => jtemp22%jm_add_1(this%f_renameJRadioButton)
        jtemp20 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp19 => jtemp20%jm_add_1(jtemp21%jm_add_1(this%f_generateJButton))
        associate (jstaticref10 => org_jstatic_jdesktop())
        jtemp18 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref10%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel2Layout%jm_setVerticalGroup_1(jtemp18%jm_add_1(jtemp19%jm_addContainerGap_0()))
        call this%f_jLabel2%jm_setText_1('Results:')
        j_jPanel3Layout => GroupLayout_jnew_1(this%f_jPanel3)
        call this%f_jPanel3%jm_setLayout_1(j_jPanel3Layout)
        jtemp28 => j_jPanel3Layout%jm_createSequentialGroup_0()
        jtemp27 => jtemp28%jm_add_1(this%f_jLabel2)
        associate (jstaticref11 => org_jstatic_jdesktop())
        jtemp26 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref11%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setHorizontalGroup_1(jtemp26%jm_add_1(jtemp27%jm_addContainerGap_2(433, Short_jstatic_MAX_VALUE())))
        associate (jstaticref12 => org_jstatic_jdesktop())
        jtemp29 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref12%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setVerticalGroup_1(jtemp29%jm_add_1(this%f_jLabel2))
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        jtemp35 => j_layout%jm_createSequentialGroup_0()
        jtemp34 => jtemp35%jm_addContainerGap_0()
        associate (jstaticref13 => org_jstatic_jdesktop())
        jtemp33 => jtemp34%jm_add_4(this%f_jPanel3, jstaticref13%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref13%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp37 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref14 => org_jstatic_jdesktop())
        jtemp32 => j_layout%jm_createParallelGroup_1(jstaticref14%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref15 => org_jstatic_jdesktop())
        jtemp36 => jtemp37%jm_add_4(this%f_jPanel2, jstaticref15%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref15%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        associate (jstaticref16 => org_jstatic_jdesktop())
        jtemp31 => jtemp32%jm_add_2(jstaticref16%f_layout%f_GroupLayout%f_TRAILING, jtemp33%jm_addContainerGap_0())
        end associate
        associate (jstaticref17 => org_jstatic_jdesktop())
        jtemp30 => jtemp31%jm_add_4(this%f_jPanel1, jstaticref17%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref17%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        associate (jstaticref18 => org_jstatic_jdesktop())
        call j_layout%jm_setHorizontalGroup_1(jtemp30%jm_add_1(jtemp36%jm_addContainerGap_2(jstaticref18%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
        jtemp43 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref19 => org_jstatic_jdesktop())
        jtemp42 => jtemp43%jm_add_4(this%f_jPanel2, jstaticref19%f_layout%f_GroupLayout%f_PREFERRED_SIZE, 25, jstaticref19%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref20 => org_jstatic_jdesktop())
        jtemp41 => jtemp42%jm_addPreferredGap_1(jstaticref20%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref21 => org_jstatic_jdesktop())
        jtemp40 => jtemp41%jm_add_4(this%f_jPanel3, jstaticref21%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref21%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref21%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref22 => org_jstatic_jdesktop())
        jtemp39 => jtemp40%jm_addPreferredGap_1(jstaticref22%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref23 => org_jstatic_jdesktop())
        jtemp38 => j_layout%jm_createParallelGroup_1(jstaticref23%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref24 => org_jstatic_jdesktop())
        call j_layout%jm_setVerticalGroup_1(jtemp38%jm_add_1(jtemp39%jm_add_4(this%f_jPanel1, jstaticref24%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref24%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine MirrorImageJPanel_jm_generateJButtonActionPerformed_1(this, j_evt)
    class(MirrorImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_process_0()
  end subroutine

  recursive subroutine MirrorImageJPanel_jm_renameJRadioButtonActionPerformed_1(this, j_evt)
    class(MirrorImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive function MirrorImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(MirrorImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine MirrorImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(MirrorImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine
end module MirrorImageJPanel_m

