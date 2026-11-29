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
module DownloadItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: DownloadItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => DownloadItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: DownloadItemsHelperFactory_jcell_CLASSNAME
  logical, save :: DownloadItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: DownloadItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: DownloadItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function DownloadItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsHelperFactory)
      jresult => object
    end select
  end function

  function DownloadItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemsHelperFactory_jset_CLASSNAME) then
      DownloadItemsHelperFactory_jset_CLASSNAME = .true.
      DownloadItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.DownloadItemsHelper'
    end if
    jresult = DownloadItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine DownloadItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemsHelperFactory_jset_CLASSNAME = .true.
    DownloadItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function DownloadItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemsHelperFactory_jset_FACTORYNAME) then
      DownloadItemsHelperFactory_jset_FACTORYNAME = .true.
      DownloadItemsHelperFactory_jcell_FACTORYNAME = 'DownloadItemsHelperFactory'
    end if
    jresult = DownloadItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine DownloadItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemsHelperFactory_jset_FACTORYNAME = .true.
    DownloadItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function DownloadItemsHelperFactory_jnew_0() result(this)
    class(DownloadItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'DownloadItemsHelperFactory'
        continue
  end function

  recursive function DownloadItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(DownloadItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(DownloadItemsHelperFactory_jstatic_FACTORYNAME(), DownloadItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module DownloadItemsHelperFactory_m

