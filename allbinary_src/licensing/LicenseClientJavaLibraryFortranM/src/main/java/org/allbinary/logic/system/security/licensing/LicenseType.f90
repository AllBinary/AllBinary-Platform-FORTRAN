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
! package org.allbinary.logic.system.security.licensing
module LicenseType_m
  use JR_m
  implicit none

  type, extends(JObject) :: LicenseType
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_setName_1 => LicenseType_jm_setName_1
    procedure :: jm_getName_0 => LicenseType_jm_getName_0
  end type


contains

  function LicenseType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicenseType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicenseType)
      jresult => object
    end select
  end function

  recursive function LicenseType_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(LicenseType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LicenseType'
    this%f_name = ''
    
        call this%jm_setName_1(j_name)
  end function

  recursive subroutine LicenseType_jm_setName_1(this, j_name)
    class(LicenseType), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function LicenseType_jm_getName_0(this) result(jresult)
    class(LicenseType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module LicenseType_m

