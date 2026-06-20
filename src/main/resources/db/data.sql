-- =============================================
-- 校园二手交易平台 - 测试数据
-- =============================================

-- 分类数据
INSERT INTO t_category (name, sort_order) VALUES ('教材教辅', 1);
INSERT INTO t_category (name, sort_order) VALUES ('电子数码', 2);
INSERT INTO t_category (name, sort_order) VALUES ('生活用品', 3);
INSERT INTO t_category (name, sort_order) VALUES ('运动户外', 4);
INSERT INTO t_category (name, sort_order) VALUES ('图书文学', 5);
INSERT INTO t_category (name, sort_order) VALUES ('服装鞋帽', 6);
INSERT INTO t_category (name, sort_order) VALUES ('其他', 7);

-- 用户数据（密码都是 123456，后面会加密）
INSERT INTO t_user (student_no, nickname, password, phone, role) VALUES
('2024001', '张三', '123456', '13800000001', 'USER'),
('2024002', '李四', '123456', '13800000002', 'USER'),
('2024003', '王五', '123456', '13800000003', 'ADMIN');

-- 商品数据
INSERT INTO t_product (title, description, price, original_price, category_id, seller_id, status, view_count) VALUES
('数据结构（C语言版）', '九成新，几乎没有笔记，期末考完出掉', 15.00, 39.00, 1, 1, 1, 120),
('罗技 K380 蓝牙键盘', '用了半年，换了机械键盘所以出，功能完好', 45.00, 129.00, 2, 2, 1, 88),
('宿舍用小台灯', '充电款，三档亮度可调，毕业清仓', 10.00, 35.00, 3, 1, 1, 56),
('瑜伽垫 10mm厚', '体育课买的，就用了几次，几乎全新', 20.00, 49.00, 4, 3, 1, 35),
('高等数学 第七版 上册', '有部分笔记，不影响使用', 8.00, 35.00, 1, 2, 1, 45),
('iPhone 12 手机壳', '全新未拆封，买错了型号', 5.00, 19.00, 2, 3, 1, 22),
('村上春树《挪威的森林》', '正版，看了一遍，书架清仓', 12.00, 36.00, 5, 1, 1, 30);
