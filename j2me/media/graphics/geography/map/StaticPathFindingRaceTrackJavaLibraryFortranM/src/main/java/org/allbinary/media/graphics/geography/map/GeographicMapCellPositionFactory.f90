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
! package org.allbinary.media.graphics.geography.map
module GeographicMapCellPositionFactory_m
  use JR_m
  use CommonStrings_m
  use AllBinaryTiledLayer_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use ABHashtable_m
  use GeographicMapCellPositionBaseFactory_m
  use BasicGeographicMapCellPositionFactory_m
  use BasicGeographicMap_m
  use Integer_m
  implicit none

  type, extends(GeographicMapCellPositionBaseFactory) :: GeographicMapCellPositionFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => GeographicMapCellPositionFactory_jm_getInstance_1
  end type

  class(ABHashtable), pointer, save :: GeographicMapCellPositionFactory_jcell_hashtable => null()
  logical, save :: GeographicMapCellPositionFactory_jset_hashtable = .false.

contains

  function GeographicMapCellPositionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionFactory)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionFactory_jstatic_hashtable() result(jresult)
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. GeographicMapCellPositionFactory_jset_hashtable) then
      GeographicMapCellPositionFactory_jset_hashtable = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    GeographicMapCellPositionFactory_jcell_hashtable => jtemp1%jm_createHashtable_0()
    end if
    jresult => GeographicMapCellPositionFactory_jcell_hashtable
  end function

  subroutine GeographicMapCellPositionFactory_jsetstatic_hashtable(jvalue)
    class(ABHashtable), target, optional :: jvalue
    GeographicMapCellPositionFactory_jset_hashtable = .true.
    if (present(jvalue)) then
      GeographicMapCellPositionFactory_jcell_hashtable => jvalue
    else
      GeographicMapCellPositionFactory_jcell_hashtable => null()
    end if
  end subroutine

  function GeographicMapCellPositionFactory_jnew_0() result(this)
    class(GeographicMapCellPositionFactory), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function GeographicMapCellPositionFactory_jm_getInstance_1(this, j_geographicMapInterface) result(jresult)
    class(GeographicMapCellPositionFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    class(JObject), pointer :: j_geographicMapCellPositionFactoryCanBeNull
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    integer(4) :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    integer(4) :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        associate (jstaticref1 => GeographicMapCellPositionFactory_jstatic_hashtable())
        j_geographicMapCellPositionFactoryCanBeNull => jstaticref1%jm_get_1(j_allBinaryTiledLayer%jm_getDataId_0())
        end associate
        if ((.not. associated(j_geographicMapCellPositionFactoryCanBeNull))) then
            jtemp9 = j_allBinaryTiledLayer%jm_getDataId_0()
            jtemp8 => StringMaker_jnew_0()
            jtemp7 => jtemp8%jm_append_1('Creating GeographicMapCellPositionFactory for TileLayer: ')
            jtemp6 => jtemp7%jm_appendint_1(int(jtemp9, 4))
            call this%f_logUtil%jm_putF_3(jtemp6%jm_toString_0(), this, j_commonStrings%f_GET_INSTANCE)
            j_geographicMapCellPositionFactoryCanBeNull => BasicGeographicMapCellPositionFactory_jnew_1(j_geographicMapInterface)
            associate (jstaticref2 => GeographicMapCellPositionFactory_jstatic_hashtable())
            jdiscardRef => jstaticref2%jm_put_2(j_allBinaryTiledLayer%jm_getDataId_0(), j_geographicMapCellPositionFactoryCanBeNull)
            end associate
            jresult => BasicGeographicMapCellPositionFactory_jcast(j_geographicMapCellPositionFactoryCanBeNull)
            return
        else
            jtemp5 = j_allBinaryTiledLayer%jm_getDataId_0()
            jtemp4 => StringMaker_jnew_0()
            jtemp3 => jtemp4%jm_append_1('Reusing GeographicMapCellPositionFactory for TileLayer: ')
            jtemp2 => jtemp3%jm_appendint_1(int(jtemp5, 4))
            call this%f_logUtil%jm_putF_3(jtemp2%jm_toString_0(), this, j_commonStrings%f_GET_INSTANCE)
            jresult => BasicGeographicMapCellPositionFactory_jcast(j_geographicMapCellPositionFactoryCanBeNull)
            return
        end if
  end function

  recursive function GeographicMapCellPositionFactory_jm_getHashtable_0() result(jresult)
    class(ABHashtable), pointer :: jresult
        jresult => GeographicMapCellPositionFactory_jstatic_hashtable()
        return
  end function
end module GeographicMapCellPositionFactory_m

function GeographicMapCellPositionFactory_jnew_0_jext() result(this)
  use GeographicMapCellPositionFactory_m, only: JObject, GeographicMapCellPositionFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GeographicMapCellPositionFactory_jnew_0()
end function

