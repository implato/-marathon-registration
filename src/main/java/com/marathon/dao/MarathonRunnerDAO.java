package com.marathon.dao;

import com.marathon.model.MarathonRunner;
import java.util.List;

public interface MarathonRunnerDAO {
    void insert(MarathonRunner runner);
    MarathonRunner findById(int id);
    List<MarathonRunner> findAll();
    void update(MarathonRunner runner);
    void delete(int id);
}
