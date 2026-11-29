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
module HtmlInputData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlInputData
    character(len=:), allocatable :: f_TEXT
    character(len=:), allocatable :: f_RADIO
    character(len=:), allocatable :: f_CHECKBOX
    character(len=:), allocatable :: f_HIDDEN
    character(len=:), allocatable :: f_IMAGE
    character(len=:), allocatable :: f_PASSWORD
    character(len=:), allocatable :: f_RESET
    character(len=:), allocatable :: f_SUBMIT
    type(JString), allocatable :: f_TYPES(:)
  end type

  class(HtmlInputData), pointer, save :: HtmlInputData_jcell_instance => null()
  logical, save :: HtmlInputData_jset_instance = .false.

contains

  function HtmlInputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlInputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlInputData)
      jresult => object
    end select
  end function

  function HtmlInputData_jstatic_instance() result(jresult)
    class(HtmlInputData), pointer :: jresult
    if (.not. HtmlInputData_jset_instance) then
      HtmlInputData_jset_instance = .true.
      HtmlInputData_jcell_instance => HtmlInputData_jnew_0()
    end if
    jresult => HtmlInputData_jcell_instance
  end function

  subroutine HtmlInputData_jsetstatic_instance(jvalue)
    class(HtmlInputData), target, optional :: jvalue
    HtmlInputData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlInputData_jcell_instance => jvalue
    else
      HtmlInputData_jcell_instance => null()
    end if
  end subroutine

  function HtmlInputData_jnew_0() result(this)
    class(HtmlInputData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlInputData'
    this%f_TEXT = ''
    this%f_RADIO = ''
    this%f_CHECKBOX = ''
    this%f_HIDDEN = ''
    this%f_IMAGE = ''
    this%f_PASSWORD = ''
    this%f_RESET = ''
    this%f_SUBMIT = ''
    this%f_TEXT = 'text'
    this%f_RADIO = 'radio'
    this%f_CHECKBOX = 'checkbox'
    this%f_HIDDEN = 'hidden'
    this%f_IMAGE = 'image'
    this%f_PASSWORD = 'password'
    this%f_RESET = 'reset'
    this%f_SUBMIT = 'submit'
    this%f_TYPES = [JString :: JString(this%f_TEXT), JString(this%f_RADIO), JString(this%f_CHECKBOX), JString(this%f_HIDDEN), JString(this%f_IMAGE), JString(this%f_PASSWORD), JString(this%f_RADIO), JString(this%f_RESET), JString(this%f_SUBMIT)]
  end function

  recursive function HtmlInputData_jm_getInstance_0() result(jresult)
    class(HtmlInputData), pointer :: jresult
        jresult => HtmlInputData_jstatic_instance()
        return
  end function
end module HtmlInputData_m

