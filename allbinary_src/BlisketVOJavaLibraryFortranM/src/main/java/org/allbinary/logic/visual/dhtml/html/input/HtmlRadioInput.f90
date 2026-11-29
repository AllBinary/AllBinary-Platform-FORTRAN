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
! package org.allbinary.logic.visual.dhtml.html.input
module HtmlRadioInput_m
  use JR_m
  use BooleanFactory_m
  use HtmlValueInput_m
  use HtmlInputData_m
  implicit none

  type, extends(HtmlValueInput) :: HtmlRadioInput
    character(len=:), allocatable :: f_CHECKED
  contains
    procedure :: jm_setSelected_0 => HtmlRadioInput_jm_setSelected_0
  end type


contains

  function HtmlRadioInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlRadioInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlRadioInput)
      jresult => object
    end select
  end function

  recursive function HtmlRadioInput_jnew_4(j_before, j_name, j_value, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_value
    character(len=*), intent(in) :: j_after
    class(HtmlRadioInput), pointer :: this
    class(HtmlInputData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'HtmlRadioInput'
    this%f_CHECKED = ''
    this%f_CHECKED = 'checked'
        jtemp1 => HtmlInputData_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine HtmlRadioInput_jm_setSelected_0(this)
    class(HtmlRadioInput), target :: this
    class(BooleanFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => BooleanFactory_jm_getInstance_0()
        call this%HtmlValueInput%jm_addAttribute_2(this%f_CHECKED, jtemp2%f_TRUE_STRING)
  end subroutine
end module HtmlRadioInput_m

function HtmlRadioInput_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlRadioInput_m, only: JObject, HtmlRadioInput_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlRadioInput_jnew_4(p1, p2, p3, p4)
end function

