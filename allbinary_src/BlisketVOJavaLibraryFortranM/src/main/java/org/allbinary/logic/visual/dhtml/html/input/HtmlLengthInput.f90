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
module HtmlLengthInput_m
  use JR_m
  use Integer_m
  use HtmlValueInput_m
  implicit none

  type, extends(HtmlValueInput) :: HtmlLengthInput
    character(len=:), allocatable :: f_MAXLENGTH
    character(len=:), allocatable :: f_SIZE_u4
    character(len=:), allocatable :: f_length
    character(len=:), allocatable :: f_size_u0
  contains
    procedure :: jm_setMaxLength_1 => HtmlLengthInput_jm_setMaxLength_1
    procedure :: jm_setSize_1 => HtmlLengthInput_jm_setSize_1
  end type


contains

  function HtmlLengthInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlLengthInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlLengthInput)
      jresult => object
    end select
  end function

  recursive function HtmlLengthInput_jnew_5(j_before, j_type, j_name, j_value, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_type
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_value
    character(len=*), intent(in) :: j_after
    class(HtmlLengthInput), pointer :: this
    allocate(this)
    this%jclass = 'HtmlLengthInput'
    this%f_MAXLENGTH = ''
    this%f_SIZE_u4 = ''
    this%f_length = ''
    this%f_size_u0 = ''
    this%f_MAXLENGTH = 'MAXLENGTH'
    this%f_SIZE_u4 = 'SIZE'
    
    
        continue ! super()
  end function

  recursive subroutine HtmlLengthInput_jm_setMaxLength_1(this, j_length)
    class(HtmlLengthInput), target :: this
    integer(4), value :: j_length
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        size(this, 1) = JR_toString(j_length)
        call this%jm_addAttribute_2(this%f_MAXLENGTH, size(this, 1))
  end subroutine

  recursive subroutine HtmlLengthInput_jm_setSize_1(this, j_size)
    class(HtmlLengthInput), target :: this
    integer(4), value :: j_size
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_size_u0 = JR_toString(j_size)
        call this%jm_addAttribute_2(this%f_MAXLENGTH, this%f_size_u0)
  end subroutine
end module HtmlLengthInput_m

function HtmlLengthInput_jnew_5_jext(p1, p2, p3, p4, p5) result(this)
  use HtmlLengthInput_m, only: JObject, HtmlLengthInput_jnew_5
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
      character(len=*), intent(in) :: p5
  class(JObject), pointer :: this
  this => HtmlLengthInput_jnew_5(p1, p2, p3, p4, p5)
end function

