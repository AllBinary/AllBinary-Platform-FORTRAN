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
! package org.allbinary.business.user.modules.admin.configuration
module AdminConfigurationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdminConfigurationData
  end type

  character(len=:), allocatable, save :: AdminConfigurationData_jcell_CONTEXTNAME
  logical, save :: AdminConfigurationData_jset_CONTEXTNAME = .false.

contains

  function AdminConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfigurationData)
      jresult => object
    end select
  end function

  function AdminConfigurationData_jstatic_CONTEXTNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdminConfigurationData_jset_CONTEXTNAME) then
      AdminConfigurationData_jset_CONTEXTNAME = .true.
      AdminConfigurationData_jcell_CONTEXTNAME = 'Admin'
    end if
    jresult = AdminConfigurationData_jcell_CONTEXTNAME
  end function

  subroutine AdminConfigurationData_jsetstatic_CONTEXTNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdminConfigurationData_jset_CONTEXTNAME = .true.
    AdminConfigurationData_jcell_CONTEXTNAME = jvalue
  end subroutine

  function AdminConfigurationData_jnew_0() result(this)
    class(AdminConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'AdminConfigurationData'
  end function
end module AdminConfigurationData_m

