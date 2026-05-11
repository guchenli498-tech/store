package com.rabbiter.em.interceptor;

import com.auth0.jwt.JWT;
import com.auth0.jwt.JWTVerifier;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTVerificationException;
import com.rabbiter.em.constants.Constants;
import com.rabbiter.em.constants.RedisConstants;
import com.rabbiter.em.entity.User;
import com.rabbiter.em.exception.ServiceException;
import com.rabbiter.em.service.UserService;
import com.rabbiter.em.utils.UserHolder;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.concurrent.TimeUnit;

/*
第一层拦截器，验证用户token,把redis中的user存到threadlocal
 */
@Component
public class JwtInterceptor implements HandlerInterceptor {
    private static final Logger log = LoggerFactory.getLogger(JwtInterceptor.class);
    @Autowired
    private UserService userService;
    @Resource
    RedisTemplate<String, User> redisTemplate;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        String token = request.getHeader("token");
        if (!(handler instanceof HandlerMethod)) {
            return true;
        }
        if (!StringUtils.hasLength(token)) {
            throw new ServiceException(Constants.TOKEN_ERROR, "token失效,请重新登陆");
        }
        User user = null;
        try {
            user = redisTemplate.opsForValue().get(RedisConstants.USER_TOKEN_KEY + token);
        } catch (Exception e) {
            log.warn("Redis 读取会话失败，尝试根据 JWT 从数据库恢复用户: {}", e.getMessage());
        }
        if (user == null) {
            user = loadUserFromToken(token);
        }
        if (user == null) {
            throw new ServiceException(Constants.TOKEN_ERROR, "token失效,请重新登陆");
        }
        UserHolder.saveUser(user);
        try {
            redisTemplate.expire(RedisConstants.USER_TOKEN_KEY + token, RedisConstants.USER_TOKEN_TTL, TimeUnit.MINUTES);
        } catch (Exception e) {
            log.trace("Redis 续期跳过: {}", e.getMessage());
        }
        JWTVerifier jwtVerifier = JWT.require(Algorithm.HMAC256(user.getUsername())).build();
        try {
            jwtVerifier.verify(token);
        } catch (JWTVerificationException e) {
            throw new ServiceException(Constants.TOKEN_ERROR, "token验证失败，请重新登陆");
        }
        return true;
    }

    /**
     * Redis 未命中或不可用时，用 JWT audience 中的用户 id 查库并校验签名。
     */
    private User loadUserFromToken(String token) {
        try {
            String userId = JWT.decode(token).getAudience().get(0);
            User u = userService.getById(Integer.parseInt(userId));
            if (u == null) {
                return null;
            }
            JWT.require(Algorithm.HMAC256(u.getUsername())).build().verify(token);
            return u;
        } catch (Exception e) {
            return null;
        }
    }
}
