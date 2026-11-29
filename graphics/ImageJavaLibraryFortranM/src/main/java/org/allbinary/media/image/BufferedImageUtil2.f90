! Generated Code Do Not Modify
! package org.allbinary.media.image
module BufferedImageUtil2_m
  use JR_m
  use BufferedImage_m
  use ImageUtil_m
  use Graphics2D_m
  implicit none

  type, extends(JObject) :: BufferedImageUtil2
    class(ImageUtil), pointer :: f_imageUtil => null()
  contains
    procedure :: jm_createSpriteImage_1 => BufferedImageUtil2_jm_createSpriteImage_1
  end type

  class(BufferedImageUtil2), pointer, save :: BufferedImageUtil2_jcell_instance => null()
  logical, save :: BufferedImageUtil2_jset_instance = .false.

contains

  function BufferedImageUtil2_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImageUtil2), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImageUtil2)
      jresult => object
    end select
  end function

  function BufferedImageUtil2_jstatic_instance() result(jresult)
    class(BufferedImageUtil2), pointer :: jresult
    if (.not. BufferedImageUtil2_jset_instance) then
      BufferedImageUtil2_jset_instance = .true.
      BufferedImageUtil2_jcell_instance => BufferedImageUtil2_jnew_0()
    end if
    jresult => BufferedImageUtil2_jcell_instance
  end function

  subroutine BufferedImageUtil2_jsetstatic_instance(jvalue)
    class(BufferedImageUtil2), target, optional :: jvalue
    BufferedImageUtil2_jset_instance = .true.
    if (present(jvalue)) then
      BufferedImageUtil2_jcell_instance => jvalue
    else
      BufferedImageUtil2_jcell_instance => null()
    end if
  end subroutine

  function BufferedImageUtil2_jnew_0() result(this)
    class(BufferedImageUtil2), pointer :: this
    allocate(this)
    this%jclass = 'BufferedImageUtil2'
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
  end function

  recursive function BufferedImageUtil2_jm_getInstance_0() result(jresult)
    class(BufferedImageUtil2), pointer :: jresult
        jresult => BufferedImageUtil2_jstatic_instance()
        return
  end function

  recursive function BufferedImageUtil2_jm_createSpriteImage_1(this, j_bufferedImageArray) result(jresult)
    class(BufferedImageUtil2), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    class(BufferedImage), pointer :: jresult
    integer(4) :: j_columns
    integer(4) :: j_max
    integer(4) :: j_rows
    class(BufferedImage), pointer :: j_bufferedImage
    class(Graphics2D), pointer :: j_g
    integer(4) :: j_columnIndex
    integer(4) :: j_rowIndex
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_columns = size(j_bufferedImageArray, 1)
        j_max = j_columns
        j_rows = 0
        if ((size(j_bufferedImageArray, 1) < j_columns)) then
            j_columns = size(j_bufferedImageArray, 1)
        end if
        j_rows = ((size(j_bufferedImageArray, 1) / j_columns))
        if ((mod(size(j_bufferedImageArray, 1), j_columns) /= 0)) then
            j_rows = j_rows + 1
        end if
        associate (jstaticref1 => BufferedImage_jcast(j_bufferedImageArray((0) + 1)%v))
        j_bufferedImage => this%f_imageUtil%jm_create_2((jstaticref1%jm_getWidth_1(null()) * j_columns), (jstaticref1%jm_getHeight_1(null()) * j_rows))
        end associate
        j_g => j_bufferedImage%jm_createGraphics_0()
        j_columnIndex = 0
        j_rowIndex = 0
        j_index = 0
        do while ((j_index < size(j_bufferedImageArray, 1)))
            if ((((j_index / j_max) /= 0) .and. (mod(j_index, j_max) == 0))) then
                j_rowIndex = j_rowIndex + 1
                j_columnIndex = 0
            end if
            associate (jstaticref2 => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v))
            call j_g%jm_drawImage_6(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), (jstaticref2%jm_getWidth_1(null()) * j_columnIndex), (jstaticref2%jm_getHeight_1(null()) * j_rowIndex), jstaticref2%jm_getWidth_1(null()), jstaticref2%jm_getHeight_1(null()), null())
            end associate
            j_columnIndex = j_columnIndex + 1
            j_index = j_index + 1
        end do
        call j_g%jm_dispose_0()
        jresult => j_bufferedImage
        return
  end function
end module BufferedImageUtil2_m

