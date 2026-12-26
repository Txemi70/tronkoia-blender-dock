FROM kasmweb/blender:1.18.0

USER root

# TronkoIA · Vast dock: Blender 5.2.2 + MPFB 2.0.18 + assets MakeHuman CC0 + bata.
# Se construye en GitHub Actions y se publica en GHCR; la imagen ya no instala nada al arrancar.
RUN set -eux; \
    mkdir -p /tmp/tronka-env; \
    curl -fsSL --retry 3 -o /tmp/tronka-env/mpfb.zip "https://extensions.blender.org/download/sha256:c075b3e9b94b8e5556a5f03f4653602d02ea306de08126e8f55ed6dee28a2dad/add-on-mpfb-v2.0.18.zip?repository=%2Fapi%2Fv1%2Fextensions%2F&blender_version_min=4.2.0"; \
    /usr/bin/blender --command extension install-file -r user_default -e /tmp/tronka-env/mpfb.zip; \
    curl -fsSL --retry 3 -o /tmp/tronka-env/mhassets.zip "https://files.makehumancommunity.org/asset_packs/makehuman_system_assets/makehuman_system_assets_cc0.zip"; \
    mkdir -p /home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data; \
    python3 -c "import zipfile; zipfile.ZipFile('/tmp/tronka-env/mhassets.zip').extractall('/home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data')"; \
    mkdir -p /home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data/clothes/crudelabcoatopen; \
    curl -fsSL --retry 3 -o /home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data/clothes/crudelabcoatopen/crudelabcoatopen.obj "http://files.makehumancommunity.org/sites/default/files/clothes/1/1405995134/crudelabcoatopen.obj"; \
    curl -fsSL --retry 3 -o /home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data/clothes/crudelabcoatopen/crudelabcoatopen.mhmat "http://files.makehumancommunity.org/sites/default/files/clothes/1/1282161064/crudelabcoatopen.mhmat"; \
    curl -fsSL --retry 3 -o /home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data/clothes/crudelabcoatopen/crudelabcoatopen.mhclo "http://files.makehumancommunity.org/sites/default/files/clothes/1/1798072530/crudelabcoatopen.mhclo"; \
    curl -fsSL --retry 3 -o /home/kasm-user/.config/blender/5.2/extensions/.user/user_default/mpfb/data/clothes/crudelabcoatopen/CrudeLabCoatOpenDiffuse.png "http://files.makehumancommunity.org/sites/default/files/clothes/1/1939352706/CrudeLabCoatOpenDiffuse.png"; \
    mkdir -p /opt/tronkoia; \
    printf '%s\n' "TronkoIA Vast dock: Blender 5.2.2 LTS + MPFB 2.0.18 + MakeHuman CC0 assets + Crude lab coat open (female, CC0)." "BLENDER 5.2; inicia con diseno ya instalado. No guarda proyectos." > /opt/tronkoia/README.txt; \
    rm -rf /tmp/tronka-env
