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
module HtmlPasswordInput_m
  use JR_m
  use Integer_m
  use HtmlLengthInput_m
  use HtmlInputData_m
  implicit none

  type, extends(HtmlLengthInput) :: HtmlPasswordInput
  end type


contains

  function HtmlPasswordInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlPasswordInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlPasswordInput)
      jresult => object
    end select
  end function

  recursive function HtmlPasswordInput_jnew_4(j_before, j_name, j_value, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_value
    character(len=*), intent(in) :: j_after
    class(HtmlPasswordInput), pointer :: this
    class(HtmlInputData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HtmlPasswordInput'
        jtemp1 => HtmlInputData_jm_getInstance_0()
        continue ! super()
        call this%jm_setSize_1(32)
        call this%jm_setMaxLength_1(128)
  end function
end module HtmlPasswordInput_m

function HtmlPasswordInput_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlPasswordInput_m, only: JObject, HtmlPasswordInput_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlPasswordInput_jnew_4(p1, p2, p3, p4)
end function

