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
! package org.allbinary.data.tables.user.commerce.inventory.item.downloads
module DownloadItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use DownloadItemsEntity_m
  implicit none

  type, extends(JObject) :: DownloadItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getDownloadItemsEntityInstance_0 => DownloadItemsEntityFactory_jm_getDownloadItemsEntityInstance_0
  end type

  class(DownloadItemsEntityFactory), pointer, save :: DownloadItemsEntityFactory_jcell_instance => null()
  logical, save :: DownloadItemsEntityFactory_jset_instance = .false.

contains

  function DownloadItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsEntityFactory)
      jresult => object
    end select
  end function

  function DownloadItemsEntityFactory_jstatic_instance() result(jresult)
    class(DownloadItemsEntityFactory), pointer :: jresult
    if (.not. DownloadItemsEntityFactory_jset_instance) then
      DownloadItemsEntityFactory_jset_instance = .true.
      DownloadItemsEntityFactory_jcell_instance => DownloadItemsEntityFactory_jnew_0()
    end if
    jresult => DownloadItemsEntityFactory_jcell_instance
  end function

  subroutine DownloadItemsEntityFactory_jsetstatic_instance(jvalue)
    class(DownloadItemsEntityFactory), target, optional :: jvalue
    DownloadItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      DownloadItemsEntityFactory_jcell_instance => jvalue
    else
      DownloadItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function DownloadItemsEntityFactory_jnew_0() result(this)
    class(DownloadItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'DownloadItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function DownloadItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(DownloadItemsEntityFactory), pointer :: jresult
        jresult => DownloadItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function DownloadItemsEntityFactory_jm_getDownloadItemsEntityInstance_0(this) result(jresult)
    class(DownloadItemsEntityFactory), target :: this
    class(DownloadItemsEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => DownloadItemsEntity_jnew_0()
            return
  end function
end module DownloadItemsEntityFactory_m

