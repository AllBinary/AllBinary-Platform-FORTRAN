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
module CustomLoaderHelperFactory_m
  use JR_m
  use HashMap_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use ServiceClientInformationInterfaceFactory_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: CustomLoaderHelperFactory
  contains
    procedure :: jm_getInstance_2 => CustomLoaderHelperFactory_jm_getInstance_2
    procedure :: jm_getInstance_1 => CustomLoaderHelperFactory_jm_getInstance_1
  end type

  character(len=:), allocatable, save :: CustomLoaderHelperFactory_jcell_CLASSNAME
  logical, save :: CustomLoaderHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: CustomLoaderHelperFactory_jcell_FACTORYNAME
  logical, save :: CustomLoaderHelperFactory_jset_FACTORYNAME = .false.

contains

  function CustomLoaderHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomLoaderHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomLoaderHelperFactory)
      jresult => object
    end select
  end function

  function CustomLoaderHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomLoaderHelperFactory_jset_CLASSNAME) then
      CustomLoaderHelperFactory_jset_CLASSNAME = .true.
      CustomLoaderHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.CustomLoaderHelper'
    end if
    jresult = CustomLoaderHelperFactory_jcell_CLASSNAME
  end function

  subroutine CustomLoaderHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomLoaderHelperFactory_jset_CLASSNAME = .true.
    CustomLoaderHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function CustomLoaderHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomLoaderHelperFactory_jset_FACTORYNAME) then
      CustomLoaderHelperFactory_jset_FACTORYNAME = .true.
      CustomLoaderHelperFactory_jcell_FACTORYNAME = 'CustomLoaderHelperFactory'
    end if
    jresult = CustomLoaderHelperFactory_jcell_FACTORYNAME
  end function

  subroutine CustomLoaderHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomLoaderHelperFactory_jset_FACTORYNAME = .true.
    CustomLoaderHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function CustomLoaderHelperFactory_jnew_0() result(this)
    class(CustomLoaderHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'CustomLoaderHelperFactory'
        continue
  end function

  recursive function CustomLoaderHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(CustomLoaderHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
    class(AbeClientInformationInterface), pointer :: j_abeClientInformation
        j_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        jresult => HelperFactory_jm_getInstance_5(j_abeClientInformation, CustomLoaderHelperFactory_jstatic_FACTORYNAME(), CustomLoaderHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function

  recursive function CustomLoaderHelperFactory_jm_getInstance_1(this, j_abeClientInformation) result(jresult)
    class(CustomLoaderHelperFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_3(j_abeClientInformation, CustomLoaderHelperFactory_jstatic_FACTORYNAME(), CustomLoaderHelperFactory_jstatic_CLASSNAME())
        return
  end function
end module CustomLoaderHelperFactory_m

