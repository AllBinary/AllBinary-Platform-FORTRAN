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
module WorkFlowRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: WorkFlowRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => WorkFlowRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: WorkFlowRequestHelperFactory_jcell_CLASSNAME
  logical, save :: WorkFlowRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: WorkFlowRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: WorkFlowRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function WorkFlowRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowRequestHelperFactory)
      jresult => object
    end select
  end function

  function WorkFlowRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkFlowRequestHelperFactory_jset_CLASSNAME) then
      WorkFlowRequestHelperFactory_jset_CLASSNAME = .true.
      WorkFlowRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.WorkFlowHelper'
    end if
    jresult = WorkFlowRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine WorkFlowRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkFlowRequestHelperFactory_jset_CLASSNAME = .true.
    WorkFlowRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function WorkFlowRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WorkFlowRequestHelperFactory_jset_FACTORYNAME) then
      WorkFlowRequestHelperFactory_jset_FACTORYNAME = .true.
      WorkFlowRequestHelperFactory_jcell_FACTORYNAME = 'WorkFlowHelperFactory'
    end if
    jresult = WorkFlowRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine WorkFlowRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    WorkFlowRequestHelperFactory_jset_FACTORYNAME = .true.
    WorkFlowRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function WorkFlowRequestHelperFactory_jnew_0() result(this)
    class(WorkFlowRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowRequestHelperFactory'
        continue
  end function

  recursive function WorkFlowRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(WorkFlowRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(WorkFlowRequestHelperFactory_jstatic_FACTORYNAME(), WorkFlowRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module WorkFlowRequestHelperFactory_m

