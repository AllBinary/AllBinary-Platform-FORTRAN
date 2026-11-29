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
! package org.allbinary.data.tables.advertisement
module AdvertisementsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AdvertisementsEntity_m
  use AdvertisementsEntityInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementsEntityFactory
  end type

  character(len=:), allocatable, save :: AdvertisementsEntityFactory_jcell_CLASSNAME
  logical, save :: AdvertisementsEntityFactory_jset_CLASSNAME = .false.

contains

  function AdvertisementsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementsEntityFactory)
      jresult => object
    end select
  end function

  function AdvertisementsEntityFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdvertisementsEntityFactory_jset_CLASSNAME) then
      AdvertisementsEntityFactory_jset_CLASSNAME = .true.
      AdvertisementsEntityFactory_jcell_CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity'
    end if
    jresult = AdvertisementsEntityFactory_jcell_CLASSNAME
  end function

  subroutine AdvertisementsEntityFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdvertisementsEntityFactory_jset_CLASSNAME = .true.
    AdvertisementsEntityFactory_jcell_CLASSNAME = jvalue
  end subroutine

  recursive function AdvertisementsEntityFactory_jnew_0() result(this)
    class(AdvertisementsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementsEntityFactory'
        continue
  end function

  recursive function AdvertisementsEntityFactory_jm_getInstance_0() result(jresult)
    class(AdvertisementsEntityInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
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
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => AdvertisementsEntityInterface_jcast(AdvertisementsEntity_jnew_0())
            return
  end function
end module AdvertisementsEntityFactory_m

