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
! package taghelpers
module StoreTagWorkFlowHelperFactory_m
  use JR_m
  use HashMap_m
  use HelperFactory_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: StoreTagWorkFlowHelperFactory
  contains
    procedure :: jm_getInstance_2 => StoreTagWorkFlowHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: StoreTagWorkFlowHelperFactory_jcell_CLASSNAME
  logical, save :: StoreTagWorkFlowHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: StoreTagWorkFlowHelperFactory_jcell_FACTORYNAME
  logical, save :: StoreTagWorkFlowHelperFactory_jset_FACTORYNAME = .false.

contains

  function StoreTagWorkFlowHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreTagWorkFlowHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreTagWorkFlowHelperFactory)
      jresult => object
    end select
  end function

  function StoreTagWorkFlowHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StoreTagWorkFlowHelperFactory_jset_CLASSNAME) then
      StoreTagWorkFlowHelperFactory_jset_CLASSNAME = .true.
      StoreTagWorkFlowHelperFactory_jcell_CLASSNAME = 'taghelpers.StoreTagWorkFlowHelper'
    end if
    jresult = StoreTagWorkFlowHelperFactory_jcell_CLASSNAME
  end function

  subroutine StoreTagWorkFlowHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreTagWorkFlowHelperFactory_jset_CLASSNAME = .true.
    StoreTagWorkFlowHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function StoreTagWorkFlowHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StoreTagWorkFlowHelperFactory_jset_FACTORYNAME) then
      StoreTagWorkFlowHelperFactory_jset_FACTORYNAME = .true.
      StoreTagWorkFlowHelperFactory_jcell_FACTORYNAME = 'taghelpers.StoreTagWorkFlowHelperFactory'
    end if
    jresult = StoreTagWorkFlowHelperFactory_jcell_FACTORYNAME
  end function

  subroutine StoreTagWorkFlowHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreTagWorkFlowHelperFactory_jset_FACTORYNAME = .true.
    StoreTagWorkFlowHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function StoreTagWorkFlowHelperFactory_jnew_0() result(this)
    class(StoreTagWorkFlowHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'StoreTagWorkFlowHelperFactory'
        continue
  end function

  recursive function StoreTagWorkFlowHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(StoreTagWorkFlowHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(StoreTagWorkFlowHelperFactory_jstatic_FACTORYNAME(), StoreTagWorkFlowHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module StoreTagWorkFlowHelperFactory_m

