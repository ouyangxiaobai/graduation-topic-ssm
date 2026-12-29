CREATE TABLE IF NOT EXISTS `admin` (
  `admin_id` char(32) NOT NULL COMMENT '主键,管理员id',
  `user_id` char(50) DEFAULT NULL COMMENT '外键,用户id',
  PRIMARY KEY (`admin_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `FK_admin_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `class_info` (
  `class_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `class_name` varchar(30) NOT NULL COMMENT '班级名',
  `grade_id` int(11) DEFAULT NULL COMMENT '外键,年级',
  `subject_id` int(11) DEFAULT NULL COMMENT '外键,专业名',
  PRIMARY KEY (`class_id`),
  KEY `grade_id` (`grade_id`),
  KEY `subject_id` (`subject_id`),
  CONSTRAINT `class_info_ibfk_1` FOREIGN KEY (`grade_id`) REFERENCES `grade` (`grade_id`),
  CONSTRAINT `class_info_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subject` (`subject_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `dabian` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  `dabian_score` int(11) DEFAULT NULL COMMENT '答辩成绩',
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `dabian_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `dept` (
  `dept_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,部门id',
  `dept_name` varchar(50) NOT NULL COMMENT '部门科室名',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `dicts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `value` varchar(50) NOT NULL COMMENT '字典值',
  `name` varchar(50) NOT NULL COMMENT '字典中文',
  `object` varchar(50) NOT NULL COMMENT '表名',
  `field` varchar(50) NOT NULL COMMENT '字段名',
  `ext` varchar(255) DEFAULT '' COMMENT '扩展Json',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COMMENT='数据字典';

CREATE TABLE IF NOT EXISTS `down` (
  `down_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '公共资源下载',
  `down_title` varchar(255) NOT NULL COMMENT '资源标题',
  `down_path` varchar(255) NOT NULL COMMENT '资源下载地址',
  `create_date` datetime DEFAULT NULL COMMENT '创建时间',
  `admin_id` varchar(32) DEFAULT NULL COMMENT '外键,管理员id',
  PRIMARY KEY (`down_id`),
  KEY `admin_id` (`admin_id`),
  CONSTRAINT `down_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `grade` (
  `grade_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `grade_name` varchar(20) NOT NULL COMMENT '年级名',
  PRIMARY KEY (`grade_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `inform` (
  `inform_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,通知公告id',
  `inform_title` varchar(255) NOT NULL COMMENT '通知公告标题',
  `inform_body` text NOT NULL COMMENT '通知公告主体',
  `is_attachment` int(1) DEFAULT 0 COMMENT '是否有附件(0否1有)',
  `attachment_path` varchar(255) DEFAULT NULL COMMENT '附件地址',
  `create_date` datetime DEFAULT NULL COMMENT '创建时间',
  `admin_id` char(32) DEFAULT NULL COMMENT '外键,管理员id',
  PRIMARY KEY (`inform_id`),
  KEY `admin_id` (`admin_id`),
  CONSTRAINT `inform_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `ktbg` (
  `ktbg_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `column1` varchar(255) NOT NULL COMMENT '综述',
  `column2` varchar(255) NOT NULL COMMENT '思路及方法',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  `ktbg_status` int(1) DEFAULT NULL COMMENT '教师评审意见（0未通过，1通过）',
  PRIMARY KEY (`ktbg_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `ktbg_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `lunwen` (
  `lunwen_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `lunwen_name` varchar(20) NOT NULL COMMENT '论文名',
  `lunwen_path` varchar(255) NOT NULL COMMENT '论文上传路径',
  `lunwen_date` datetime DEFAULT NULL COMMENT '论文上传时间',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  `lunwen_status` int(1) DEFAULT NULL COMMENT '论文被审核之后的状态(0退回修改1评审打分)',
  PRIMARY KEY (`lunwen_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `lunwen_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `mangsheng` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  `mangsheng_evaluate` varchar(255) DEFAULT NULL COMMENT '盲审结论',
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `mangsheng_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `mdb` (
  `mdb_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,免答辩id',
  `column1` varchar(255) DEFAULT NULL COMMENT '申请理由',
  `column2` varchar(255) DEFAULT NULL COMMENT '教师意见',
  `column3` varchar(255) DEFAULT NULL COMMENT '学校学位委员会意见',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  `mdb_status` int(1) DEFAULT NULL COMMENT '免答辩状态(0不允许1允许)',
  PRIMARY KEY (`mdb_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `mdb_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `message` (
  `message_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,消息id',
  `message_body` varchar(255) NOT NULL COMMENT '消息内容',
  `message_type` int(1) NOT NULL COMMENT '消息类型(0留言1通知)',
  `teacher_id` char(32) DEFAULT NULL COMMENT '外键,导师id',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  `create_date` datetime DEFAULT NULL COMMENT '创建时间',
  `response_date` datetime DEFAULT NULL COMMENT '回复时间',
  PRIMARY KEY (`message_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `message_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`teacher_id`),
  CONSTRAINT `message_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `project` (
  `project_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,课题id',
  `project_name` varchar(50) NOT NULL COMMENT '课题名',
  `project_describe` varchar(255) DEFAULT NULL COMMENT '课题表述',
  `project_from_id` int(11) DEFAULT NULL COMMENT '外键,课题来源',
  `teacher_id` char(32) DEFAULT NULL COMMENT '外键,导师id',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  PRIMARY KEY (`project_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `student_id` (`student_id`),
  KEY `project_from_id` (`project_from_id`),
  CONSTRAINT `project_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`teacher_id`),
  CONSTRAINT `project_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`),
  CONSTRAINT `project_ibfk_3` FOREIGN KEY (`project_from_id`) REFERENCES `project_from` (`project_from_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `project_from` (
  `project_from_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `project_from_name` varchar(20) NOT NULL COMMENT '课题来源(教师建议 学生拟定 企业和社会征集 科研单位提供)',
  PRIMARY KEY (`project_from_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `roles` (
  `roles_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,角色id',
  `roles_name` char(10) NOT NULL COMMENT '角色名（导师，学生，管理员，超级管理员）',
  PRIMARY KEY (`roles_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `student` (
  `student_id` char(32) NOT NULL COMMENT '主键,学生id',
  `project_num` int(1) DEFAULT 0 COMMENT '课题数,只能选择一个课题',
  `good_boy` int(1) DEFAULT NULL COMMENT '是否免答辩(0否1是)',
  `project_id` int(11) DEFAULT NULL COMMENT '外键,课题',
  `teacher_id` char(32) DEFAULT NULL COMMENT '外键,导师id',
  `user_id` char(32) DEFAULT NULL COMMENT '外键,用户id',
  `class_id` int(11) DEFAULT NULL COMMENT '外键,班级id',
  `student_score` int(11) DEFAULT NULL COMMENT '成绩',
  `teacher_evaluate` varchar(255) DEFAULT NULL COMMENT '导师评语(成绩评价)',
  `yansou_team_id` int(11) DEFAULT NULL COMMENT '外键,验收小组id',
  PRIMARY KEY (`student_id`),
  KEY `user_id` (`user_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `project_id` (`project_id`),
  KEY `class_id` (`class_id`),
  KEY `yansou_team_id` (`yansou_team_id`),
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `student_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`teacher_id`),
  CONSTRAINT `student_ibfk_3` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`),
  CONSTRAINT `student_ibfk_5` FOREIGN KEY (`class_id`) REFERENCES `class_info` (`class_id`),
  CONSTRAINT `student_ibfk_6` FOREIGN KEY (`yansou_team_id`) REFERENCES `yansou_team` (`yansou_team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `subject` (
  `subject_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `subject_name` varchar(30) NOT NULL COMMENT '专业名',
  PRIMARY KEY (`subject_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `teacher` (
  `teacher_id` char(32) NOT NULL COMMENT '主键,导师id',
  `teacher_describe` varchar(255) DEFAULT NULL COMMENT '导师描述',
  `teacher_project_num` char(255) DEFAULT NULL COMMENT '导师出题数,限制在8个',
  `user_id` char(50) DEFAULT NULL COMMENT '外键,用户id',
  `dept_id` int(11) DEFAULT NULL COMMENT '外键,部门id',
  `zhicheng` char(20) DEFAULT NULL COMMENT '职称',
  PRIMARY KEY (`teacher_id`),
  KEY `user_id` (`user_id`),
  KEY `dept_id` (`dept_id`),
  CONSTRAINT `FK_teacher_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `teacher_ibfk_2` FOREIGN KEY (`dept_id`) REFERENCES `dept` (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `user` (
  `user_id` char(32) NOT NULL COMMENT '主键,用户id',
  `user_name` varchar(20) NOT NULL COMMENT '用户名',
  `user_account` varchar(20) NOT NULL COMMENT '用户登录账号',
  `user_password` varchar(50) NOT NULL COMMENT '密码',
  `user_tel` char(12) DEFAULT NULL COMMENT '用户电话号',
  `user_gender` int(1) DEFAULT NULL COMMENT '性别(0女1男)',
  `user_portrait` varchar(255) DEFAULT NULL COMMENT '头像图片路径',
  `user_roles` int(11) DEFAULT NULL COMMENT '外键,用户角色(导师，学生，管理员，超级管理员）',
  PRIMARY KEY (`user_id`),
  KEY `user_roles` (`user_roles`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`user_roles`) REFERENCES `roles` (`roles_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `work_time` (
  `work_time_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `work_time_info` varchar(20) NOT NULL COMMENT '描述',
  `work_time_start` date NOT NULL COMMENT '开始时间',
  `work_time_end` date NOT NULL COMMENT '结束时间',
  PRIMARY KEY (`work_time_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `yansou_teacher` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `yansou_team_id` int(11) NOT NULL COMMENT '外键,验收组id',
  `teacher_id` char(32) NOT NULL COMMENT '外键,教师id',
  `is_leader` int(1) NOT NULL COMMENT '是否为组长(0否1是)',
  PRIMARY KEY (`id`),
  KEY `yansou_team_id` (`yansou_team_id`),
  KEY `teacher_id` (`teacher_id`),
  CONSTRAINT `yansou_teacher_ibfk_1` FOREIGN KEY (`yansou_team_id`) REFERENCES `yansou_team` (`yansou_team_id`),
  CONSTRAINT `yansou_teacher_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`teacher_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `yansou_team` (
  `yansou_team_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,id',
  `yansou_team_name` varchar(20) NOT NULL COMMENT '验收小组编号',
  PRIMARY KEY (`yansou_team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `zqjc` (
  `zqjc_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键,中期检查表id',
  `column1` varchar(255) NOT NULL COMMENT '已完成内容',
  `column2` varchar(255) DEFAULT NULL COMMENT '未完成内容及原因',
  `column3` varchar(255) DEFAULT NULL COMMENT '指导老师意见',
  `column4` varchar(255) DEFAULT NULL COMMENT '备注',
  `student_id` char(32) DEFAULT NULL COMMENT '外键,学生id',
  PRIMARY KEY (`zqjc_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `zqjc_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;