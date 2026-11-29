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
! package org.allbinary.logic.system.loader
module SecuredNativeLibraryInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: SecuredNativeLibraryInterface
  contains
    procedure :: jm_load_0 => SecuredNativeLibraryInterface_jm_load_0
    procedure :: jm_unload_0 => SecuredNativeLibraryInterface_jm_unload_0
    procedure :: jm_unlock_1 => SecuredNativeLibraryInterface_jm_unlock_1
    procedure :: jm_getLibraryName_0 => SecuredNativeLibraryInterface_jm_getLibraryName_0
    procedure :: jm_getName_0 => SecuredNativeLibraryInterface_jm_getName_0
  end type


contains

  function SecuredNativeLibraryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SecuredNativeLibraryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SecuredNativeLibraryInterface)
      jresult => object
    end select
  end function

  function SecuredNativeLibraryInterface_jnew_0() result(this)
    class(SecuredNativeLibraryInterface), pointer :: this
    allocate(this)
    this%jclass = 'SecuredNativeLibraryInterface'
  end function

  recursive subroutine SecuredNativeLibraryInterface_jm_load_0(this)
    class(SecuredNativeLibraryInterface), target :: this
    error stop 'AbstractMethodError: SecuredNativeLibraryInterface.load'
  end subroutine

  recursive subroutine SecuredNativeLibraryInterface_jm_unload_0(this)
    class(SecuredNativeLibraryInterface), target :: this
    error stop 'AbstractMethodError: SecuredNativeLibraryInterface.unload'
  end subroutine

  recursive function SecuredNativeLibraryInterface_jm_unlock_1(this, j_key) result(jresult)
    class(SecuredNativeLibraryInterface), target :: this
    character(len=*), intent(in) :: j_key
    logical :: jresult
    error stop 'AbstractMethodError: SecuredNativeLibraryInterface.unlock'
  end function

  recursive function SecuredNativeLibraryInterface_jm_getLibraryName_0(this) result(jresult)
    class(SecuredNativeLibraryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: SecuredNativeLibraryInterface.getLibraryName'
  end function

  recursive function SecuredNativeLibraryInterface_jm_getName_0(this) result(jresult)
    class(SecuredNativeLibraryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: SecuredNativeLibraryInterface.getName'
  end function
end module SecuredNativeLibraryInterface_m

