package education.ffes.testimonial_manager.mapper;

import education.ffes.testimonial_manager.data.Employee;
import org.springframework.jdbc.core.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;

public class EmployeeRowMapper implements RowMapper<Employee> {

    @Override
    public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
        /* --- Needs Implementation --- */
        return Employee.builder().build();
    }
}
