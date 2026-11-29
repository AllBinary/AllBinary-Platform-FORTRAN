! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.android
module NullParcelable_m
  use JR_m
  use Parcelable_m
  use Parcel_m
  implicit none

  type, extends(Parcelable) :: NullParcelable
  contains
    procedure :: jm_describeContents_0 => NullParcelable_jm_describeContents_0
    procedure :: jm_writeToParcel_2 => NullParcelable_jm_writeToParcel_2
  end type

  class(NullParcelable), pointer, save :: NullParcelable_jcell_NULL_PARCELABLE => null()
  logical, save :: NullParcelable_jset_NULL_PARCELABLE = .false.

contains

  function NullParcelable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullParcelable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullParcelable)
      jresult => object
    end select
  end function

  function NullParcelable_jstatic_NULL_PARCELABLE() result(jresult)
    class(NullParcelable), pointer :: jresult
    if (.not. NullParcelable_jset_NULL_PARCELABLE) then
      NullParcelable_jset_NULL_PARCELABLE = .true.
      NullParcelable_jcell_NULL_PARCELABLE => NullParcelable_jnew_0()
    end if
    jresult => NullParcelable_jcell_NULL_PARCELABLE
  end function

  subroutine NullParcelable_jsetstatic_NULL_PARCELABLE(jvalue)
    class(NullParcelable), target, optional :: jvalue
    NullParcelable_jset_NULL_PARCELABLE = .true.
    if (present(jvalue)) then
      NullParcelable_jcell_NULL_PARCELABLE => jvalue
    else
      NullParcelable_jcell_NULL_PARCELABLE => null()
    end if
  end subroutine

  function NullParcelable_jnew_0() result(this)
    class(NullParcelable), pointer :: this
    allocate(this)
    this%jclass = 'NullParcelable'
  end function

  recursive function NullParcelable_jm_describeContents_0(this) result(jresult)
    class(NullParcelable), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullParcelable_jm_writeToParcel_2(this, j_dest, j_flags)
    class(NullParcelable), target :: this
    class(Parcel), target, optional :: j_dest
    integer(4), value :: j_flags
    continue
  end subroutine
end module NullParcelable_m

