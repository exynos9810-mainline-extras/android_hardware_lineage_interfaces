/*
 * SPDX-FileCopyrightText: 2026 The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package vendor.lineage.biometrics.iris;

import vendor.lineage.biometrics.iris.IIrisCallback;

/**
 * Iris HAL: owns the iris camera, the secure-world matcher and the stored templates.
 */
@VintfStability
interface IIris {
    /** True when the camera and the matcher can be used. */
    boolean isReady();

    /**
     * A new challenge, to be signed into the hardware auth token that authorizes
     * {@link #enroll}. Returns 0 on failure.
     */
    long preEnroll();

    /** Forget the challenge of {@link #preEnroll}. */
    void postEnroll();

    /**
     * Start an enrollment for {@code userId}. {@code hardwareAuthToken} is the raw
     * hw_auth_token_t obtained for the challenge. Progress is reported through the callback.
     */
    void enroll(in byte[] hardwareAuthToken, int userId, in IIrisCallback callback);

    /**
     * Look for an iris of {@code userId}. {@code operationId} is signed into the auth token that
     * a match returns. Runs until a match, {@link #cancel} or an error; the infrared light, and
     * with it the operation, ends after a fixed time.
     */
    void authenticate(long operationId, int userId, in IIrisCallback callback);

    /** Cancel the running enrollment or authentication. */
    void cancel();

    /** The ids of the templates enrolled for {@code userId}. */
    int[] enumerate(int userId);

    /** Remove one template of {@code userId}. */
    void remove(int userId, int irisId, in IIrisCallback callback);
}
