{ ... }:

{
  services.hyprsunset = {
    enable = true;

    settings.profile = [
      {
        time = "05:00";
        identity = true;
      }
      {
        time = "18:00";
        temperature = 3500;
      }
    ];
  };
}
