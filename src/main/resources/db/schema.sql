-- =============================================
-- 校园二手交易平台 - 建表脚本
-- =============================================

-- 1. 用户表
CREATE TABLE IF NOT EXISTS t_user (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    student_no    VARCHAR(20)  NOT NULL UNIQUE       COMMENT '学号',
    nickname      VARCHAR(50)  NOT NULL              COMMENT '昵称',
    password      VARCHAR(200) NOT NULL              COMMENT '登录密码（加密存储）',
    phone         VARCHAR(20)                        COMMENT '手机号',
    avatar        VARCHAR(500)                       COMMENT '头像URL',
    role          VARCHAR(10)  NOT NULL DEFAULT 'USER' COMMENT '角色：USER/ADMIN',
    status        TINYINT      NOT NULL DEFAULT 1    COMMENT '状态：1正常 0禁用',
    create_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
    update_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 2. 商品分类表
CREATE TABLE IF NOT EXISTS t_category (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '分类ID',
    name          VARCHAR(50)  NOT NULL UNIQUE        COMMENT '分类名称',
    sort_order    INT          NOT NULL DEFAULT 0     COMMENT '排序号',
    create_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
);

-- 3. 商品表
CREATE TABLE IF NOT EXISTS t_product (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '商品ID',
    title         VARCHAR(100) NOT NULL               COMMENT '商品标题',
    description   TEXT                                COMMENT '商品描述',
    price         DECIMAL(10,2) NOT NULL              COMMENT '售价',
    original_price DECIMAL(10,2)                      COMMENT '原价（选填）',
    images        TEXT                                COMMENT '商品图片，多个用逗号分隔',
    category_id   BIGINT       NOT NULL               COMMENT '所属分类ID',
    seller_id     BIGINT       NOT NULL               COMMENT '卖家ID',
    status        TINYINT      NOT NULL DEFAULT 1    COMMENT '状态：1在售 2已售 3下架',
    view_count    INT          NOT NULL DEFAULT 0     COMMENT '浏览次数',
    create_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    update_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 4. 交易订单表
CREATE TABLE IF NOT EXISTS t_order (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '订单ID',
    order_no      VARCHAR(32)  NOT NULL UNIQUE        COMMENT '订单编号',
    product_id    BIGINT       NOT NULL               COMMENT '商品ID',
    buyer_id      BIGINT       NOT NULL               COMMENT '买家ID',
    seller_id     BIGINT       NOT NULL               COMMENT '卖家ID',
    amount        DECIMAL(10,2) NOT NULL              COMMENT '成交金额',
    status        TINYINT      NOT NULL DEFAULT 1    COMMENT '状态：1待确认 2已完成 3已取消',
    remark        VARCHAR(500)                        COMMENT '买家备注',
    create_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '下单时间',
    update_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 5. 私信表
CREATE TABLE IF NOT EXISTS t_message (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '消息ID',
    from_user_id  BIGINT       NOT NULL               COMMENT '发送方',
    to_user_id    BIGINT       NOT NULL               COMMENT '接收方',
    content       TEXT         NOT NULL               COMMENT '消息内容',
    is_read       TINYINT      NOT NULL DEFAULT 0    COMMENT '是否已读：0未读 1已读',
    create_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间'
);
