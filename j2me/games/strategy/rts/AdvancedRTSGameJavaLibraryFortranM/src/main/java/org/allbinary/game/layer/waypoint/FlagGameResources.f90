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
! package org.allbinary.game.layer.waypoint
module FlagGameResources_m
  use JR_m
  use BasicGameResources_m
  use GameGraphicsResourceUtil_m
  use StringUtil_m
  implicit none

  type, extends(BasicGameResources) :: FlagGameResources
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_RESOURCE_ICON_ANIMATION
    character(len=:), allocatable :: f_RESOURCE_ICON_BUILD
    character(len=:), allocatable :: f_RESOURCE_ICON
    character(len=:), allocatable :: f_ICON_SIZE
  contains
    procedure :: jm_append_2 => FlagGameResources_jm_append_2
  end type

  character(len=:), allocatable, save :: FlagGameResources_jcell_ICON
  logical, save :: FlagGameResources_jset_ICON = .false.
  character(len=:), allocatable, save :: FlagGameResources_jcell_BUILD
  logical, save :: FlagGameResources_jset_BUILD = .false.
  character(len=:), allocatable, save :: FlagGameResources_jcell_DESTROY
  logical, save :: FlagGameResources_jset_DESTROY = .false.
  character(len=:), allocatable, save :: FlagGameResources_jcell_ICON_BUILD
  logical, save :: FlagGameResources_jset_ICON_BUILD = .false.

contains

  function FlagGameResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FlagGameResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FlagGameResources)
      jresult => object
    end select
  end function

  function FlagGameResources_jstatic_ICON() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FlagGameResources_jset_ICON) then
      FlagGameResources_jset_ICON = .true.
      FlagGameResources_jcell_ICON = '_icon'
    end if
    jresult = FlagGameResources_jcell_ICON
  end function

  subroutine FlagGameResources_jsetstatic_ICON(jvalue)
    character(len=*), intent(in) :: jvalue
    FlagGameResources_jset_ICON = .true.
    FlagGameResources_jcell_ICON = jvalue
  end subroutine

  function FlagGameResources_jstatic_BUILD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FlagGameResources_jset_BUILD) then
      FlagGameResources_jset_BUILD = .true.
      FlagGameResources_jcell_BUILD = '_build'
    end if
    jresult = FlagGameResources_jcell_BUILD
  end function

  subroutine FlagGameResources_jsetstatic_BUILD(jvalue)
    character(len=*), intent(in) :: jvalue
    FlagGameResources_jset_BUILD = .true.
    FlagGameResources_jcell_BUILD = jvalue
  end subroutine

  function FlagGameResources_jstatic_DESTROY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FlagGameResources_jset_DESTROY) then
      FlagGameResources_jset_DESTROY = .true.
      FlagGameResources_jcell_DESTROY = '_destroy'
    end if
    jresult = FlagGameResources_jcell_DESTROY
  end function

  subroutine FlagGameResources_jsetstatic_DESTROY(jvalue)
    character(len=*), intent(in) :: jvalue
    FlagGameResources_jset_DESTROY = .true.
    FlagGameResources_jcell_DESTROY = jvalue
  end subroutine

  function FlagGameResources_jstatic_ICON_BUILD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FlagGameResources_jset_ICON_BUILD) then
      FlagGameResources_jset_ICON_BUILD = .true.
      FlagGameResources_jcell_ICON_BUILD = ('_icon' // FlagGameResources_jstatic_BUILD())
    end if
    jresult = FlagGameResources_jcell_ICON_BUILD
  end function

  subroutine FlagGameResources_jsetstatic_ICON_BUILD(jvalue)
    character(len=*), intent(in) :: jvalue
    FlagGameResources_jset_ICON_BUILD = .true.
    FlagGameResources_jcell_ICON_BUILD = jvalue
  end subroutine

  recursive function FlagGameResources_jnew_0() result(this)
    class(FlagGameResources), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    allocate(this)
    this%jclass = 'FlagGameResources'
    this%f_NAME = ''
    this%f_RESOURCE_ICON_ANIMATION = ''
    this%f_RESOURCE_ICON_BUILD = ''
    this%f_RESOURCE_ICON = ''
    this%f_ICON_SIZE = ''
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_NAME = jtemp1%f_EMPTY_STRING
    jtemp2 => StringUtil_jm_getInstance_0()
    this%f_RESOURCE_ICON_ANIMATION = jtemp2%f_EMPTY_STRING
    jtemp3 => StringUtil_jm_getInstance_0()
    this%f_RESOURCE_ICON_BUILD = jtemp3%f_EMPTY_STRING
    jtemp4 => StringUtil_jm_getInstance_0()
    this%f_RESOURCE_ICON = jtemp4%f_EMPTY_STRING
    this%f_ICON_SIZE = '_64_by_64.png'
        continue
  end function

  recursive subroutine FlagGameResources_jm_append_2(this, j_ROOT, j_sizeString)
    class(FlagGameResources), target :: this
    character(len=*), intent(in) :: j_ROOT
    character(len=*), intent(in) :: j_sizeString
    character(len=:), allocatable :: j_string
    class(GameGraphicsResourceUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicGameResources%jm_append_2(j_ROOT, j_sizeString)
        jtemp5 => GameGraphicsResourceUtil_jm_getInstance_0()
        j_string = jtemp5%jm_getName_0()
        associate (jstaticref1 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref1%jm_delete_2(0, jstaticref1%jm_length_0())
        end associate
        associate (jstaticref2 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref2%jm_append_1(j_ROOT)
        end associate
        associate (jstaticref3 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref3%jm_append_1(FlagGameResources_jstatic_DESTROY())
        end associate
        associate (jstaticref4 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref4%jm_append_1(j_string)
        end associate
        associate (jstaticref5 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref5%jm_append_1(j_sizeString)
        end associate
        this%f_RESOURCE_DESTROY = JR_toString(BasicGameResources_jstatic_stringBuffer())
        associate (jstaticref6 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref6%jm_delete_2(0, jstaticref6%jm_length_0())
        end associate
        associate (jstaticref7 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref7%jm_append_1(FlagGameResources_jstatic_ICON())
        end associate
        associate (jstaticref8 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref8%jm_append_1(j_ROOT)
        end associate
        this%f_RESOURCE_ICON_ANIMATION = JR_toString(BasicGameResources_jstatic_stringBuffer())
        associate (jstaticref9 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref9%jm_delete_2(0, jstaticref9%jm_length_0())
        end associate
        associate (jstaticref10 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref10%jm_append_1(j_ROOT)
        end associate
        associate (jstaticref11 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref11%jm_append_1(FlagGameResources_jstatic_ICON())
        end associate
        associate (jstaticref12 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref12%jm_append_1(j_string)
        end associate
        associate (jstaticref13 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref13%jm_append_1(this%f_ICON_SIZE)
        end associate
        this%f_RESOURCE_ICON = JR_toString(BasicGameResources_jstatic_stringBuffer())
        associate (jstaticref14 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref14%jm_delete_2(0, jstaticref14%jm_length_0())
        end associate
        associate (jstaticref15 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref15%jm_append_1(j_ROOT)
        end associate
        associate (jstaticref16 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref16%jm_append_1(FlagGameResources_jstatic_ICON_BUILD())
        end associate
        associate (jstaticref17 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref17%jm_append_1(j_string)
        end associate
        associate (jstaticref18 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref18%jm_append_1(this%f_ICON_SIZE)
        end associate
        this%f_RESOURCE_ICON_BUILD = JR_toString(BasicGameResources_jstatic_stringBuffer())
  end subroutine
end module FlagGameResources_m

function FlagGameResources_jnew_0_jext() result(this)
  use FlagGameResources_m, only: JObject, FlagGameResources_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => FlagGameResources_jnew_0()
end function

