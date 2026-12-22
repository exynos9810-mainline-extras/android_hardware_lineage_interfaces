/*
 * SPDX-FileCopyrightText: 2026 The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package vendor.lineage.biometrics.iris;

/**
 * Events of the running iris operation.
 */
@VintfStability
oneway interface IIrisCallback {
    /**
     * A capture was accepted. {@code remaining} is the part of the enrollment still missing, in
     * percent; it is 0 when the enrollment is complete.
     */
    void onEnrollProgress(int irisId, int remaining);

    /**
     * What the sensor sees around the eyes, upright and mirrored, for the user to line them up:
     * {@code width} x {@code height} 8 bit luminance. It is the preview the matcher releases to
     * the normal world.
     */
    void onPreview(in byte[] image, int width, int height);

    /** Guidance for the user. The values are those of IrisManager.IRIS_ACQUIRED_*. */
    void onAcquired(int acquiredInfo, int vendorCode);

    /**
     * An iris was compared with the enrolled ones. {@code irisId} is 0 when it is none of them;
     * the authentication then goes on. Otherwise it is over, and {@code hardwareAuthToken} is the
     * raw hw_auth_token_t of the match.
     */
    void onAuthenticated(int irisId, in byte[] hardwareAuthToken);

    /** The operation failed. The values are those of IrisManager.IRIS_ERROR_*. */
    void onError(int error, int vendorCode);

    /** A template was removed; {@code remaining} templates are left. */
    void onRemoved(int irisId, int remaining);
}
