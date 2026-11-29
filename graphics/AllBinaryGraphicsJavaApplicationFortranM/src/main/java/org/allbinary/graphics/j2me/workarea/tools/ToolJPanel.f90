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
! package org.allbinary.graphics.j2me.workarea.tools
module ToolJPanel_m
  use JR_m
  use Font_m
  use GridLayout_m
  use MouseAdapter_m
  use MouseEvent_m
  use LinesGraphicItem_m
  use ToolFactory_m
  implicit none

  type, extends(JPanel) :: ToolJPanel
    class(JButton), pointer :: f_arcJButton => null()
    class(JButton), pointer :: f_charJButton => null()
    class(JList), pointer :: f_colorJList => null()
    class(JPanel), pointer :: f_colorJPanel => null()
    class(JButton), pointer :: f_dottedArcJButton => null()
    class(JButton), pointer :: f_dottedFillArcJButton => null()
    class(JButton), pointer :: f_dottedFillRectJButton => null()
    class(JButton), pointer :: f_dottedFillRountRectJButton => null()
    class(JButton), pointer :: f_dottedLineJButton => null()
    class(JButton), pointer :: f_dottedRectButton => null()
    class(JButton), pointer :: f_fillArcJButton => null()
    class(JButton), pointer :: f_fillRectJButton => null()
    class(JButton), pointer :: f_fillRoundRectJButton => null()
    class(JButton), pointer :: f_imageJButton => null()
    class(JButton), pointer :: f_lineJButton => null()
    class(JButton), pointer :: f_rectJButton => null()
    class(JButton), pointer :: f_roundRectJButton => null()
    class(JButton), pointer :: f_stringJButton => null()
  contains
    procedure :: jm_initComponents_0 => ToolJPanel_jm_initComponents_0
    procedure :: jm_dottedFillRountRectJButtonMousePressed_1 => ToolJPanel_jm_dottedFillRountRectJButtonMousePressed_1
    procedure :: jm_dottedFillArcJButtonMousePressed_1 => ToolJPanel_jm_dottedFillArcJButtonMousePressed_1
    procedure :: jm_dottedFillRectJButtonMousePressed_1 => ToolJPanel_jm_dottedFillRectJButtonMousePressed_1
    procedure :: jm_dottedArcJButtonMousePressed_1 => ToolJPanel_jm_dottedArcJButtonMousePressed_1
    procedure :: jm_dottedRectButtonMousePressed_1 => ToolJPanel_jm_dottedRectButtonMousePressed_1
    procedure :: jm_dottedLineJButtonMousePressed_1 => ToolJPanel_jm_dottedLineJButtonMousePressed_1
    procedure :: jm_fillRoundRectJButtonMousePressed_1 => ToolJPanel_jm_fillRoundRectJButtonMousePressed_1
    procedure :: jm_fillRectJButtonMousePressed_1 => ToolJPanel_jm_fillRectJButtonMousePressed_1
    procedure :: jm_fillArcJButtonMousePressed_1 => ToolJPanel_jm_fillArcJButtonMousePressed_1
    procedure :: jm_imageJButtonMousePressed_1 => ToolJPanel_jm_imageJButtonMousePressed_1
    procedure :: jm_roundRectJButtonMousePressed_1 => ToolJPanel_jm_roundRectJButtonMousePressed_1
    procedure :: jm_charJButtonMousePressed_1 => ToolJPanel_jm_charJButtonMousePressed_1
    procedure :: jm_stringJButtonMousePressed_1 => ToolJPanel_jm_stringJButtonMousePressed_1
    procedure :: jm_arcJButtonMousePressed_1 => ToolJPanel_jm_arcJButtonMousePressed_1
    procedure :: jm_rectJButtonMouseClicked_1 => ToolJPanel_jm_rectJButtonMouseClicked_1
    procedure :: jm_lineJButtonMouseClicked_1 => ToolJPanel_jm_lineJButtonMouseClicked_1
  end type


contains

  function ToolJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ToolJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ToolJPanel)
      jresult => object
    end select
  end function

  recursive function ToolJPanel_jnew_0() result(this)
    class(ToolJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ToolJPanel'
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
  end function

  recursive subroutine ToolJPanel_jm_initComponents_0(this)
    class(ToolJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_lineJButton => JButton_jnew_0()
        this%f_rectJButton => JButton_jnew_0()
        this%f_arcJButton => JButton_jnew_0()
        this%f_stringJButton => JButton_jnew_0()
        this%f_charJButton => JButton_jnew_0()
        this%f_roundRectJButton => JButton_jnew_0()
        this%f_imageJButton => JButton_jnew_0()
        this%f_fillArcJButton => JButton_jnew_0()
        this%f_fillRectJButton => JButton_jnew_0()
        this%f_fillRoundRectJButton => JButton_jnew_0()
        this%f_dottedLineJButton => JButton_jnew_0()
        this%f_dottedRectButton => JButton_jnew_0()
        this%f_dottedArcJButton => JButton_jnew_0()
        this%f_dottedFillRectJButton => JButton_jnew_0()
        this%f_dottedFillArcJButton => JButton_jnew_0()
        this%f_dottedFillRountRectJButton => JButton_jnew_0()
        this%f_colorJPanel => JPanel_jnew_0()
        this%f_colorJList => JList_jnew_0()
        call this%jm_setLayout_1(GridLayout_jnew_2(17, 1))
        call this%f_lineJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_lineJButton%jm_setText_1(LinesGraphicItem_jm_getStaticName_0())
        call this%f_lineJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_lineJButton)
        call this%f_rectJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_rectJButton%jm_setText_1('Rect')
        call this%f_rectJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_rectJButton)
        call this%f_arcJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_arcJButton%jm_setText_1('Arc')
        call this%f_arcJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_arcJButton)
        call this%f_stringJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_stringJButton%jm_setText_1('String')
        call this%f_stringJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_stringJButton)
        call this%f_charJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_charJButton%jm_setText_1('Char')
        call this%f_charJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_charJButton)
        call this%f_roundRectJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_roundRectJButton%jm_setText_1('Round Rect')
        call this%f_roundRectJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_roundRectJButton)
        call this%f_imageJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_imageJButton%jm_setText_1('Image')
        call this%f_imageJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_imageJButton)
        call this%f_fillArcJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_fillArcJButton%jm_setText_1('Fill Arc')
        call this%f_fillArcJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_fillArcJButton)
        call this%f_fillRectJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_fillRectJButton%jm_setText_1('Fill Rect')
        call this%f_fillRectJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_fillRectJButton)
        call this%f_fillRoundRectJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_fillRoundRectJButton%jm_setText_1('Fill Rnd Rect')
        call this%f_fillRoundRectJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_fillRoundRectJButton)
        call this%f_dottedLineJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_dottedLineJButton%jm_setText_1('Dot Line')
        call this%f_dottedLineJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_dottedLineJButton)
        call this%f_dottedRectButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_dottedRectButton%jm_setText_1('Dot Rect')
        call this%f_dottedRectButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_dottedRectButton)
        call this%f_dottedArcJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_dottedArcJButton%jm_setText_1('Dot Arc')
        call this%f_dottedArcJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_dottedArcJButton)
        call this%f_dottedFillRectJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_dottedFillRectJButton%jm_setText_1('Dot Fill Rect')
        call this%f_dottedFillRectJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_dottedFillRectJButton)
        call this%f_dottedFillArcJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_dottedFillArcJButton%jm_setText_1('Dot Fill Arc')
        call this%f_dottedFillArcJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_dottedFillArcJButton)
        call this%f_dottedFillRountRectJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_dottedFillRountRectJButton%jm_setText_1('Dot Fill Rnd Rect')
        call this%f_dottedFillRountRectJButton%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%jm_add_1(this%f_dottedFillRountRectJButton)
        call this%f_colorJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        jdiscardBoolean = this%f_colorJPanel%jm_add_1(this%f_colorJList)
        call this%jm_add_1(this%f_colorJPanel)
  end subroutine

  recursive subroutine ToolJPanel_jm_dottedFillRountRectJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => ToolFactory_jm_getInstance_0()
        call jtemp1%jm_setSelectedTool_1(this%f_dottedFillRountRectJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_dottedFillArcJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => ToolFactory_jm_getInstance_0()
        call jtemp2%jm_setSelectedTool_1(this%f_dottedFillArcJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_dottedFillRectJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => ToolFactory_jm_getInstance_0()
        call jtemp3%jm_setSelectedTool_1(this%f_dottedFillRectJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_dottedArcJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => ToolFactory_jm_getInstance_0()
        call jtemp4%jm_setSelectedTool_1(this%f_dottedArcJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_dottedRectButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => ToolFactory_jm_getInstance_0()
        call jtemp5%jm_setSelectedTool_1(this%f_dottedRectButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_dottedLineJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => ToolFactory_jm_getInstance_0()
        call jtemp6%jm_setSelectedTool_1(this%f_dottedLineJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_fillRoundRectJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => ToolFactory_jm_getInstance_0()
        call jtemp7%jm_setSelectedTool_1(this%f_fillRoundRectJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_fillRectJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => ToolFactory_jm_getInstance_0()
        call jtemp8%jm_setSelectedTool_1(this%f_fillRectJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_fillArcJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => ToolFactory_jm_getInstance_0()
        call jtemp9%jm_setSelectedTool_1(this%f_fillArcJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_imageJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => ToolFactory_jm_getInstance_0()
        call jtemp10%jm_setSelectedTool_1(this%f_imageJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_roundRectJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => ToolFactory_jm_getInstance_0()
        call jtemp11%jm_setSelectedTool_1(this%f_roundRectJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_charJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 => ToolFactory_jm_getInstance_0()
        call jtemp12%jm_setSelectedTool_1(this%f_charJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_stringJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => ToolFactory_jm_getInstance_0()
        call jtemp13%jm_setSelectedTool_1(this%f_stringJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_arcJButtonMousePressed_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp14 => ToolFactory_jm_getInstance_0()
        call jtemp14%jm_setSelectedTool_1(this%f_arcJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_rectJButtonMouseClicked_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp15 => ToolFactory_jm_getInstance_0()
        call jtemp15%jm_setSelectedTool_1(this%f_rectJButton%jm_getText_0())
  end subroutine

  recursive subroutine ToolJPanel_jm_lineJButtonMouseClicked_1(this, j_evt)
    class(ToolJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(ToolFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => ToolFactory_jm_getInstance_0()
        call jtemp16%jm_setSelectedTool_1(this%f_lineJButton%jm_getText_0())
  end subroutine
end module ToolJPanel_m

function ToolJPanel_jnew_0_jext() result(this)
  use ToolJPanel_m, only: JObject, ToolJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ToolJPanel_jnew_0()
end function

