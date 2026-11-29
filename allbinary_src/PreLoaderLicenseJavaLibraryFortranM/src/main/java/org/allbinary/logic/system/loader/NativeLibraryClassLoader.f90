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
module NativeLibraryClassLoader_m
  use JR_m
  use ClassLoader_m
  implicit none

  type, extends(ClassLoader) :: NativeLibraryClassLoader
    character(len=:), allocatable :: f_message
  end type


contains

  function NativeLibraryClassLoader_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NativeLibraryClassLoader), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NativeLibraryClassLoader)
      jresult => object
    end select
  end function

  recursive function NativeLibraryClassLoader_jnew_1(j_parent) result(this)
    class(ClassLoader), target, optional :: j_parent
    class(NativeLibraryClassLoader), pointer :: this
    allocate(this)
    this%jclass = 'NativeLibraryClassLoader'
    this%f_message = ''
    this%f_message = 'This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries'
        continue ! super()
  end function
end module NativeLibraryClassLoader_m

