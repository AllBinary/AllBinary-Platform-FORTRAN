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
module StoreFrontsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: StoreFrontsHelperFactory
  contains
    procedure :: jm_getInstance_2 => StoreFrontsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: StoreFrontsHelperFactory_jcell_CLASSNAME
  logical, save :: StoreFrontsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: StoreFrontsHelperFactory_jcell_FACTORYNAME
  logical, save :: StoreFrontsHelperFactory_jset_FACTORYNAME = .false.

contains

  function StoreFrontsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsHelperFactory)
      jresult => object
    end select
  end function

  function StoreFrontsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StoreFrontsHelperFactory_jset_CLASSNAME) then
      StoreFrontsHelperFactory_jset_CLASSNAME = .true.
      StoreFrontsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.StoreFrontsHelper'
    end if
    jresult = StoreFrontsHelperFactory_jcell_CLASSNAME
  end function

  subroutine StoreFrontsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreFrontsHelperFactory_jset_CLASSNAME = .true.
    StoreFrontsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function StoreFrontsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StoreFrontsHelperFactory_jset_FACTORYNAME) then
      StoreFrontsHelperFactory_jset_FACTORYNAME = .true.
      StoreFrontsHelperFactory_jcell_FACTORYNAME = 'StoreFrontsHelperFactory'
    end if
    jresult = StoreFrontsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine StoreFrontsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreFrontsHelperFactory_jset_FACTORYNAME = .true.
    StoreFrontsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function StoreFrontsHelperFactory_jnew_0() result(this)
    class(StoreFrontsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontsHelperFactory'
        continue
  end function

  recursive function StoreFrontsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(StoreFrontsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(StoreFrontsHelperFactory_jstatic_FACTORYNAME(), StoreFrontsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module StoreFrontsHelperFactory_m

