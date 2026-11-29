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
module DownloadItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: DownloadItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => DownloadItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: DownloadItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: DownloadItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: DownloadItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: DownloadItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function DownloadItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function DownloadItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemsRequestHelperFactory_jset_CLASSNAME) then
      DownloadItemsRequestHelperFactory_jset_CLASSNAME = .true.
      DownloadItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.DownloadItemsRequestHelper'
    end if
    jresult = DownloadItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine DownloadItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemsRequestHelperFactory_jset_CLASSNAME = .true.
    DownloadItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function DownloadItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemsRequestHelperFactory_jset_FACTORYNAME) then
      DownloadItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      DownloadItemsRequestHelperFactory_jcell_FACTORYNAME = 'DownloadItemsRequestHelperFactory'
    end if
    jresult = DownloadItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine DownloadItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    DownloadItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function DownloadItemsRequestHelperFactory_jnew_0() result(this)
    class(DownloadItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'DownloadItemsRequestHelperFactory'
        continue
  end function

  recursive function DownloadItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(DownloadItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(DownloadItemsRequestHelperFactory_jstatic_FACTORYNAME(), DownloadItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module DownloadItemsRequestHelperFactory_m

