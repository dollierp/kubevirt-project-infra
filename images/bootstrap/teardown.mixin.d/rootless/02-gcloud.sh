#!/hint/bash

gcloud::teardown()
{
    # Logout
    if [[ -f "${GOOGLE_APPLICATION_CREDENTIALS-}" ]]; then
        gcloud auth revoke
    fi
}

if [[ -f /google-cloud-sdk/path.bash.inc ]]; then
    source /google-cloud-sdk/path.bash.inc
fi

if command -v gcloud >/dev/null; then
    echo "==> Google Cloud SDK..." >&2
    gcloud::teardown
else
    echo "==> Google Cloud SDK..." >&2
fi

unset -f gcloud::teardown
