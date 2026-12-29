package cn.lynu.mapper;

import cn.lynu.model.StudentVO;
import cn.lynu.model.StudentVOExample;
import java.util.List;
import org.apache.ibatis.annotations.Param;

public interface StudentVOMapper {
    long countByExample(StudentVOExample example);

    int deleteByExample(StudentVOExample example);

    int deleteByPrimaryKey(String studentId);

    int insert(StudentVO record);

    int insertSelective(StudentVO record);

    List<StudentVO> selectByExample(StudentVOExample example);

    StudentVO selectByPrimaryKey(String studentId);

    int updateByExampleSelective(@Param("record") StudentVO record, @Param("example") StudentVOExample example);

    int updateByExample(@Param("record") StudentVO record, @Param("example") StudentVOExample example);

    int updateByPrimaryKeySelective(StudentVO record);

    int updateByPrimaryKey(StudentVO record);
}