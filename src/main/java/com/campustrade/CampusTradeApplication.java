package com.campustrade;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Spring Boot 启动类。
 * @SpringBootApplication 相当于三个注解的合体：
 *   - @Configuration：标记这是一个配置类
 *   - @EnableAutoConfiguration：让 Spring Boot 自动配置
 *   - @ComponentScan：扫描当前包及其子包中的所有组件
 */
@SpringBootApplication
public class CampusTradeApplication {

    public static void main(String[] args) {
        SpringApplication.run(CampusTradeApplication.class, args);
    }
}
