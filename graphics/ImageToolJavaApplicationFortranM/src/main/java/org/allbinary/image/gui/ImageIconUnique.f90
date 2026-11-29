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
! package org.allbinary.image.gui
module ImageIconUnique_m
  use JR_m
  use BufferedImage_m
  use ImageIcon_m
  implicit none

  type, extends(ImageIcon) :: ImageIconUnique
    integer(4) :: f_id = 0
  contains
    procedure :: jm_getId_0 => ImageIconUnique_jm_getId_0
    procedure :: jm_setId_1 => ImageIconUnique_jm_setId_1
  end type


contains

  function ImageIconUnique_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageIconUnique), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageIconUnique)
      jresult => object
    end select
  end function

  recursive function ImageIconUnique_jnew_2(j_bufferedImage, j_index) result(this)
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(4), value :: j_index
    class(ImageIconUnique), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageIconUnique'
    
        continue ! super()
        call this%jm_setId_1(j_index)
  end function

  recursive function ImageIconUnique_jm_getId_0(this) result(jresult)
    class(ImageIconUnique), target :: this
    integer(4) :: jresult
        jresult = this%f_id
        return
  end function

  recursive subroutine ImageIconUnique_jm_setId_1(this, j_id)
    class(ImageIconUnique), target :: this
    integer(4), value :: j_id
        this%f_id = j_id
  end subroutine
end module ImageIconUnique_m

