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
! package org.allbinary.graphics.j2me.workarea.properties
module PropertiesJPanel_m
  use JR_m
  use Font_m
  use GridLayout_m
  implicit none

  type, extends(JPanel) :: PropertiesJPanel
    class(JButton), pointer :: f_rotateJButton => null()
    class(JButton), pointer :: f_copyVerticalJButton => null()
    class(JButton), pointer :: f_leftJButton => null()
    class(JPanel), pointer :: f_rotateJPanel => null()
    class(JTextField), pointer :: f_angleJTextField => null()
    class(JPanel), pointer :: f_workAreaPropertiesJPanel => null()
    class(JPanel), pointer :: f_modifierJPanel => null()
    class(JButton), pointer :: f_upJButton => null()
    class(JPanel), pointer :: f_jPanel8 => null()
    class(JButton), pointer :: f_downJButton => null()
    class(JPanel), pointer :: f_jPanel7 => null()
    class(JButton), pointer :: f_rightJButton => null()
    class(JButton), pointer :: f_copyHorizontalJButton => null()
  contains
    procedure :: jm_set_1 => PropertiesJPanel_jm_set_1
    procedure :: jm_initComponents_0 => PropertiesJPanel_jm_initComponents_0
  end type


contains

  function PropertiesJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PropertiesJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PropertiesJPanel)
      jresult => object
    end select
  end function

  recursive function PropertiesJPanel_jnew_0() result(this)
    class(PropertiesJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PropertiesJPanel'
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
  end function

  recursive subroutine PropertiesJPanel_jm_set_1(this, j_panel)
    class(PropertiesJPanel), target :: this
    class(JPanel), target, optional :: j_panel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_workAreaPropertiesJPanel%jm_add_1(j_panel)
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine PropertiesJPanel_jm_initComponents_0(this)
    class(PropertiesJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_workAreaPropertiesJPanel => JPanel_jnew_0()
        this%f_modifierJPanel => JPanel_jnew_0()
        this%f_copyVerticalJButton => JButton_jnew_0()
        this%f_copyHorizontalJButton => JButton_jnew_0()
        this%f_rotateJPanel => JPanel_jnew_0()
        this%f_rotateJButton => JButton_jnew_0()
        this%f_angleJTextField => JTextField_jnew_0()
        this%f_jPanel7 => JPanel_jnew_0()
        this%f_upJButton => JButton_jnew_0()
        this%f_downJButton => JButton_jnew_0()
        this%f_jPanel8 => JPanel_jnew_0()
        this%f_leftJButton => JButton_jnew_0()
        this%f_rightJButton => JButton_jnew_0()
        call this%jm_setLayout_1(GridLayout_jnew_2(2, 1))
        call this%f_workAreaPropertiesJPanel%jm_setLayout_1(GridLayout_jnew_0())
        call this%jm_add_1(this%f_workAreaPropertiesJPanel)
        call this%f_modifierJPanel%jm_setLayout_1(GridLayout_jnew_2(6, 0))
        call this%f_copyVerticalJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_copyVerticalJButton%jm_setText_1('Copy Vertical')
        jdiscardBoolean = this%f_modifierJPanel%jm_add_1(this%f_copyVerticalJButton)
        call this%f_copyHorizontalJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_copyHorizontalJButton%jm_setText_1('Copy Horizontal')
        jdiscardBoolean = this%f_modifierJPanel%jm_add_1(this%f_copyHorizontalJButton)
        call this%f_rotateJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 2))
        call this%f_rotateJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_rotateJButton%jm_setText_1('Rotate')
        jdiscardBoolean = this%f_rotateJPanel%jm_add_1(this%f_rotateJButton)
        call this%f_angleJTextField%jm_setText_1('Angle')
        jdiscardBoolean = this%f_rotateJPanel%jm_add_1(this%f_angleJTextField)
        jdiscardBoolean = this%f_modifierJPanel%jm_add_1(this%f_rotateJPanel)
        call this%f_jPanel7%jm_setLayout_1(GridLayout_jnew_2(1, 2))
        call this%f_upJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_upJButton%jm_setText_1('Up')
        jdiscardBoolean = this%f_jPanel7%jm_add_1(this%f_upJButton)
        call this%f_downJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_downJButton%jm_setText_1('Down')
        jdiscardBoolean = this%f_jPanel7%jm_add_1(this%f_downJButton)
        jdiscardBoolean = this%f_modifierJPanel%jm_add_1(this%f_jPanel7)
        call this%f_jPanel8%jm_setLayout_1(GridLayout_jnew_2(1, 2))
        call this%f_leftJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_leftJButton%jm_setText_1('Left')
        jdiscardBoolean = this%f_jPanel8%jm_add_1(this%f_leftJButton)
        call this%f_rightJButton%jm_setFont_1(Font_jnew_3('Dialog', 0, 10))
        call this%f_rightJButton%jm_setText_1('Right')
        jdiscardBoolean = this%f_jPanel8%jm_add_1(this%f_rightJButton)
        jdiscardBoolean = this%f_modifierJPanel%jm_add_1(this%f_jPanel8)
        call this%jm_add_1(this%f_modifierJPanel)
  end subroutine
end module PropertiesJPanel_m

function PropertiesJPanel_jnew_0_jext() result(this)
  use PropertiesJPanel_m, only: JObject, PropertiesJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PropertiesJPanel_jnew_0()
end function

