! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.unit
module Unit3DecalGameResources_m
  use JR_m
  use BasicGameResources_m
  use GameGraphicsResourceUtil_m
  use AndroidUtil_m
  use GraphicsFeatureFactory_m
  use NullUtil_m
  implicit none

  type, extends(BasicGameResources) :: Unit3DecalGameResources
  contains
    procedure :: jm_append_2 => Unit3DecalGameResources_jm_append_2
    procedure :: jm_getString_0 => Unit3DecalGameResources_jm_getString_0
  end type

  class(JObject), pointer, save :: Unit3DecalGameResources_jcell_instance => null()
  logical, save :: Unit3DecalGameResources_jset_instance = .false.

contains

  function Unit3DecalGameResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Unit3DecalGameResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Unit3DecalGameResources)
      jresult => object
    end select
  end function

  function Unit3DecalGameResources_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. Unit3DecalGameResources_jset_instance) then
      Unit3DecalGameResources_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    Unit3DecalGameResources_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => Unit3DecalGameResources_jcell_instance
  end function

  subroutine Unit3DecalGameResources_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    Unit3DecalGameResources_jset_instance = .true.
    if (present(jvalue)) then
      Unit3DecalGameResources_jcell_instance => jvalue
    else
      Unit3DecalGameResources_jcell_instance => null()
    end if
  end subroutine

  recursive function Unit3DecalGameResources_jnew_0() result(this)
    class(Unit3DecalGameResources), pointer :: this
    character(len=:), allocatable :: j_ROOT
    character(len=:), allocatable :: j_SMALL
    character(len=:), allocatable :: j_MEDIUM
    character(len=:), allocatable :: j_SIZE_FOUR
    character(len=:), allocatable :: j_SIZE_FIVE
    character(len=:), allocatable :: j_SIZE_SIX
    type(JString), allocatable :: j_SIZE(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Unit3DecalGameResources'
        j_ROOT = '/unit_decal'
        j_SMALL = '_40_by_40.png'
        j_MEDIUM = j_SMALL
        j_SIZE_FOUR = j_SMALL
        j_SIZE_FIVE = j_SMALL
        j_SIZE_SIX = j_SMALL
        j_SIZE = [JString :: JString(j_SMALL), JString(j_MEDIUM), JString(j_SIZE_FOUR), JString(j_SIZE_FIVE), JString(j_SIZE_SIX)]
        call this%BasicGameResources%jm_init_2(j_ROOT, j_SIZE)
  end function

  recursive function Unit3DecalGameResources_jm_getInstance_0() result(jresult)
    class(BasicGameResources), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(Unit3DecalGameResources_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call Unit3DecalGameResources_jsetstatic_instance(Unit3DecalGameResources_jnew_0())
        end if
        jresult => Unit3DecalGameResources_jcast(Unit3DecalGameResources_jstatic_instance())
        return
  end function

  recursive subroutine Unit3DecalGameResources_jm_append_2(this, j_ROOT, j_sizeString)
    class(Unit3DecalGameResources), target :: this
    character(len=*), intent(in) :: j_ROOT
    character(len=*), intent(in) :: j_sizeString
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicGameResources%jm_append_2(j_ROOT, j_sizeString)
  end subroutine

  recursive function Unit3DecalGameResources_jm_getString_0(this) result(jresult)
    class(Unit3DecalGameResources), target :: this
    character(len=:), allocatable :: jresult
    class(GameGraphicsResourceUtil), pointer :: jtemp3
    class(GraphicsFeatureFactory), pointer :: jtemp4
        if (AndroidUtil_jm_isAndroid_0()) then
            jtemp4 => GraphicsFeatureFactory_jm_getInstance_0()
            jtemp3 => GameGraphicsResourceUtil_jm_getInstance_0()
            jresult = jtemp3%jm_getStringForFeature_1(jtemp4%f_SPRITE_QUARTER_ROTATION_GRAPHICS)
            return
        else
            jresult = this%BasicGameResources%jm_getString_0()
            return
        end if
  end function
end module Unit3DecalGameResources_m

function Unit3DecalGameResources_jnew_0_jext() result(this)
  use Unit3DecalGameResources_m, only: JObject, Unit3DecalGameResources_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => Unit3DecalGameResources_jnew_0()
end function

