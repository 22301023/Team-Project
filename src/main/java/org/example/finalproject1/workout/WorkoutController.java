package org.example.finalproject1.workout;

import org.example.finalproject1.AiService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/workout")
public class WorkoutController {

    @Autowired
    private AiService aiService;

    @Autowired
    private WorkoutService workoutService;


}