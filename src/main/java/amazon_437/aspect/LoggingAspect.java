package amazon_437.aspect;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

@Aspect
@Component
public class LoggingAspect {

	private static final Logger logger = LoggerFactory.getLogger(LoggingAspect.class);

	@Around("execution(* amazon_437.service..*.*(..))")
	public Object logServiceMethods(ProceedingJoinPoint joinPoint) throws Throwable {

		String methodName = joinPoint.getSignature().toShortString();

		long startTime = System.currentTimeMillis();

		logger.info("STARTED: {}", methodName);

		try {

			Object result = joinPoint.proceed();

			long executionTime = System.currentTimeMillis() - startTime;

			logger.info("COMPLETED: {} | Execution Time: {} ms", methodName, executionTime);

			return result;

		} catch (Throwable exception) {

			logger.error("FAILED: {} | Exception: {}", methodName, exception.getClass().getSimpleName());

			throw exception;
		}
	}
}
