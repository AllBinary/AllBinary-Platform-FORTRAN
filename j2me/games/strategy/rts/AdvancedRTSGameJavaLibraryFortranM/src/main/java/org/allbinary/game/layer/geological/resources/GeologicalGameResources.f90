! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.game.layer.geological.resources
module GeologicalGameResources_m
  use JR_m
  use BasicGameResources_m
  use GameGraphicsResourceUtil_m
  use AndroidUtil_m
  use GraphicsFeatureFactory_m
  use NullUtil_m
  implicit none

  type, extends(BasicGameResources) :: GeologicalGameResources
  contains
    procedure :: jm_append_2 => GeologicalGameResources_jm_append_2
    procedure :: jm_getString_0 => GeologicalGameResources_jm_getString_0
  end type

  class(JObject), pointer, save :: GeologicalGameResources_jcell_instance => null()
  logical, save :: GeologicalGameResources_jset_instance = .false.

contains

  function GeologicalGameResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalGameResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalGameResources)
      jresult => object
    end select
  end function

  function GeologicalGameResources_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. GeologicalGameResources_jset_instance) then
      GeologicalGameResources_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    GeologicalGameResources_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => GeologicalGameResources_jcell_instance
  end function

  subroutine GeologicalGameResources_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    GeologicalGameResources_jset_instance = .true.
    if (present(jvalue)) then
      GeologicalGameResources_jcell_instance => jvalue
    else
      GeologicalGameResources_jcell_instance => null()
    end if
  end subroutine

  recursive function GeologicalGameResources_jnew_0() result(this)
    class(GeologicalGameResources), pointer :: this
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
    this%jclass = 'GeologicalGameResources'
        j_ROOT = '/resource'
        j_SMALL = '_20_by_20.png'
        j_MEDIUM = j_SMALL
        j_SIZE_FOUR = j_SMALL
        j_SIZE_FIVE = j_SMALL
        j_SIZE_SIX = j_SMALL
        j_SIZE = [JString :: JString(j_SMALL), JString(j_MEDIUM), JString(j_SIZE_FOUR), JString(j_SIZE_FIVE), JString(j_SIZE_SIX)]
        call this%BasicGameResources%jm_init_2(j_ROOT, j_SIZE)
  end function

  recursive function GeologicalGameResources_jm_getInstance_0() result(jresult)
    class(BasicGameResources), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(GeologicalGameResources_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call GeologicalGameResources_jsetstatic_instance(GeologicalGameResources_jnew_0())
        end if
        jresult => GeologicalGameResources_jcast(GeologicalGameResources_jstatic_instance())
        return
  end function

  recursive subroutine GeologicalGameResources_jm_append_2(this, j_ROOT, j_sizeString)
    class(GeologicalGameResources), target :: this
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

  recursive function GeologicalGameResources_jm_getString_0(this) result(jresult)
    class(GeologicalGameResources), target :: this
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
end module GeologicalGameResources_m

function GeologicalGameResources_jnew_0_jext() result(this)
  use GeologicalGameResources_m, only: JObject, GeologicalGameResources_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GeologicalGameResources_jnew_0()
end function

