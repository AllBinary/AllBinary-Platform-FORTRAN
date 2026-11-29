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
! package org.allbinary.graphics.j2me.workarea.color
module ColorChooser_m
  use JR_m
  use BorderLayout_m
  implicit none

  type, extends(JPanel) :: ColorChooser
    class(JColorChooser), pointer :: f_jColorChooser1 => null()
  contains
    procedure :: jm_initComponents_0 => ColorChooser_jm_initComponents_0
  end type


contains

  function ColorChooser_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorChooser), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorChooser)
      jresult => object
    end select
  end function

  recursive function ColorChooser_jnew_0() result(this)
    class(ColorChooser), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ColorChooser'
    
        call this%jm_initComponents_0()
  end function

  recursive subroutine ColorChooser_jm_initComponents_0(this)
    class(ColorChooser), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jColorChooser1 => JColorChooser_jnew_0()
        call this%jm_setLayout_1(BorderLayout_jnew_0())
        call this%jm_add_2(this%f_jColorChooser1, BorderLayout_jstatic_CENTER())
  end subroutine
end module ColorChooser_m

function ColorChooser_jnew_0_jext() result(this)
  use ColorChooser_m, only: JObject, ColorChooser_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ColorChooser_jnew_0()
end function

