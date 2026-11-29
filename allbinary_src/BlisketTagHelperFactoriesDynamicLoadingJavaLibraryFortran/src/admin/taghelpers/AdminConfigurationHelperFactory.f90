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
module AdminConfigurationHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: AdminConfigurationHelperFactory
  contains
    procedure :: jm_getInstance_2 => AdminConfigurationHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: AdminConfigurationHelperFactory_jcell_CLASSNAME
  logical, save :: AdminConfigurationHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: AdminConfigurationHelperFactory_jcell_FACTORYNAME
  logical, save :: AdminConfigurationHelperFactory_jset_FACTORYNAME = .false.

contains

  function AdminConfigurationHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfigurationHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfigurationHelperFactory)
      jresult => object
    end select
  end function

  function AdminConfigurationHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdminConfigurationHelperFactory_jset_CLASSNAME) then
      AdminConfigurationHelperFactory_jset_CLASSNAME = .true.
      AdminConfigurationHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.AdminConfigurationHelper'
    end if
    jresult = AdminConfigurationHelperFactory_jcell_CLASSNAME
  end function

  subroutine AdminConfigurationHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdminConfigurationHelperFactory_jset_CLASSNAME = .true.
    AdminConfigurationHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function AdminConfigurationHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdminConfigurationHelperFactory_jset_FACTORYNAME) then
      AdminConfigurationHelperFactory_jset_FACTORYNAME = .true.
      AdminConfigurationHelperFactory_jcell_FACTORYNAME = 'AdminConfigurationHelperFactory'
    end if
    jresult = AdminConfigurationHelperFactory_jcell_FACTORYNAME
  end function

  subroutine AdminConfigurationHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdminConfigurationHelperFactory_jset_FACTORYNAME = .true.
    AdminConfigurationHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function AdminConfigurationHelperFactory_jnew_0() result(this)
    class(AdminConfigurationHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdminConfigurationHelperFactory'
        continue
  end function

  recursive function AdminConfigurationHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(AdminConfigurationHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(AdminConfigurationHelperFactory_jstatic_FACTORYNAME(), AdminConfigurationHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module AdminConfigurationHelperFactory_m

