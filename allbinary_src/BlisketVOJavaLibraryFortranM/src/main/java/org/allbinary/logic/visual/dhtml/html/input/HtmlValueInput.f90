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
module HtmlValueInput_m
  use JR_m
  use StringUtil_m
  use HtmlInput_m
  implicit none

  type, extends(HtmlInput) :: HtmlValueInput
    character(len=:), allocatable :: f_value_u0
    character(len=:), allocatable :: f_VALUE_u5
  end type


contains

  function HtmlValueInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlValueInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlValueInput)
      jresult => object
    end select
  end function

  recursive function HtmlValueInput_jnew_5(j_before, j_type, j_name, j_value, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_type
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_value
    character(len=*), intent(in) :: j_after
    class(HtmlValueInput), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HtmlValueInput'
    this%f_value_u0 = ''
    this%f_VALUE_u5 = ''
    
    this%f_VALUE_u5 = 'VALUE'
        continue ! super()
        j_stringUtil => StringUtil_jm_getInstance_0()
        this%f_value_u0 = j_stringUtil%f_EMPTY_STRING
        call this%jm_addAttribute_2(this%f_VALUE_u5, j_value)
  end function
end module HtmlValueInput_m

function HtmlValueInput_jnew_5_jext(p1, p2, p3, p4, p5) result(this)
  use HtmlValueInput_m, only: JObject, HtmlValueInput_jnew_5
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
      character(len=*), intent(in) :: p5
  class(JObject), pointer :: this
  this => HtmlValueInput_jnew_5(p1, p2, p3, p4, p5)
end function

