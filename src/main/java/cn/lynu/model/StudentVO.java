package cn.lynu.model;

import java.io.Serializable;

/**
 * @author 
 */
public class StudentVO implements Serializable {
    /**
     * 主键,学生id
     */
    private String studentId;

    /**
     * 课题数,只能选择一个课题
     */
    private Integer projectNum;

    /**
     * 是否免答辩(0否1是)
     */
    private Integer goodBoy;

    /**
     * 外键,课题
     */
    private Integer projectId;

    /**
     * 外键,导师id
     */
    private String teacherId;

    /**
     * 外键,用户id
     */
    private String userId;

    /**
     * 外键,班级id
     */
    private Integer classId;

    /**
     * 成绩
     */
    private Integer studentScore;

    /**
     * 导师评语(成绩评价)
     */
    private String teacherEvaluate;

    /**
     * 外键,验收小组id
     */
    private Integer yansouTeamId;

    private static final long serialVersionUID = 1L;

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public Integer getProjectNum() {
        return projectNum;
    }

    public void setProjectNum(Integer projectNum) {
        this.projectNum = projectNum;
    }

    public Integer getGoodBoy() {
        return goodBoy;
    }

    public void setGoodBoy(Integer goodBoy) {
        this.goodBoy = goodBoy;
    }

    public Integer getProjectId() {
        return projectId;
    }

    public void setProjectId(Integer projectId) {
        this.projectId = projectId;
    }

    public String getTeacherId() {
        return teacherId;
    }

    public void setTeacherId(String teacherId) {
        this.teacherId = teacherId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public Integer getClassId() {
        return classId;
    }

    public void setClassId(Integer classId) {
        this.classId = classId;
    }

    public Integer getStudentScore() {
        return studentScore;
    }

    public void setStudentScore(Integer studentScore) {
        this.studentScore = studentScore;
    }

    public String getTeacherEvaluate() {
        return teacherEvaluate;
    }

    public void setTeacherEvaluate(String teacherEvaluate) {
        this.teacherEvaluate = teacherEvaluate;
    }

    public Integer getYansouTeamId() {
        return yansouTeamId;
    }

    public void setYansouTeamId(Integer yansouTeamId) {
        this.yansouTeamId = yansouTeamId;
    }

    @Override
    public boolean equals(Object that) {
        if (this == that) {
            return true;
        }
        if (that == null) {
            return false;
        }
        if (getClass() != that.getClass()) {
            return false;
        }
        StudentVO other = (StudentVO) that;
        return (this.getStudentId() == null ? other.getStudentId() == null : this.getStudentId().equals(other.getStudentId()))
            && (this.getProjectNum() == null ? other.getProjectNum() == null : this.getProjectNum().equals(other.getProjectNum()))
            && (this.getGoodBoy() == null ? other.getGoodBoy() == null : this.getGoodBoy().equals(other.getGoodBoy()))
            && (this.getProjectId() == null ? other.getProjectId() == null : this.getProjectId().equals(other.getProjectId()))
            && (this.getTeacherId() == null ? other.getTeacherId() == null : this.getTeacherId().equals(other.getTeacherId()))
            && (this.getUserId() == null ? other.getUserId() == null : this.getUserId().equals(other.getUserId()))
            && (this.getClassId() == null ? other.getClassId() == null : this.getClassId().equals(other.getClassId()))
            && (this.getStudentScore() == null ? other.getStudentScore() == null : this.getStudentScore().equals(other.getStudentScore()))
            && (this.getTeacherEvaluate() == null ? other.getTeacherEvaluate() == null : this.getTeacherEvaluate().equals(other.getTeacherEvaluate()))
            && (this.getYansouTeamId() == null ? other.getYansouTeamId() == null : this.getYansouTeamId().equals(other.getYansouTeamId()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getStudentId() == null) ? 0 : getStudentId().hashCode());
        result = prime * result + ((getProjectNum() == null) ? 0 : getProjectNum().hashCode());
        result = prime * result + ((getGoodBoy() == null) ? 0 : getGoodBoy().hashCode());
        result = prime * result + ((getProjectId() == null) ? 0 : getProjectId().hashCode());
        result = prime * result + ((getTeacherId() == null) ? 0 : getTeacherId().hashCode());
        result = prime * result + ((getUserId() == null) ? 0 : getUserId().hashCode());
        result = prime * result + ((getClassId() == null) ? 0 : getClassId().hashCode());
        result = prime * result + ((getStudentScore() == null) ? 0 : getStudentScore().hashCode());
        result = prime * result + ((getTeacherEvaluate() == null) ? 0 : getTeacherEvaluate().hashCode());
        result = prime * result + ((getYansouTeamId() == null) ? 0 : getYansouTeamId().hashCode());
        return result;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", studentId=").append(studentId);
        sb.append(", projectNum=").append(projectNum);
        sb.append(", goodBoy=").append(goodBoy);
        sb.append(", projectId=").append(projectId);
        sb.append(", teacherId=").append(teacherId);
        sb.append(", userId=").append(userId);
        sb.append(", classId=").append(classId);
        sb.append(", studentScore=").append(studentScore);
        sb.append(", teacherEvaluate=").append(teacherEvaluate);
        sb.append(", yansouTeamId=").append(yansouTeamId);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}