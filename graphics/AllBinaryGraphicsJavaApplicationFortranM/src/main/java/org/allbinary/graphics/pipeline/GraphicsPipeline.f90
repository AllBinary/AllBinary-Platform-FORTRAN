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
! package org.allbinary.graphics.pipeline
module GraphicsPipeline_m
  use JR_m
  use GPoint_m
  use PointFactory_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicGraphicsPipeline_m
  implicit none

  type, extends(BasicGraphicsPipeline) :: GraphicsPipeline
  contains
    procedure :: jm_rotateTheta_1 => GraphicsPipeline_jm_rotateTheta_1
  end type


contains

  function GraphicsPipeline_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicsPipeline), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicsPipeline)
      jresult => object
    end select
  end function

  recursive function GraphicsPipeline_jnew_1(j_points) result(this)
    class(BasicArrayList), target, optional :: j_points
    class(GraphicsPipeline), pointer :: this
    allocate(this)
    this%jclass = 'GraphicsPipeline'
        continue ! super()
  end function

  recursive subroutine GraphicsPipeline_jm_rotateTheta_1(this, j_aTheta)
    class(GraphicsPipeline), target :: this
    real(8), value :: j_aTheta
    class(BasicArrayList), pointer :: j_newVector
    integer(4) :: j_size
    class(GPoint), pointer :: j_secondPoint
    real(8) :: j_secondX
    real(8) :: j_secondY
    class(GPoint), pointer :: j_point
    integer(4) :: j_index
    class(PointFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newVector => BasicArrayListD_jnew_0()
        j_size = this%f_pointBasicArrayList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_secondPoint => GPoint_jcast(this%f_pointBasicArrayList%jm_get_1(j_index))
            j_secondX = (((real(j_secondPoint%jm_getX_0(), 8) * cos(j_aTheta))) - ((real(j_secondPoint%jm_getY_0(), 8) * sin(j_aTheta))))
            j_secondY = (((real(j_secondPoint%jm_getX_0(), 8) * sin(j_aTheta))) + ((real(j_secondPoint%jm_getY_0(), 8) * cos(j_aTheta))))
            jtemp1 => PointFactory_jm_getInstance_0()
            j_point => jtemp1%jm_createXY_2((JR_d2i(real(j_secondX, 8))), (JR_d2i(real(j_secondY, 8))))
            jdiscardBoolean = j_newVector%jm_add_1(j_point)
            j_index = j_index + 1
        end do
        this%f_pointBasicArrayList => j_newVector
  end subroutine
end module GraphicsPipeline_m

