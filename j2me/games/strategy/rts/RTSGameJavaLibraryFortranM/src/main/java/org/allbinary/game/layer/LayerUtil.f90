! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer
module LayerUtil_m
  use JR_m
  use CommonSeps_m
  use StringMaker_m
  use StringUtil_m
  use PositionStrings_m
  use ABHashtable_m
  implicit none

  type, extends(JObject) :: LayerUtil
  end type

  character(len=:), allocatable, save :: LayerUtil_jcell_HASHTABLE
  logical, save :: LayerUtil_jset_HASHTABLE = .false.

contains

  function LayerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LayerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LayerUtil)
      jresult => object
    end select
  end function

  function LayerUtil_jstatic_HASHTABLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LayerUtil_jset_HASHTABLE) then
      LayerUtil_jset_HASHTABLE = .true.
      LayerUtil_jcell_HASHTABLE = 'Hashtable: '
    end if
    jresult = LayerUtil_jcell_HASHTABLE
  end function

  subroutine LayerUtil_jsetstatic_HASHTABLE(jvalue)
    character(len=*), intent(in) :: jvalue
    LayerUtil_jset_HASHTABLE = .true.
    LayerUtil_jcell_HASHTABLE = jvalue
  end subroutine

  function LayerUtil_jnew_0() result(this)
    class(LayerUtil), pointer :: this
    allocate(this)
    this%jclass = 'LayerUtil'
  end function

  recursive function LayerUtil_jm_toString_4(j_hashtable, j_x, j_y, j_z) result(jresult)
    class(ABHashtable), target, optional :: j_hashtable
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(PositionStrings), pointer :: j_positionStrings
    class(StringMaker), pointer :: j_stringBuffer
    class(StringUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_positionStrings => PositionStrings_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(LayerUtil_jstatic_HASHTABLE())
        jtemp1 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%jm_toString_1(j_hashtable))
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_positionStrings%f_X_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_x)
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_positionStrings%f_Y_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_y)
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_positionStrings%f_Z_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_z)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module LayerUtil_m

