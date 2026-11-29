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
! package admin.taghelpers
module AdminConfigurationRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: AdminConfigurationRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => AdminConfigurationRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: AdminConfigurationRequestHelperFactory_jcell_CLASSNAME
  logical, save :: AdminConfigurationRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: AdminConfigurationRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: AdminConfigurationRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function AdminConfigurationRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfigurationRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfigurationRequestHelperFactory)
      jresult => object
    end select
  end function

  function AdminConfigurationRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdminConfigurationRequestHelperFactory_jset_CLASSNAME) then
      AdminConfigurationRequestHelperFactory_jset_CLASSNAME = .true.
      AdminConfigurationRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.AdminConfigurationRequestHelper'
    end if
    jresult = AdminConfigurationRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine AdminConfigurationRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdminConfigurationRequestHelperFactory_jset_CLASSNAME = .true.
    AdminConfigurationRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function AdminConfigurationRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdminConfigurationRequestHelperFactory_jset_FACTORYNAME) then
      AdminConfigurationRequestHelperFactory_jset_FACTORYNAME = .true.
      AdminConfigurationRequestHelperFactory_jcell_FACTORYNAME = 'AdminConfigurationRequestHelperFactory'
    end if
    jresult = AdminConfigurationRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine AdminConfigurationRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdminConfigurationRequestHelperFactory_jset_FACTORYNAME = .true.
    AdminConfigurationRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function AdminConfigurationRequestHelperFactory_jnew_0() result(this)
    class(AdminConfigurationRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdminConfigurationRequestHelperFactory'
        continue
  end function

  recursive function AdminConfigurationRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(AdminConfigurationRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(AdminConfigurationRequestHelperFactory_jstatic_FACTORYNAME(), AdminConfigurationRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module AdminConfigurationRequestHelperFactory_m

