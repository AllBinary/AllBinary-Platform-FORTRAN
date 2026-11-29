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
module ImageActionScriptOutputInterface_m
  use JR_m
  use ProfileActionScriptOutputInterface_m
  use ImageTypes_m
  implicit none

  type, extends(ProfileActionScriptOutputInterface) :: ImageActionScriptOutputInterface
  contains
    procedure :: jm_getImageTypes_0 => ImageActionScriptOutputInterface_jm_getImageTypes_0
    procedure :: jm_setImageTypes_1 => ImageActionScriptOutputInterface_jm_setImageTypes_1
    procedure :: jm_isSaved_0 => ImageActionScriptOutputInterface_jm_isSaved_0
    procedure :: jm_setSaved_1 => ImageActionScriptOutputInterface_jm_setSaved_1
    procedure :: jm_isDisplay_0 => ImageActionScriptOutputInterface_jm_isDisplay_0
    procedure :: jm_setDisplay_1 => ImageActionScriptOutputInterface_jm_setDisplay_1
    procedure :: jm_log_0 => ImageActionScriptOutputInterface_jm_log_0
  end type


contains

  function ImageActionScriptOutputInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageActionScriptOutputInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageActionScriptOutputInterface)
      jresult => object
    end select
  end function

  function ImageActionScriptOutputInterface_jnew_0() result(this)
    class(ImageActionScriptOutputInterface), pointer :: this
    allocate(this)
    this%jclass = 'ImageActionScriptOutputInterface'
  end function

  recursive function ImageActionScriptOutputInterface_jm_getImageTypes_0(this) result(jresult)
    class(ImageActionScriptOutputInterface), target :: this
    class(ImageTypes), pointer :: jresult
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.getImageTypes'
  end function

  recursive subroutine ImageActionScriptOutputInterface_jm_setImageTypes_1(this, j_imageTypes)
    class(ImageActionScriptOutputInterface), target :: this
    class(ImageTypes), target, optional :: j_imageTypes
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.setImageTypes'
  end subroutine

  recursive function ImageActionScriptOutputInterface_jm_isSaved_0(this) result(jresult)
    class(ImageActionScriptOutputInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.isSaved'
  end function

  recursive subroutine ImageActionScriptOutputInterface_jm_setSaved_1(this, j_saved)
    class(ImageActionScriptOutputInterface), target :: this
    logical, value :: j_saved
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.setSaved'
  end subroutine

  recursive function ImageActionScriptOutputInterface_jm_isDisplay_0(this) result(jresult)
    class(ImageActionScriptOutputInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.isDisplay'
  end function

  recursive subroutine ImageActionScriptOutputInterface_jm_setDisplay_1(this, j_display)
    class(ImageActionScriptOutputInterface), target :: this
    logical, value :: j_display
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.setDisplay'
  end subroutine

  recursive subroutine ImageActionScriptOutputInterface_jm_log_0(this)
    class(ImageActionScriptOutputInterface), target :: this
    error stop 'AbstractMethodError: ImageActionScriptOutputInterface.log'
  end subroutine
end module ImageActionScriptOutputInterface_m

