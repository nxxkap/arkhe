#include <dispatch/dispatch.h>
#include <unistd.h>
#include <xpc/xpc.h>

int main(int argc, char *argv[]) {
  if (argc != 2) {
    return 2;
  }
  const char *service = argv[1];

  dispatch_source_t timer = dispatch_source_create(
      DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
  dispatch_source_set_event_handler(timer, ^{
    execl("/bin/launchctl", "launchctl", "kickstart", "-k", service, NULL);
    _exit(1);
  });
  dispatch_activate(timer);

  // launchd starts the job again and again unless it takes its events.
  xpc_set_event_stream_handler(
      "com.apple.iokit.matching", dispatch_get_main_queue(),
      ^(xpc_object_t event) {
        // Keyboards that connect together, as at boot, restart kanata once.
        dispatch_source_set_timer(
            timer, dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC),
            DISPATCH_TIME_FOREVER, 0);
      });

  dispatch_main();
}
