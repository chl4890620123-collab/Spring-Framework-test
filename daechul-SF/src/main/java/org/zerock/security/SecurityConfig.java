package org.zerock.security;

import javax.sql.DataSource;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.rememberme.JdbcTokenRepositoryImpl;
import org.springframework.security.web.authentication.rememberme.PersistentTokenRepository;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Configuration
@Log4j2
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final DataSource dataSource;
    private final UserDetailsService userDetailsService;

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        
        log.info("------------------- Security Config (List Open, View Locked) -------------------");     
        
        http.authorizeHttpRequests(auth -> {
            
            // 1. 관리자 페이지 설정
            auth.requestMatchers(new AntPathRequestMatcher("/admin/**")).hasRole("ADMIN");
            
            // 2. 기초적인 접근 허용 (로그인/회원가입, 정적 리소스)
            auth.requestMatchers(new AntPathRequestMatcher("/member/**")).permitAll(); 
            auth.requestMatchers(new AntPathRequestMatcher("/resources/**")).permitAll();
            auth.requestMatchers(new AntPathRequestMatcher("/static/**")).permitAll();
            auth.requestMatchers(new AntPathRequestMatcher("/css/**")).permitAll();
            auth.requestMatchers(new AntPathRequestMatcher("/js/**")).permitAll();
            // (1) 게시판 "목록"은 누구나 볼 수 있음 (permitAll)
            auth.requestMatchers(new AntPathRequestMatcher("/board/list")).permitAll();
            // (2) 그 외 게시판 기능(상세보기, 글쓰기, 수정 등)은 전부 로그인 필수!
            auth.requestMatchers(new AntPathRequestMatcher("/board/**")).authenticated();

       
            
            // 3. 나머지 요청 허용
            auth.anyRequest().permitAll(); 
        });
        
        // 폼 로그인 설정
        http.formLogin(form -> {
            form.loginPage("/member/login");
            form.loginProcessingUrl("/member/login");
            form.successHandler(new CustomLoginSuccessHandler()); // 로그인 후 원래 가려던 곳(글 상세보기 등)으로 자동 이동
            form.failureUrl("/member/login?error=true");
            form.permitAll();
        });
        
        // 자동 로그인
        http.rememberMe(remember -> {
            remember.key("zerock");
            remember.tokenRepository(persistentTokenRepository());
            remember.tokenValiditySeconds(60*60*24*30); // 30일
            remember.userDetailsService(userDetailsService);
        });
        
        // 로그아웃 설정
        http.logout(logout -> {
            logout.logoutUrl("/member/logout");
            logout.logoutSuccessUrl("/board/list"); 
            logout.deleteCookies("JSESSIONID", "remember-me");          
        });     
        
        http.csrf(csrf -> csrf.disable());
        
        http.exceptionHandling(ex -> {
            ex.accessDeniedHandler(new Custom403Handler());
        });
        
        return http.build();
    }
    
    @Bean
    public PersistentTokenRepository persistentTokenRepository() {
        JdbcTokenRepositoryImpl repo = new JdbcTokenRepositoryImpl();
        repo.setDataSource(dataSource);
        return repo;
    }
}