! Generated Code Do Not Modify
! package org.allbinary.animation
module PolygonRasterizer_m
  use JR_m
  use PathParser_m
  use FixedPoint_m
  implicit none

  type, extends(JObject) :: PolygonRasterizer
  contains
    procedure :: jm_getPixelBuffer_6 => PolygonRasterizer_jm_getPixelBuffer_6
    procedure :: jm_fillPolygon_7 => PolygonRasterizer_jm_fillPolygon_7
    procedure :: jm_main_1 => PolygonRasterizer_jm_main_1
  end type

  class(PolygonRasterizer), pointer, save :: PolygonRasterizer_jcell_instance => null()
  logical, save :: PolygonRasterizer_jset_instance = .false.

contains

  function PolygonRasterizer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PolygonRasterizer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PolygonRasterizer)
      jresult => object
    end select
  end function

  function PolygonRasterizer_jstatic_instance() result(jresult)
    class(PolygonRasterizer), pointer :: jresult
    if (.not. PolygonRasterizer_jset_instance) then
      PolygonRasterizer_jset_instance = .true.
      PolygonRasterizer_jcell_instance => PolygonRasterizer_jnew_0()
    end if
    jresult => PolygonRasterizer_jcell_instance
  end function

  subroutine PolygonRasterizer_jsetstatic_instance(jvalue)
    class(PolygonRasterizer), target, optional :: jvalue
    PolygonRasterizer_jset_instance = .true.
    if (present(jvalue)) then
      PolygonRasterizer_jcell_instance => jvalue
    else
      PolygonRasterizer_jcell_instance => null()
    end if
  end subroutine

  function PolygonRasterizer_jnew_0() result(this)
    class(PolygonRasterizer), pointer :: this
    allocate(this)
    this%jclass = 'PolygonRasterizer'
  end function

  recursive function PolygonRasterizer_jm_getInstance_0() result(jresult)
    class(PolygonRasterizer), pointer :: jresult
        jresult => PolygonRasterizer_jstatic_instance()
        return
  end function

  recursive function PolygonRasterizer_jm_getPixelBuffer_6(this, j_svgPath, j_pathX, j_pathY, j_pixelBuffer, j_width, j_height) result(jresult)
    class(PolygonRasterizer), target :: this
    character(len=*), intent(in) :: j_svgPath
    integer(4) :: j_pathX(:)
    integer(4) :: j_pathY(:)
    integer(4) :: j_pixelBuffer(:)
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), allocatable :: jresult(:)
    integer(4) :: j_pointCount
    integer(4) :: j_i
    class(PolygonRasterizer), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_pointCount = PathParser_jm_parsePath_4(j_svgPath, j_pathX, j_pathY, size(j_pathX, 1))
        j_i = 0
        do while ((j_i < size(j_pixelBuffer, 1)))
            j_pixelBuffer((j_i) + 1) = int(z'FFFFFFFF', 4)
            j_i = j_i + 1
        end do
        jtemp1 => PolygonRasterizer_jm_getInstance_0()
        call jtemp1%jm_fillPolygon_7(j_pathX, j_pathY, j_pointCount, j_pixelBuffer, j_width, j_height, int(z'FFFF00FF', 4))
        jresult = j_pixelBuffer
        return
  end function

  recursive subroutine PolygonRasterizer_jm_fillPolygon_7(this, j_polyX, j_polyY, j_numPoints, j_buffer, j_width, j_height, j_colorRGB)
    class(PolygonRasterizer), target :: this
    integer(4) :: j_polyX(:)
    integer(4) :: j_polyY(:)
    integer(4), value :: j_numPoints
    integer(4) :: j_buffer(:)
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_colorRGB
    class(FixedPoint), pointer :: j_fixedPoint
    integer(4), allocatable :: j_x(:)
    integer(4), allocatable :: j_y(:)
    integer(4) :: j_minY
    integer(4) :: j_maxY
    integer(4) :: j_i
    integer(4), allocatable :: j_scanlineX(:)
    integer(4) :: j_intersectCount
    integer(4) :: j_next
    integer(4) :: j_x1
    integer(4) :: j_y1
    integer(4) :: j_x2
    integer(4) :: j_y2
    integer(4) :: j_interX
    integer(4) :: j_temp
    integer(4) :: j_j
    integer(4) :: j_startX
    integer(4) :: j_endX
    integer(4) :: j_rowOffset
    integer(4) :: j_pixelX
    integer(4) :: j_scanY
    integer(4) :: jtemp2
        if ((j_numPoints < 3)) then
            return
        end if
        j_fixedPoint => FixedPoint_jm_getInstance_0()
        j_x = JR_newIntArray(j_numPoints)
        j_y = JR_newIntArray(j_numPoints)
        j_minY = j_height
        j_maxY = 0
        j_i = 0
        do while ((j_i < j_numPoints))
            j_x((j_i) + 1) = j_fixedPoint%jm_toInt_1(j_polyX((j_i) + 1))
            j_y((j_i) + 1) = j_fixedPoint%jm_toInt_1(j_polyY((j_i) + 1))
            if ((j_y((j_i) + 1) < j_minY)) then
                j_minY = j_y((j_i) + 1)
            end if
            if ((j_y((j_i) + 1) > j_maxY)) then
                j_maxY = j_y((j_i) + 1)
            end if
            j_i = j_i + 1
        end do
        if ((j_minY < 0)) then
            j_minY = 0
        end if
        if ((j_maxY >= j_height)) then
            j_maxY = (j_height - 1)
        end if
        j_scanlineX = JR_newIntArray(j_numPoints)
        j_scanY = j_minY
        do while ((j_scanY <= j_maxY))
            j_intersectCount = 0
            j_i = 0
            do while ((j_i < j_numPoints))
                j_next = mod(((j_i + 1)), j_numPoints)
                j_x1 = j_x((j_i) + 1)
                j_y1 = j_y((j_i) + 1)
                j_x2 = j_x((j_next) + 1)
                j_y2 = j_y((j_next) + 1)
                if (((((j_y1 < j_scanY) .and. (j_y2 >= j_scanY))) .or. (((j_y2 < j_scanY) .and. (j_y1 >= j_scanY))))) then
                    if ((j_y2 /= j_y1)) then
                        j_interX = (j_x1 + ((((j_scanY - j_y1)) * ((j_x2 - j_x1))) / ((j_y2 - j_y1))))
                        jtemp2 = j_intersectCount
                        j_intersectCount = j_intersectCount + 1
                        j_scanlineX((jtemp2) + 1) = j_interX
                    end if
                end if
                j_i = j_i + 1
            end do
            j_i = 0
            do while ((j_i < (j_intersectCount - 1)))
                j_j = (j_i + 1)
                do while ((j_j < j_intersectCount))
                    if ((j_scanlineX((j_i) + 1) > j_scanlineX((j_j) + 1))) then
                        j_temp = j_scanlineX((j_i) + 1)
                        j_scanlineX((j_i) + 1) = j_scanlineX((j_j) + 1)
                        j_scanlineX((j_j) + 1) = j_temp
                    end if
                    j_j = j_j + 1
                end do
                j_i = j_i + 1
            end do
            j_i = 0
            do while ((j_i < j_intersectCount))
                if (((j_i + 1) >= j_intersectCount)) then
                    exit
                end if
                j_startX = j_scanlineX((j_i) + 1)
                j_endX = j_scanlineX(((j_i + 1)) + 1)
                if ((j_startX < 0)) then
                    j_startX = 0
                end if
                if ((j_endX >= j_width)) then
                    j_endX = (j_width - 1)
                end if
                j_rowOffset = (j_scanY * j_width)
                j_pixelX = j_startX
                do while ((j_pixelX <= j_endX))
                    j_buffer(((j_rowOffset + j_pixelX)) + 1) = j_colorRGB
                    j_pixelX = j_pixelX + 1
                end do
                j_i = (j_i + 2)
            end do
            j_scanY = j_scanY + 1
        end do
  end subroutine

  recursive subroutine PolygonRasterizer_jm_main_1(this, j_args)
    class(PolygonRasterizer), target :: this
    type(JString) :: j_args(:)
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4), allocatable :: j_pathX(:)
    integer(4), allocatable :: j_pathY(:)
    integer(4), allocatable :: j_pixelBuffer(:)
    character(len=:), allocatable :: j_svgPath
    class(PolygonRasterizer), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_width = 100
        j_height = 100
        j_pathX = JR_newIntArray(200)
        j_pathY = JR_newIntArray(200)
        j_pixelBuffer = JR_newIntArray((j_width * j_height))
        j_svgPath = 'M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z'
        jtemp3 => PolygonRasterizer_jm_getInstance_0()
        jdiscardIntArray = jtemp3%jm_getPixelBuffer_6(j_svgPath, j_pathX, j_pathY, j_pixelBuffer, j_width, j_height)
  end subroutine
end module PolygonRasterizer_m

