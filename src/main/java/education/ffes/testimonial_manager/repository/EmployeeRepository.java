package education.ffes.testimonial_manager.repository;

import lombok.AllArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
@AllArgsConstructor
public class EmployeeRepository {
    private final JdbcTemplate jdbcTemplate;

    /* --- Needs Implementation --- */
}