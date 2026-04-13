#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <raylib.h>

struct drop {
    int x, y; //position
    int speed;
    char symbol;
};

const static unsigned long ref_hash = -8409933822341716271;
const static int max_drops = 300;


unsigned long get_djb2_hash(char* filename) {
    assert(filename != NULL);

    FILE *file = fopen(filename, "rb");
    assert(file != NULL);

    unsigned long hash = 5381;
    int symb = 0;

    while ((symb = fgetc(file)) != EOF) {
        hash = hash * 33 + ((char) symb);
    }

    fclose(file);

    return hash;

}

void hack_file(char* filename) {
    assert(filename != NULL);

    FILE* file = fopen(filename, "rb");
    assert(file != NULL);

    FILE* new_file = fopen("KRACKED.COM", "wb");
    assert(new_file != NULL);

    int counter = 366; //correct password flag byte number
    int i = 0;
    int byte = 0;

    while ((byte = fgetc(file)) != EOF) {
        if (i == counter) {
            fputc(1, new_file);
        }
        else {
            fputc(byte, new_file);
        }
        i++;
    }

    fclose(file);
    fclose(new_file);
}

void screen_drawing(char* filename) {
    assert(filename != NULL);

    const int screen_width = 1100;
    const int screen_height = 575;

    SetConfigFlags(FLAG_WINDOW_HIGHDPI);
    SetTargetFPS(60);

    InitWindow(screen_width, screen_height, "HACK A FILE");
    InitAudioDevice();

    Music music = LoadMusicStream("1234.wav");

    float pan = 0.0;
    SetMusicPan(music, pan);

    float volume = 0.8;
    SetMusicVolume(music, volume);

    PlayMusicStream(music);

    Texture2D texture = LoadTexture("IMG_5657.jpg");

    const char* main_text = "HACK A FILE?";
    int font_size = 40; //шрифт для заголовка
    int text_width = MeasureText(main_text, font_size); //сколько пикселей займет при выбран шрифте
    int textX = (screen_width / 2) - (text_width / 2);

    Rectangle btn_yes = { (float)screen_width / 2 - 150, screen_height - 150, 120, 60}; //x, y, ширина и высота
    Rectangle btn_no = { (float)screen_width / 2 + 30, screen_height - 150, 120, 60 };

    Rectangle btn_exit = { (float)screen_width / 2 - 60, screen_height - 150, 120, 60 };

    int choice = 0;
    int state = 0;

    double wait_time = 5.0;
    double start_time = 0.0;

    drop drops[max_drops] = {0};
    for (int i = 0; i < max_drops; i++) {
        drops[i].x = GetRandomValue(0, screen_width);
        drops[i].y = GetRandomValue(-screen_height, 0);
        drops[i].speed = GetRandomValue(5, 15);
        drops[i].symbol = GetRandomValue(0, 1) + '0';
    }

    while (!WindowShouldClose()) { //true если пользоваатель пытается закрыть окно
        if (state == 0) {
            if (IsMouseButtonPressed(MOUSE_LEFT_BUTTON)) {
                Vector2 mouse = GetMousePosition(); //struct с коорд мыши
                if (CheckCollisionPointRec(mouse, btn_yes)) {
                    choice = 1;
                    state = 1;
                    hack_file(filename);
                    start_time = GetTime();
                }
                if (CheckCollisionPointRec(mouse, btn_no)) {
                    break;
                }
            }
        }
        else if (state == 1) {
            if (GetTime() - start_time >= wait_time) {
                state = 2;
                UnloadMusicStream(music);
                CloseAudioDevice();
            }

            if (music.stream.buffer == NULL) {
                printf("Ошибка загрузки музыки\n");
            }

            UpdateMusicStream(music);


            for (int i = 0; i < max_drops; i++) {
                drops[i].y += drops[i].speed;                           //опускаем каплю
                if (drops[i].y > screen_height) {                       //если вышла за пределы, то перезапускаем ее
                    drops[i].y = GetRandomValue(-screen_height, 0);
                    drops[i].x = GetRandomValue(0, screen_width);
                    drops[i].symbol = GetRandomValue(0, 1) + '0';
                    drops[i].speed = GetRandomValue(5, 15);65
                }
            }
        }
        else if (state == 2) {
            if (IsMouseButtonPressed(MOUSE_LEFT_BUTTON)) {
                Vector2 mouse = GetMousePosition();
                if (CheckCollisionPointRec(mouse, btn_exit)) {
                    break;
                }
            }
        }

        BeginDrawing();
            if (state == 0) {
                ClearBackground(RAYWHITE);
                DrawTexture(texture, 0, 0, WHITE);
                DrawText(main_text, textX, 100, font_size, BLUE);
                DrawRectangleRec(btn_yes, GRAY);
                DrawRectangleRec(btn_no, GRAY);
                DrawText("YES", btn_yes.x + 60 - MeasureText("YES", 20) / 2, btn_yes.y + 20, 20, GREEN); //+39
                DrawText("NO", btn_no.x + 60 - MeasureText("NO", 20) / 2, btn_no.y + 20, 20, RED); //текст, x, y (с центрированием), шрифт... (+45)
            }
            else if (state == 1) {
                ClearBackground(BLACK);

                for (int i = 0; i < max_drops; i++) {
                    char text[2] = { drops[i].symbol, '\0' };
                    DrawText(text, drops[i].x, drops[i].y, 20, GREEN);
                }

                const char* hack_text = "Hacking in progress...";
                int hack_font_size = 60;
                int hack_width = MeasureText(hack_text, hack_font_size);
                DrawText(hack_text, screen_width/2 - hack_width/2, screen_height/2 - hack_font_size/2, hack_font_size, GREEN);
            }
            else if (state == 2) {
                ClearBackground(BLACK);
                const char* success_text = "HACK SUCCESSFUL!";
                int success_font_size = 60;
                int success_width = MeasureText(success_text, success_font_size);
                DrawText(success_text, screen_width/2 - success_width/2, 200, success_font_size, GREEN);

                DrawRectangleRec(btn_exit, GRAY);
                DrawText("EXIT", btn_exit.x + 60 - MeasureText("EXIT", 20)/2, btn_exit.y + 20, 20, BLACK);
            }
        EndDrawing();
    }


    UnloadTexture(texture);
    CloseWindow();


    //if (choice == 1) {
    //    printf("Вы выбрали ДА\n");
    //}
    //else if (choice == 2) {
    //    printf("Вы выбрали НЕТ\n");
    //}
}

void wrong_screen_drawing(char* filename) {
    assert(filename != NULL);

    const int screen_width = 1100;
    const int screen_height = 540;

    SetConfigFlags(FLAG_WINDOW_HIGHDPI);
    SetTargetFPS(60);

    InitWindow(screen_width, screen_height, "WRONG FILE");
    InitAudioDevice();

    Texture2D texture = LoadTexture("IMG_5673.jpg");

    const char* main_text = "YOUR FILE IS WRONG";
    int font_size = 60; //шрифт для заголовка
    int text_width = MeasureText(main_text, font_size); //сколько пикселей займет при выбран шрифте
    int textX = (screen_width / 2) - (text_width / 2);

    Rectangle btn_exit = { (float)screen_width / 2 - 60, screen_height - 150, 120, 60 };

    int state = 0;

    while (!WindowShouldClose()) {
        if (IsMouseButtonPressed(MOUSE_LEFT_BUTTON)) {
            Vector2 mouse = GetMousePosition();
            if (CheckCollisionPointRec(mouse, btn_exit)) {
                break;
            }
        }


        BeginDrawing();
            ClearBackground(BLACK);
            DrawTexture(texture, 265, 0, WHITE);
            DrawText(main_text, textX, 60, font_size, RED);

            DrawRectangleRec(btn_exit, GRAY);
            DrawText("EXIT", btn_exit.x + 60 - MeasureText("EXIT", 20)/2, btn_exit.y + 20, 20, BLACK);
        EndDrawing();
    }


    UnloadTexture(texture);
    CloseWindow();

}



int main(int argc, char* argv[]) {
    unsigned long hash = 0;
    hash = get_djb2_hash(argv[1]);

    if (hash != ref_hash) {
        printf("incorrect file\n");
        wrong_screen_drawing(argv[1]);
    }
    else {
        screen_drawing(argv[1]);
    }

    return 0;
}










//g++ patch.cpp -std=gnu++11 -I/opt/homebrew/include -L/opt/homebrew/lib -lraylib -framework OpenGL -framework Cocoa -framework IOKit
