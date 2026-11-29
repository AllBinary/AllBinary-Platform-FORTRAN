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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module ImageActionScriptOutputData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ImageActionScriptOutputData
  end type

  character(len=:), allocatable, save :: ImageActionScriptOutputData_jcell_NAME
  logical, save :: ImageActionScriptOutputData_jset_NAME = .false.
  character(len=:), allocatable, save :: ImageActionScriptOutputData_jcell_SAVE
  logical, save :: ImageActionScriptOutputData_jset_SAVE = .false.
  character(len=:), allocatable, save :: ImageActionScriptOutputData_jcell_DISPLAY
  logical, save :: ImageActionScriptOutputData_jset_DISPLAY = .false.
  character(len=:), allocatable, save :: ImageActionScriptOutputData_jcell_TYPE
  logical, save :: ImageActionScriptOutputData_jset_TYPE = .false.
  character(len=:), allocatable, save :: ImageActionScriptOutputData_jcell_TYPES
  logical, save :: ImageActionScriptOutputData_jset_TYPES = .false.

contains

  function ImageActionScriptOutputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageActionScriptOutputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageActionScriptOutputData)
      jresult => object
    end select
  end function

  function ImageActionScriptOutputData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ImageActionScriptOutputData_jset_NAME) then
      ImageActionScriptOutputData_jset_NAME = .true.
      ImageActionScriptOutputData_jcell_NAME = 'IMAGE_ACTION_OUTPUT_NAME'
    end if
    jresult = ImageActionScriptOutputData_jcell_NAME
  end function

  subroutine ImageActionScriptOutputData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageActionScriptOutputData_jset_NAME = .true.
    ImageActionScriptOutputData_jcell_NAME = jvalue
  end subroutine

  function ImageActionScriptOutputData_jstatic_SAVE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ImageActionScriptOutputData_jset_SAVE) then
      ImageActionScriptOutputData_jset_SAVE = .true.
      ImageActionScriptOutputData_jcell_SAVE = 'SAVE_IMAGE_ACTION_OUTPUT_NAME'
    end if
    jresult = ImageActionScriptOutputData_jcell_SAVE
  end function

  subroutine ImageActionScriptOutputData_jsetstatic_SAVE(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageActionScriptOutputData_jset_SAVE = .true.
    ImageActionScriptOutputData_jcell_SAVE = jvalue
  end subroutine

  function ImageActionScriptOutputData_jstatic_DISPLAY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ImageActionScriptOutputData_jset_DISPLAY) then
      ImageActionScriptOutputData_jset_DISPLAY = .true.
      ImageActionScriptOutputData_jcell_DISPLAY = 'DISPLAY_IMAGE_ACTION_OUTPUT_NAME'
    end if
    jresult = ImageActionScriptOutputData_jcell_DISPLAY
  end function

  subroutine ImageActionScriptOutputData_jsetstatic_DISPLAY(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageActionScriptOutputData_jset_DISPLAY = .true.
    ImageActionScriptOutputData_jcell_DISPLAY = jvalue
  end subroutine

  function ImageActionScriptOutputData_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ImageActionScriptOutputData_jset_TYPE) then
      ImageActionScriptOutputData_jset_TYPE = .true.
      ImageActionScriptOutputData_jcell_TYPE = 'TYPE_IMAGE_ACTION_OUTPUT_NAME'
    end if
    jresult = ImageActionScriptOutputData_jcell_TYPE
  end function

  subroutine ImageActionScriptOutputData_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageActionScriptOutputData_jset_TYPE = .true.
    ImageActionScriptOutputData_jcell_TYPE = jvalue
  end subroutine

  function ImageActionScriptOutputData_jstatic_TYPES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ImageActionScriptOutputData_jset_TYPES) then
      ImageActionScriptOutputData_jset_TYPES = .true.
      ImageActionScriptOutputData_jcell_TYPES = 'TYPES_IMAGE_ACTION_OUTPUT_NAME'
    end if
    jresult = ImageActionScriptOutputData_jcell_TYPES
  end function

  subroutine ImageActionScriptOutputData_jsetstatic_TYPES(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageActionScriptOutputData_jset_TYPES = .true.
    ImageActionScriptOutputData_jcell_TYPES = jvalue
  end subroutine

  recursive function ImageActionScriptOutputData_jnew_0() result(this)
    class(ImageActionScriptOutputData), pointer :: this
    allocate(this)
    this%jclass = 'ImageActionScriptOutputData'
        continue
  end function
end module ImageActionScriptOutputData_m

