{
  name = "fantasy-rpg";
  description = "Multiplayer 2D fantasy cave-crawl loot extractor. Godot client, Go authoritative servers, homelab Kubernetes.";

  language = "go";

  github = {
    codeowners = [ "@Fomiller" ];
    publishImage = true;
    publishChart = true;
  };

  # The instance-server is the image's entrypoint, which the migrate Job runs.
  # The image holds world-server, instance-manager and inventory too, picked
  # with command.
  service = {
    binary = "instance-server";
    port = 8080;
  };

  # golden-service builds one binary per image, and the image holds every
  # service, so the Dockerfile is written by hand. The pack's Deployment and
  # Service are listed so generate does not bring them back: instance servers
  # are an Agones Fleet, and instance-manager routes each GameServer.
  unmanaged = [
    "Dockerfile"
    "helm/fantasy-rpg/templates/deployment.yaml"
    "helm/fantasy-rpg/templates/service.yaml"
  ];

  infra = {
    dopplerProject = "fantasy-rpg";
    ownerEmail = "forrestmillerj@gmail.com";
  };

  argocd = {
    environment = "dev";
  };

  docs = {
    authors = [ "Forrest Miller" ];
    repoUrl = "https://github.com/Fomiller/fantasy-rpg";
  };
}
