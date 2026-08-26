package com.simulationgame;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.TextView;
import android.widget.Button;
import android.widget.ProgressBar;
import android.widget.LinearLayout;
import android.widget.ImageView;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;
import java.util.Map;

/**
 * Main Activity for Simulation Game
 * Implements XML+Lua UI system inspired by Farming Simulator
 */
public class MainActivity extends Activity {
    
    // Lua state simulation (in real app, would use LuaJ or Kahlua)
    private Map<String, Object> luaState;
    private Map<String, Object> gameState;
    
    // UI Elements
    private TextView moneyText;
    private TextView timeText;
    private TextView dayText;
    private TextView vehicleNameText;
    private ProgressBar fuelBar;
    private ProgressBar healthBar;
    private TextView fuelText;
    private TextView healthText;
    private LinearLayout inventoryList;
    private LinearLayout shopList;
    
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        
        initGameState();
        initUIElements();
        loadLuaSystem();
        updateUI();
    }
    
    private void initGameState() {
        gameState = new HashMap<>();
        gameState.put("money", 150000.0);
        gameState.put("day", 1);
        gameState.put("hour", 8);
        gameState.put("minute", 0);
        gameState.put("vehicleName", "John Deere 8R");
        gameState.put("fuel", 100.0);
        gameState.put("health", 100.0);
        gameState.put("selectedTool", "none");
    }
    
    private void initUIElements() {
        moneyText = findViewById(R.id.moneyText);
        timeText = findViewById(R.id.timeText);
        dayText = findViewById(R.id.dayText);
        vehicleNameText = findViewById(R.id.vehicleNameText);
        fuelBar = findViewById(R.id.fuelBar);
        healthBar = findViewById(R.id.healthBar);
        fuelText = findViewById(R.id.fuelText);
        healthText = findViewById(R.id.healthText);
        inventoryList = findViewById(R.id.inventoryList);
        shopList = findViewById(R.id.shopList);
    }
    
    private void loadLuaSystem() {
        try {
            InputStream luaStream = getAssets().open("lua/ui_system.lua");
            InputStreamReader reader = new InputStreamReader(luaStream);
            StringBuilder luaCode = new StringBuilder();
            char[] buffer = new char[1024];
            int length;
            while ((length = reader.read(buffer)) != -1) {
                luaCode.append(buffer, 0, length);
            }
            reader.close();
            
            System.out.println("Lua UI System loaded successfully!");
            System.out.println("Lua code length: " + luaCode.length() + " characters");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void updateUI() {
        double money = (Double) gameState.get("money");
        int day = (Integer) gameState.get("day");
        int hour = (Integer) gameState.get("hour");
        int minute = (Integer) gameState.get("minute");
        String vehicleName = (String) gameState.get("vehicleName");
        double fuel = (Double) gameState.get("fuel");
        double health = (Double) gameState.get("health");
        
        moneyText.setText(String.format("$ %, .2f", money));
        dayText.setText(String.format("Day %d", day));
        timeText.setText(String.format("%02d:%02d", hour, minute));
        vehicleNameText.setText(vehicleName);
        fuelBar.setProgress((int) fuel);
        healthBar.setProgress((int) health);
        fuelText.setText(String.format("%.0f%%", fuel));
        healthText.setText(String.format("%.0f%%", health));
    }
    
    public void onInventoryClick(View v) {
        System.out.println("Inventory button clicked!");
        gameState.put("inventoryOpen", true);
    }
    
    public void onShopClick(View v) {
        System.out.println("Shop button clicked!");
        gameState.put("shopOpen", true);
    }
    
    public void onToolsClick(View v) {
        System.out.println("Tools button clicked!");
    }
    
    public void onMenuClick(View v) {
        System.out.println("Menu button clicked!");
    }
    
    public void onCloseWindow(View v) {
        System.out.println("Close window clicked!");
        gameState.put("inventoryOpen", false);
        gameState.put("shopOpen", false);
    }
}
