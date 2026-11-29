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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module KeyboardActionScriptInputInterface_m
  use JR_m
  use Integer_m
  use ProfileActionScriptInputInterface_m
  implicit none

  type, extends(ProfileActionScriptInputInterface) :: KeyboardActionScriptInputInterface
  contains
    procedure :: jm_getDelayBetweenKeys_0 => KeyboardActionScriptInputInterface_jm_getDelayBetweenKeys_0
    procedure :: jm_getKeyArray_0 => KeyboardActionScriptInputInterface_jm_getKeyArray_0
    procedure :: jm_isPress_0 => KeyboardActionScriptInputInterface_jm_isPress_0
    procedure :: jm_isRelease_0 => KeyboardActionScriptInputInterface_jm_isRelease_0
    procedure :: jm_isNormal_0 => KeyboardActionScriptInputInterface_jm_isNormal_0
    procedure :: jm_setPress_1 => KeyboardActionScriptInputInterface_jm_setPress_1
    procedure :: jm_setRelease_1 => KeyboardActionScriptInputInterface_jm_setRelease_1
    procedure :: jm_setNormal_0 => KeyboardActionScriptInputInterface_jm_setNormal_0
    procedure :: jm_getText_0 => KeyboardActionScriptInputInterface_jm_getText_0
    procedure :: jm_setText_1 => KeyboardActionScriptInputInterface_jm_setText_1
    procedure :: jm_log_0 => KeyboardActionScriptInputInterface_jm_log_0
  end type


contains

  function KeyboardActionScriptInputInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyboardActionScriptInputInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyboardActionScriptInputInterface)
      jresult => object
    end select
  end function

  function KeyboardActionScriptInputInterface_jnew_0() result(this)
    class(KeyboardActionScriptInputInterface), pointer :: this
    allocate(this)
    this%jclass = 'KeyboardActionScriptInputInterface'
  end function

  recursive function KeyboardActionScriptInputInterface_jm_getDelayBetweenKeys_0(this) result(jresult)
    class(KeyboardActionScriptInputInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.getDelayBetweenKeys'
  end function

  recursive function KeyboardActionScriptInputInterface_jm_getKeyArray_0(this) result(jresult)
    class(KeyboardActionScriptInputInterface), target :: this
    integer(4), allocatable :: jresult(:)
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.getKeyArray'
  end function

  recursive function KeyboardActionScriptInputInterface_jm_isPress_0(this) result(jresult)
    class(KeyboardActionScriptInputInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.isPress'
  end function

  recursive function KeyboardActionScriptInputInterface_jm_isRelease_0(this) result(jresult)
    class(KeyboardActionScriptInputInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.isRelease'
  end function

  recursive function KeyboardActionScriptInputInterface_jm_isNormal_0(this) result(jresult)
    class(KeyboardActionScriptInputInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.isNormal'
  end function

  recursive subroutine KeyboardActionScriptInputInterface_jm_setPress_1(this, j_press)
    class(KeyboardActionScriptInputInterface), target :: this
    logical, value :: j_press
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.setPress'
  end subroutine

  recursive subroutine KeyboardActionScriptInputInterface_jm_setRelease_1(this, j_release)
    class(KeyboardActionScriptInputInterface), target :: this
    logical, value :: j_release
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.setRelease'
  end subroutine

  recursive subroutine KeyboardActionScriptInputInterface_jm_setNormal_0(this)
    class(KeyboardActionScriptInputInterface), target :: this
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.setNormal'
  end subroutine

  recursive function KeyboardActionScriptInputInterface_jm_getText_0(this) result(jresult)
    class(KeyboardActionScriptInputInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.getText'
  end function

  recursive subroutine KeyboardActionScriptInputInterface_jm_setText_1(this, j_text)
    class(KeyboardActionScriptInputInterface), target :: this
    character(len=*), intent(in) :: j_text
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.setText'
  end subroutine

  recursive subroutine KeyboardActionScriptInputInterface_jm_log_0(this)
    class(KeyboardActionScriptInputInterface), target :: this
    error stop 'AbstractMethodError: KeyboardActionScriptInputInterface.log'
  end subroutine
end module KeyboardActionScriptInputInterface_m

