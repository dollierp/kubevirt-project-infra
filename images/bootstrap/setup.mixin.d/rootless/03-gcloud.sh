#!/hint/bash

gcloud::setup()
{
    # Add gcloud utilities to $PATH
    gcloud config set core/disable_usage_reporting true
    gcloud config set component_manager/disable_update_check true

    # Login
    if [[ -f "${GOOGLE_APPLICATION_CREDENTIALS-}" ]]; then
        gcloud auth activate-service-account --key-file="${GOOGLE_APPLICATION_CREDENTIALS}"
    fi
}

if [[ -f /google-cloud-sdk/path.bash.inc ]]; then
    source /google-cloud-sdk/path.bash.inc
fi

if command -v gcloud >/dev/null; then
    echo "==> Google Cloud SDK..." >&2
    gcloud::setup
else
    echo "==> Google Cloud SDK..." >&2
fi

unset -f gcloud::setup
