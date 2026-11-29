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
module UnitGameResources_m
  use JR_m
  use BasicGameResources_m
  use GameGraphicsResourceUtil_m
  use AndroidUtil_m
  use GraphicsFeatureFactory_m
  use StringUtil_m
  implicit none

  type, extends(BasicGameResources) :: UnitGameResources
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_RESOURCE_ICON_ANIMATION
    character(len=:), allocatable :: f_RESOURCE_ICON_BUILD
    character(len=:), allocatable :: f_RESOURCE_ICON
    character(len=:), allocatable :: f_ICON_SIZE
  contains
    procedure :: jm_append_2 => UnitGameResources_jm_append_2
    procedure :: jm_getString_0 => UnitGameResources_jm_getString_0
  end type

  character(len=:), allocatable, save :: UnitGameResources_jcell_ICON
  logical, save :: UnitGameResources_jset_ICON = .false.
  character(len=:), allocatable, save :: UnitGameResources_jcell_BUILD
  logical, save :: UnitGameResources_jset_BUILD = .false.
  character(len=:), allocatable, save :: UnitGameResources_jcell_DESTROY
  logical, save :: UnitGameResources_jset_DESTROY = .false.
  character(len=:), allocatable, save :: UnitGameResources_jcell_ICON_BUILD
  logical, save :: UnitGameResources_jset_ICON_BUILD = .false.

contains

  function UnitGameResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitGameResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitGameResources)
      jresult => object
    end select
  end function

  function UnitGameResources_jstatic_ICON() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitGameResources_jset_ICON) then
      UnitGameResources_jset_ICON = .true.
      UnitGameResources_jcell_ICON = '_icon'
    end if
    jresult = UnitGameResources_jcell_ICON
  end function

  subroutine UnitGameResources_jsetstatic_ICON(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitGameResources_jset_ICON = .true.
    UnitGameResources_jcell_ICON = jvalue
  end subroutine

  function UnitGameResources_jstatic_BUILD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitGameResources_jset_BUILD) then
      UnitGameResources_jset_BUILD = .true.
      UnitGameResources_jcell_BUILD = '_build'
    end if
    jresult = UnitGameResources_jcell_BUILD
  end function

  subroutine UnitGameResources_jsetstatic_BUILD(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitGameResources_jset_BUILD = .true.
    UnitGameResources_jcell_BUILD = jvalue
  end subroutine

  function UnitGameResources_jstatic_DESTROY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitGameResources_jset_DESTROY) then
      UnitGameResources_jset_DESTROY = .true.
      UnitGameResources_jcell_DESTROY = '_destroy'
    end if
    jresult = UnitGameResources_jcell_DESTROY
  end function

  subroutine UnitGameResources_jsetstatic_DESTROY(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitGameResources_jset_DESTROY = .true.
    UnitGameResources_jcell_DESTROY = jvalue
  end subroutine

  function UnitGameResources_jstatic_ICON_BUILD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitGameResources_jset_ICON_BUILD) then
      UnitGameResources_jset_ICON_BUILD = .true.
      UnitGameResources_jcell_ICON_BUILD = ('_icon' // UnitGameResources_jstatic_BUILD())
    end if
    jresult = UnitGameResources_jcell_ICON_BUILD
  end function

  subroutine UnitGameResources_jsetstatic_ICON_BUILD(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitGameResources_jset_ICON_BUILD = .true.
    UnitGameResources_jcell_ICON_BUILD = jvalue
  end subroutine

  recursive function UnitGameResources_jnew_0() result(this)
    class(UnitGameResources), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    allocate(this)
    this%jclass = 'UnitGameResources'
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

  recursive subroutine UnitGameResources_jm_append_2(this, j_ROOT, j_sizeString)
    class(UnitGameResources), target :: this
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
        jdiscardRef => jstaticref3%jm_append_1(UnitGameResources_jstatic_DESTROY())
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
        jdiscardRef => jstaticref7%jm_append_1(UnitGameResources_jstatic_ICON())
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
        jdiscardRef => jstaticref11%jm_append_1(UnitGameResources_jstatic_ICON())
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
        jdiscardRef => jstaticref16%jm_append_1(UnitGameResources_jstatic_ICON_BUILD())
        end associate
        associate (jstaticref17 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref17%jm_append_1(j_string)
        end associate
        associate (jstaticref18 => BasicGameResources_jstatic_stringBuffer())
        jdiscardRef => jstaticref18%jm_append_1(this%f_ICON_SIZE)
        end associate
        this%f_RESOURCE_ICON_BUILD = JR_toString(BasicGameResources_jstatic_stringBuffer())
  end subroutine

  recursive function UnitGameResources_jm_getString_0(this) result(jresult)
    class(UnitGameResources), target :: this
    character(len=:), allocatable :: jresult
    class(GameGraphicsResourceUtil), pointer :: jtemp6
    class(GraphicsFeatureFactory), pointer :: jtemp7
        if (AndroidUtil_jm_isAndroid_0()) then
            jtemp7 => GraphicsFeatureFactory_jm_getInstance_0()
            jtemp6 => GameGraphicsResourceUtil_jm_getInstance_0()
            jresult = jtemp6%jm_getStringForFeature_1(jtemp7%f_SPRITE_QUARTER_ROTATION_GRAPHICS)
            return
        else
            jresult = this%BasicGameResources%jm_getString_0()
            return
        end if
  end function
end module UnitGameResources_m

function UnitGameResources_jnew_0_jext() result(this)
  use UnitGameResources_m, only: JObject, UnitGameResources_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UnitGameResources_jnew_0()
end function

