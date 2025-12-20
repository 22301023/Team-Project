package org.example.finalproject1;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.example.finalproject1.diet.DietVO;
import org.example.finalproject1.workout.WorkoutVO;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

@Service
public class AiService {

    // Test Key: AIzaSyDEmxxtSlTHxwuDrHPy5OasCieu_gKoVgo
    // Push Key: AIzaSyCnVgCn5pP5kWkM-6HBNLZEERVEZDVRdVA
    private static final String API_KEY = "AIzaSyDEmxxtSlTHxwuDrHPy5OasCieu_gKoVgo"; // 여기에 API 키 입력
    private static final String API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=" + API_KEY;

    public DietVO analyzeFoodImage(MultipartFile imageFile) throws Exception {

        String base64Image = Base64.getEncoder().encodeToString(imageFile.getBytes());

        String jsonPayload = createJsonPayload(base64Image);

        String jsonResponse = sendPostRequest(API_URL, jsonPayload);

        return parseResponseToDietVO(jsonResponse);
    }

    public WorkoutVO analyzeWorkoutText(String text) throws Exception {
        String jsonPayload = createTextJsonPayload(text);
        String jsonResponse = sendPostRequest(API_URL, jsonPayload);
        return parseResponseToWorkoutVO(jsonResponse);
    }

    private String createTextJsonPayload(String text) {
        String prompt = "Analyze this workout description: '" + text + "'. " +
                "Extract the activity name, duration in minutes, and estimate burned calories. " +
                "Response MUST be a raw JSON object with keys: activity_name(String), duration_min(int), burned_calories(int). " +
                "Do NOT use markdown code blocks.";

        return "{"
                + "\"contents\": [{"
                + "\"parts\": ["
                + "{\"text\": \"" + prompt + "\"}"
                + "]"
                + "}]"
                + "}";
    }


    private String createJsonPayload(String base64Image) {
        String prompt = "Analyze this food image. Provide the output strictly in JSON format with keys: food_name(string), calories(int), carbs(float), protein(float), fat(float). No markdown formatting.";

        return "{"
                + "\"contents\": [{"
                + "\"parts\": ["
                + "{\"text\": \"" + prompt + "\"},"
                + "{\"inline_data\": {\"mime_type\": \"image/jpeg\", \"data\": \"" + base64Image + "\"}}"
                + "]"
                + "}]"
                + "}";
    }

    private String sendPostRequest(String urlString, String jsonInputString) throws IOException {
        URL url = new URL(urlString);
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setRequestMethod("POST");
        con.setRequestProperty("Content-Type", "application/json");
        con.setDoOutput(true);

        try (OutputStream os = con.getOutputStream()) {
            byte[] input = jsonInputString.getBytes(StandardCharsets.UTF_8);
            os.write(input, 0, input.length);
        }

        try (BufferedReader br = new BufferedReader(new InputStreamReader(con.getInputStream(), StandardCharsets.UTF_8))) {
            StringBuilder response = new StringBuilder();
            String responseLine;
            while ((responseLine = br.readLine()) != null) {
                response.append(responseLine.trim());
            }
            return response.toString();
        }
    }

    private DietVO parseResponseToDietVO(String jsonResponse) throws Exception {
        ObjectMapper mapper = new ObjectMapper();
        JsonNode rootNode = mapper.readTree(jsonResponse);

        String textResult = rootNode.path("candidates").get(0).path("content").path("parts").get(0).path("text").asText();
        textResult = textResult.replace("```json", "").replace("```", "").trim();

        JsonNode dietNode = mapper.readTree(textResult);
        DietVO diet = new DietVO();
        diet.setFood_Name(dietNode.path("food_name").asText("Unknown"));
        diet.setCalories(dietNode.path("calories").asInt(0));
        diet.setCarbs(dietNode.path("carbs").asDouble(0.0));
        diet.setProtein(dietNode.path("protein").asDouble(0.0));
        diet.setFat(dietNode.path("fat").asDouble(0.0));

        return diet;
    }

    private WorkoutVO parseResponseToWorkoutVO(String jsonResponse) throws Exception {
        ObjectMapper mapper = new ObjectMapper();
        JsonNode rootNode = mapper.readTree(jsonResponse);

        String textResult = rootNode.path("candidates").get(0).path("content").path("parts").get(0).path("text").asText();
        textResult = textResult.replace("```json", "").replace("```", "").trim();

        JsonNode workoutNode = mapper.readTree(textResult);
        WorkoutVO workout = new WorkoutVO();
        workout.setActivity_Name(workoutNode.path("activity_name").asText("Unknown"));
        workout.setDuration_Min(workoutNode.path("duration_min").asInt(0));
        workout.setBurned_Calories(workoutNode.path("burned_calories").asInt(0));

        return workout;
    }

}