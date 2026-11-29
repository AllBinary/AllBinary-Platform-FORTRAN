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
module HtmlSubmitInput_m
  use JR_m
  use HtmlValueInput_m
  use HtmlInputData_m
  implicit none

  type, extends(HtmlValueInput) :: HtmlSubmitInput
  end type


contains

  function HtmlSubmitInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlSubmitInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlSubmitInput)
      jresult => object
    end select
  end function

  recursive function HtmlSubmitInput_jnew_4(j_before, j_name, j_value, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_value
    character(len=*), intent(in) :: j_after
    class(HtmlSubmitInput), pointer :: this
    class(HtmlInputData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'HtmlSubmitInput'
        jtemp1 => HtmlInputData_jm_getInstance_0()
        continue ! super()
  end function
end module HtmlSubmitInput_m

function HtmlSubmitInput_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlSubmitInput_m, only: JObject, HtmlSubmitInput_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlSubmitInput_jnew_4(p1, p2, p3, p4)
end function

