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
! package org.allbinary.init
module NoLicense_m
  use JR_m
  use Globals_m
  use ClassLoader_m
  implicit none

  type, extends(JObject) :: NoLicense
  end type


contains

  function NoLicense_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoLicense), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoLicense)
      jresult => object
    end select
  end function

  recursive function NoLicense_jnew_0() result(this)
    class(NoLicense), pointer :: this
    allocate(this)
    this%jclass = 'NoLicense'
        continue
  end function

  recursive subroutine NoLicense_jm_init_2(j_classLoader, j_pathString)
    class(ClassLoader), target, optional :: j_classLoader
    character(len=*), intent(in) :: j_pathString
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call Globals_jm_init_2(j_classLoader, j_pathString)
  end subroutine
end module NoLicense_m

