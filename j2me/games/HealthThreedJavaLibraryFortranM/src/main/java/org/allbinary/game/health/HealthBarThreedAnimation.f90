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
! package org.allbinary.game.health
module HealthBarThreedAnimation_m
  use JR_m
  use GL10_m
  use Graphics_m
  use ColorBufferList_m
  use Number3dBufferList_m
  use Rectangle_m
  use Number3d_m
  use OpenGLESGraphics_m
  use Object3dProcessor_m
  use Object3dProcessorUtil_m
  use BasicColorFactory_m
  use AllBinaryLayer_m
  use ViewPositionBase_m
  use HealthBarAnimation_m
  implicit none

  type, extends(HealthBarAnimation) :: HealthBarThreedAnimation
    class(Rectangle), pointer :: f_rectangle => null()
    class(Object3dProcessor), pointer :: f_object3dProcessor => null()
  contains
    procedure :: jm_updateColor_0 => HealthBarThreedAnimation_jm_updateColor_0
    procedure :: jm_updateSize_0 => HealthBarThreedAnimation_jm_updateSize_0
    procedure :: jm_onHealthChange_1 => HealthBarThreedAnimation_jm_onHealthChange_1
    procedure :: jm_paintThreedXYZ_4 => HealthBarThreedAnimation_jm_paintThreedXYZ_4
  end type


contains

  function HealthBarThreedAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HealthBarThreedAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HealthBarThreedAnimation)
      jresult => object
    end select
  end function

  recursive function HealthBarThreedAnimation_jnew_2(j_layerInterface, j_location) result(this)
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4), value :: j_location
    class(HealthBarThreedAnimation), pointer :: this
    class(Object3dProcessorUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HealthBarThreedAnimation'
    
    this%f_basicColorFactory => BasicColorFactory_jm_getInstance_0()
    jtemp5 => Object3dProcessorUtil_jm_getInstance_0()
    this%f_object3dProcessor => jtemp5%jm_getInstanceObject3dProcessor_0()
        continue ! super()
        this%f_basicColor => this%f_basicColorFactory%f_GREEN
        this%f_colorP = this%f_basicColor%jm_intValue_0()
        this%f_rectangle => Rectangle_jnew_5(real(0, 4), real(0, 4), 1, 1, this%f_basicColor)
        call this%f_rectangle%jm_setDoubleSidedEnabled_1(.true.)
        call this%f_rectangle%jm_setNormalsEnabled_1(.false.)
        call this%f_rectangle%jm_setTexturesEnabled_1(.false.)
  end function

  recursive subroutine HealthBarThreedAnimation_jm_updateColor_0(this)
    class(HealthBarThreedAnimation), target :: this
    class(ColorBufferList), pointer :: j_colorBufferList
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => this%f_rectangle%jm_getVertices_0()
        j_colorBufferList => jtemp1%jm_getColor4BufferList_0()
        j_size = j_colorBufferList%jm_size_0()
        j_index = j_size
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= 0))) exit
            call j_colorBufferList%jm_set_2(j_index, this%f_basicColor)
        end do
  end subroutine

  recursive subroutine HealthBarThreedAnimation_jm_updateSize_0(this)
    class(HealthBarThreedAnimation), target :: this
    class(Number3dBufferList), pointer :: j_number3dBufferList
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4) :: j_segsH
    integer(4) :: j_segsW
    integer(4) :: j_row
    integer(4) :: j_col
    real(4) :: j_w
    real(4) :: j_h
    real(4) :: j_width5
    real(4) :: j_height5
    integer(4) :: j_index
    class(JObject), pointer :: jtemp3
    integer(4) :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => this%f_rectangle%jm_getVertices_0()
        j_number3dBufferList => jtemp3%jm_getPointsOnFacesNumber3dBufferList_0()
        j_width = this%f_x2
        j_height = (this%f_thickness * 2)
        j_segsH = 1
        j_segsW = 1
        continue
        continue
        j_w = real((j_width / j_segsW), 4)
        j_h = real((j_height / j_segsH), 4)
        j_width5 = (real(j_width, 4) / 2.0)
        j_height5 = (real(j_height, 4) / 2.0)
        j_index = 0
        j_row = 0
        do while ((j_row <= j_segsH))
            j_col = 0
            do while ((j_col <= j_segsW))
                jtemp4 = j_index
                j_index = j_index + 1
                call j_number3dBufferList%jm_set_4(jtemp4, ((real(j_col, 4) * j_w) - j_width5), ((real(j_row, 4) * j_h) - j_height5), 0.0)
                j_col = j_col + 1
            end do
            j_row = j_row + 1
        end do
  end subroutine

  recursive subroutine HealthBarThreedAnimation_jm_onHealthChange_1(this, j_newX2)
    class(HealthBarThreedAnimation), target :: this
    integer(4), value :: j_newX2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%HealthBarAnimation%jm_onHealthChange_1(j_newX2)
        call this%jm_updateColor_0()
        call this%jm_updateSize_0()
  end subroutine

  recursive subroutine HealthBarThreedAnimation_jm_paintThreedXYZ_4(this, j_graphics, j_x, j_y, j_z)
    class(HealthBarThreedAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(OpenGLESGraphics), pointer :: j_openGLESGraphics
    class(GL10), pointer :: j_gl
    class(ViewPositionBase), pointer :: j_viewPosition
    class(Number3d), pointer :: j_positionNumber3d
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_openGLESGraphics => OpenGLESGraphics_jcast(j_graphics)
        j_gl => j_openGLESGraphics%jm_getGl10_0()
        j_viewPosition => this%f_allbinaryLayer%jm_getViewPosition_0()
        j_positionNumber3d => this%f_rectangle%jm_getPosition_0()
        j_positionNumber3d%f_x = (-(real(j_viewPosition%jm_getX_0(), 4)))
        j_positionNumber3d%f_z = (-(real(j_viewPosition%jm_getY_0(), 4)))
        j_positionNumber3d%f_y = real((j_viewPosition%jm_getZ_0() + this%f_allbinaryLayer%jm_getHeight_0()), 4)
        call this%f_object3dProcessor%jm_drawObject_2(j_gl, this%f_rectangle)
  end subroutine
end module HealthBarThreedAnimation_m

