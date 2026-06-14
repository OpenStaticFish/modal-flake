{
  lib,
  python3,
  fetchurl,
  systems,
}:

let
  version = "1.5.0";

  ps = python3.pkgs;

  synchronicity = ps.buildPythonPackage {
    pname = "synchronicity";
    version = "0.12.3";
    format = "wheel";

    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/57/ea/531a6ea751cbd989da386144810b1b8f529b0aae8c1a9beda8b40966c9c2/synchronicity-0.12.3-py3-none-any.whl";
      hash = "sha256-5HaBjNFBAhNvQWIsYZ3lSPAADAJEhfwYUhyP6QjqdXQ=";
    };

    propagatedBuildInputs = [
      ps."typing-extensions"
    ];

    doCheck = false;

    meta = with lib; {
      description = "Apply asyncio synchronization primitives to regular Python code";
      homepage = "https://pypi.org/project/synchronicity/";
      license = licenses.asl20;
      platforms = systems;
    };
  };
in
ps.buildPythonApplication {
  pname = "modal";
  inherit version;
  format = "wheel";

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/5c/71/85e476e7d32c0a648d5aa97c4335ac02357d059c2bb734cf175b08446597/modal-1.5.0-py3-none-any.whl";
    hash = "sha256-nFaH7/d10Tcr1wuH5DSZ5Ad3od4WDyN4bACAe/NC/LY=";
  };

  propagatedBuildInputs = [
    ps.aiohttp
    ps.cbor2
    ps.certifi
    ps.click
    ps.grpclib
    ps.protobuf
    ps.rich
    synchronicity
    ps.toml
    ps.watchfiles
    ps."typing-extensions"
  ];

  doCheck = false;
  dontUseSetuptoolsCheck = true;
  dontCheckRuntimeDeps = true;

  meta = with lib; {
    description = "Modal CLI — serverless AI and cloud infrastructure";
    homepage = "https://modal.com";
    license = licenses.asl20;
    platforms = systems;
    mainProgram = "modal";
  };
}
