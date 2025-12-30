#include <SDL3/SDL.h>

int main()
{
	bool ret = false;
	ret = SDL_Init(SDL_INIT_VIDEO);

	SDL_Window* window = SDL_CreateWindow("sdl_demo", 640, 480, SDL_WINDOW_RESIZABLE | SDL_WINDOW_OPENGL);

    bool running = true;
    SDL_Event event;
    while (running) {
        // 处理事件
        while (SDL_PollEvent(&event)) {
            if (event.type == SDL_EVENT_QUIT) {
                running = false;
                break;
            }
        }

        // 这里可以添加渲染代码
    }

	SDL_DestroyWindow(window);

	SDL_Quit();
	return 0;
}
