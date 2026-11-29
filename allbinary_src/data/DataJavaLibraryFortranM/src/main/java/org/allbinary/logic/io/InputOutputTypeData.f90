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
! package org.allbinary.logic.io
module InputOutputTypeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: InputOutputTypeData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_FILE
    character(len=:), allocatable :: f_RESPONSE
    character(len=:), allocatable :: f_DB
    character(len=:), allocatable :: f_JSP
    character(len=:), allocatable :: f_JSP_FRAGMENT
    character(len=:), allocatable :: f_PHP
    character(len=:), allocatable :: f_ASP
    character(len=:), allocatable :: f_PL
    character(len=:), allocatable :: f_DEFAULT
    character(len=:), allocatable :: f_DEFAULT_FRAGMENT
  end type

  class(InputOutputTypeData), pointer, save :: InputOutputTypeData_jcell_instance => null()
  logical, save :: InputOutputTypeData_jset_instance = .false.

contains

  function InputOutputTypeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputOutputTypeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputOutputTypeData)
      jresult => object
    end select
  end function

  function InputOutputTypeData_jstatic_instance() result(jresult)
    class(InputOutputTypeData), pointer :: jresult
    if (.not. InputOutputTypeData_jset_instance) then
      InputOutputTypeData_jset_instance = .true.
      InputOutputTypeData_jcell_instance => InputOutputTypeData_jnew_0()
    end if
    jresult => InputOutputTypeData_jcell_instance
  end function

  subroutine InputOutputTypeData_jsetstatic_instance(jvalue)
    class(InputOutputTypeData), target, optional :: jvalue
    InputOutputTypeData_jset_instance = .true.
    if (present(jvalue)) then
      InputOutputTypeData_jcell_instance => jvalue
    else
      InputOutputTypeData_jcell_instance => null()
    end if
  end subroutine

  recursive function InputOutputTypeData_jnew_0() result(this)
    class(InputOutputTypeData), pointer :: this
    allocate(this)
    this%jclass = 'InputOutputTypeData'
    this%f_NAME = ''
    this%f_FILE = ''
    this%f_RESPONSE = ''
    this%f_DB = ''
    this%f_JSP = ''
    this%f_JSP_FRAGMENT = ''
    this%f_PHP = ''
    this%f_ASP = ''
    this%f_PL = ''
    this%f_DEFAULT = ''
    this%f_DEFAULT_FRAGMENT = ''
    this%f_NAME = 'INPUT_OUTPUT_TYPE_NAME'
    this%f_FILE = 'INPUT_OUTPUT_TYPE_FILE'
    this%f_RESPONSE = 'INPUT_OUTPUT_TYPE_RESPONSE'
    this%f_DB = 'INPUT_OUTPUT_TYPE_DB'
    this%f_JSP = 'jsp'
    this%f_JSP_FRAGMENT = 'jspf'
    this%f_PHP = 'php'
    this%f_ASP = 'asp'
    this%f_PL = 'pl'
    this%f_DEFAULT = this%f_JSP
    this%f_DEFAULT_FRAGMENT = this%f_JSP_FRAGMENT
        continue
  end function

  recursive function InputOutputTypeData_jm_getInstance_0() result(jresult)
    class(InputOutputTypeData), pointer :: jresult
        jresult => InputOutputTypeData_jstatic_instance()
        return
  end function
end module InputOutputTypeData_m

