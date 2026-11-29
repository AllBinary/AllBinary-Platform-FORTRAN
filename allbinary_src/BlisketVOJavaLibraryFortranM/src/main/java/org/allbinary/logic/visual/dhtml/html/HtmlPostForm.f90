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
! package org.allbinary.logic.visual.dhtml.html
module HtmlPostForm_m
  use JR_m
  use HtmlForm_m
  implicit none

  type, extends(HtmlForm) :: HtmlPostForm
  end type


contains

  function HtmlPostForm_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlPostForm), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlPostForm)
      jresult => object
    end select
  end function

  recursive function HtmlPostForm_jnew_1(j_action) result(this)
    character(len=*), intent(in) :: j_action
    class(HtmlPostForm), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HtmlPostForm'
        continue ! super()
        call this%jm_setPost_0()
  end function
end module HtmlPostForm_m

function HtmlPostForm_jnew_1_jext(p1) result(this)
  use HtmlPostForm_m, only: JObject, HtmlPostForm_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => HtmlPostForm_jnew_1(p1)
end function

