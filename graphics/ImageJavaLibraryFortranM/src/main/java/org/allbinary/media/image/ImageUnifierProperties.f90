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
! package org.allbinary.media.image
module ImageUnifierProperties_m
  use JR_m
  use Integer_m
  use ImageUnifierCell_m
  use Integer_m
  implicit none

  type, extends(JObject) :: ImageUnifierProperties
    integer(4) :: f_rows = 0
    integer(4) :: f_columns = 0
    class(ImageUnifierCell), pointer :: f_imageUnifierCell => null()
  contains
    procedure :: jm_getWidth_0 => ImageUnifierProperties_jm_getWidth_0
    procedure :: jm_getHeight_0 => ImageUnifierProperties_jm_getHeight_0
    procedure :: jm_getRows_0 => ImageUnifierProperties_jm_getRows_0
    procedure :: jm_setRows_1 => ImageUnifierProperties_jm_setRows_1
    procedure :: jm_getColumns_0 => ImageUnifierProperties_jm_getColumns_0
    procedure :: jm_setColumns_1 => ImageUnifierProperties_jm_setColumns_1
    procedure :: jm_getImageUnifierCell_0 => ImageUnifierProperties_jm_getImageUnifierCell_0
    procedure :: jm_setImageUnifierCell_1 => ImageUnifierProperties_jm_setImageUnifierCell_1
  end type


contains

  function ImageUnifierProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageUnifierProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageUnifierProperties)
      jresult => object
    end select
  end function

  recursive function ImageUnifierProperties_jnew_0() result(this)
    class(ImageUnifierProperties), pointer :: this
    allocate(this)
    this%jclass = 'ImageUnifierProperties'
    
    
    
        continue
  end function

  recursive function ImageUnifierProperties_jm_getWidth_0(this) result(jresult)
    class(ImageUnifierProperties), target :: this
    integer(4) :: jresult
    integer(4) :: jtemp1
    integer(4) :: jtemp2
    class(ImageUnifierCell), pointer :: jtemp3
        jtemp3 => this%jm_getImageUnifierCell_0()
        jtemp1 = this%jm_getColumns_0()
        jtemp2 = jtemp3%jm_getWidth_0()
        jresult = (int(jtemp1, 4) * jtemp2%jm_intValue_0())
        return
  end function

  recursive function ImageUnifierProperties_jm_getHeight_0(this) result(jresult)
    class(ImageUnifierProperties), target :: this
    integer(4) :: jresult
    integer(4) :: jtemp4
    integer(4) :: jtemp5
    class(ImageUnifierCell), pointer :: jtemp6
        jtemp6 => this%jm_getImageUnifierCell_0()
        jtemp4 = this%jm_getRows_0()
        jtemp5 = jtemp6%jm_getHeight_0()
        jresult = (int(jtemp4, 4) * jtemp5%jm_intValue_0())
        return
  end function

  recursive function ImageUnifierProperties_jm_getRows_0(this) result(jresult)
    class(ImageUnifierProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_rows
        return
  end function

  recursive subroutine ImageUnifierProperties_jm_setRows_1(this, j_rows)
    class(ImageUnifierProperties), target :: this
    integer(4), value :: j_rows
        this%f_rows = j_rows
  end subroutine

  recursive function ImageUnifierProperties_jm_getColumns_0(this) result(jresult)
    class(ImageUnifierProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_columns
        return
  end function

  recursive subroutine ImageUnifierProperties_jm_setColumns_1(this, j_columns)
    class(ImageUnifierProperties), target :: this
    integer(4), value :: j_columns
        this%f_columns = j_columns
  end subroutine

  recursive function ImageUnifierProperties_jm_getImageUnifierCell_0(this) result(jresult)
    class(ImageUnifierProperties), target :: this
    class(ImageUnifierCell), pointer :: jresult
        jresult => this%f_imageUnifierCell
        return
  end function

  recursive subroutine ImageUnifierProperties_jm_setImageUnifierCell_1(this, j_imageUnifierCell)
    class(ImageUnifierProperties), target :: this
    class(ImageUnifierCell), target, optional :: j_imageUnifierCell
        this%f_imageUnifierCell => j_imageUnifierCell
  end subroutine
end module ImageUnifierProperties_m

