! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.graphics.color
module ColorUtil_m
  use JR_m
  use Color_m
  implicit none

  type, extends(JObject) :: ColorUtil
  contains
    procedure :: jm_isGreyishOrWhiteLike_1 => ColorUtil_jm_isGreyishOrWhiteLike_1
    procedure :: jm_isDark_1 => ColorUtil_jm_isDark_1
  end type

  class(ColorUtil), pointer, save :: ColorUtil_jcell_instance => null()
  logical, save :: ColorUtil_jset_instance = .false.

contains

  function ColorUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorUtil)
      jresult => object
    end select
  end function

  function ColorUtil_jstatic_instance() result(jresult)
    class(ColorUtil), pointer :: jresult
    if (.not. ColorUtil_jset_instance) then
      ColorUtil_jset_instance = .true.
      ColorUtil_jcell_instance => ColorUtil_jnew_0()
    end if
    jresult => ColorUtil_jcell_instance
  end function

  subroutine ColorUtil_jsetstatic_instance(jvalue)
    class(ColorUtil), target, optional :: jvalue
    ColorUtil_jset_instance = .true.
    if (present(jvalue)) then
      ColorUtil_jcell_instance => jvalue
    else
      ColorUtil_jcell_instance => null()
    end if
  end subroutine

  function ColorUtil_jnew_0() result(this)
    class(ColorUtil), pointer :: this
    allocate(this)
    this%jclass = 'ColorUtil'
  end function

  recursive function ColorUtil_jm_getInstance_0() result(jresult)
    class(ColorUtil), pointer :: jresult
        jresult => ColorUtil_jstatic_instance()
        return
  end function

  recursive function ColorUtil_jm_isGreyishOrWhiteLike_1(this, j_color) result(jresult)
    class(ColorUtil), target :: this
    class(Color), target, optional :: j_color
    logical :: jresult
    logical :: jsc_N66914
    logical :: jsc_N66918
        jsc_N66918 = (abs((j_color%jm_getRed_0() - j_color%jm_getGreen_0())) > 20)
        if (.not. jsc_N66918) then
            jsc_N66918 = (abs((j_color%jm_getRed_0() - j_color%jm_getBlue_0())) > 20)
        end if
        jsc_N66914 = jsc_N66918
        if (.not. jsc_N66914) then
            jsc_N66914 = (abs((j_color%jm_getGreen_0() - j_color%jm_getBlue_0())) > 20)
        end if
        if (jsc_N66914) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function ColorUtil_jm_isDark_1(this, j_color) result(jresult)
    class(ColorUtil), target :: this
    class(Color), target, optional :: j_color
    logical :: jresult
    logical :: jsc_N67203
    logical :: jsc_N67207
        jsc_N67207 = (j_color%jm_getRed_0() < int(z'77', 4))
        if (jsc_N67207) then
            jsc_N67207 = (j_color%jm_getRed_0() < int(z'77', 4))
        end if
        jsc_N67203 = jsc_N67207
        if (jsc_N67203) then
            jsc_N67203 = (j_color%jm_getRed_0() < int(z'77', 4))
        end if
        if (jsc_N67203) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module ColorUtil_m

