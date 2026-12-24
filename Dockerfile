FROM ghcr.io/coursekata/exercises-notebook:2026-12-24@sha256:3e65310b4efb482a1b6f690bc2d46449ef4ade120fc920b5bb924a0c93f36d3f

USER root
COPY --chown=${NB_UID}:${NB_GID} Rprofile.site /opt/ck/Rprofile.ckcode
RUN printf '\nsource("/opt/ck/Rprofile.ckcode")\n' >> "${R_HOME}/etc/Rprofile.site"
USER ${NB_UID}
