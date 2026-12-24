{
  ...
}:

{
  virtualisation.docker.enable = true;

  # GPU внутри контейнеров (--gpus all / CDI). ВНИМАНИЕ: любой контейнер с
  # доступом к NVIDIA разбудит dGPU из D3cold — на батарее не использовать.
  # Включай, только если реально нужны CUDA-контейнеры:
  # hardware.nvidia-container-toolkit.enable = true;
}
