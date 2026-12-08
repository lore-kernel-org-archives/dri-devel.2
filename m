Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B5C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b12VtdvK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19B4F10F9D0;
	Tue,  8 Dec 2026 11:37:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F07C10E008
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:37:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BF2BE40ADB;
 Tue,  8 Dec 2026 11:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907CE1F00936;
 Tue,  8 Dec 2026 11:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729855;
 bh=Br4BMhXOygvox5XT+VMB7adUxX64gqeihqhr0ybMwVM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b12VtdvKs7h/b3IuAQB8cuwio6onmjc+Fe9ZygGKl30OGkJ6K1EEIQKBDTai0UvaC
 oQOrnPFYMHFLtUymF3BJm5QE3lXnxauWtuK6v6pZtEGqVJUCE8Trc93TqXHRSIwrcz
 iqE/owZqtpPkil76qSh1kEjjNaOureQWLHAOkxEfsS2Vc+dHXi9NFiZGxaDzigNx2r
 ADQn75urLkEWlHLkf1hN9E0y2RnDvi2uZlyoUcjvQ3iglk8ppdM63j3dvkb2y4pvsm
 GAvOytZQI9wcuRGC3jnqzZzpDzPPi73TAqQ1DCqnQrJQ0yZ6ieNAmU0SUJHdxnxIzP
 oPvK3HAlThyXA==
Message-ID: <sashiko-outbox-256303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 13/31] drm/msm/dp: add MST connector creation and
 topology callbacks
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-13-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-13-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:37:35 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/msm/dp: msm_dp_mst_atomic_best_encoder() ignores
  state->duplicated
- [High] drm/msm/dp: use-after-free of msm_dp_mst after
  msm_dp_mst_mgr_destroy()
- [Medium] drm/msm/dp: unlocked full_pbn read in
  msm_dp_mst_connector_mode_valid()
- [Medium] drm/msm/dp: async pm_runtime_put_autosuspend() in detect
  races remove()
- [Medium] drm/msm/dp: missing unregistered check in
  msm_dp_mst_connector_detect()
- [Low] drm/msm/dp: unchecked drm_connector_set_path_property() return
  value
- [Low] drm/msm/dp: unbounded mode->clock passed to
  drm_dp_calc_pbn_mode()
--

commit b5c1a020bf0aab33a619b1975c8fa4d1d1fd57e3
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: add MST connector creation and topology callbacks

This commit registers the add_connector topology callback with the DRM DP
MST manager and implements the MST connector operations, including port
detection, mode validation, dynamic stream encoder assignment, and cleanup.

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 1d9d216a29349..94f1382b09af9 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c

[ ... ]

> @@ -25,6 +35,269 @@ struct msm_dp_mst {
>  	u32 max_streams;
>  };
> =20
> +static void dp_mst_connector_destroy(struct drm_connector *connector)
> +{
> +	struct msm_dp_mst_connector *mst_conn =3D to_dp_mst_connector(connector=
);
> +
> +	drm_connector_cleanup(connector);
> +	drm_dp_mst_put_port_malloc(mst_conn->mst_port);
> +	kfree(mst_conn);
> +}

[Severity: High]
Can dp_mst_connector_destroy() use-after-free struct msm_dp_mst during
driver teardown?

msm_drm_uninit() runs msm_drm_kms_uninit() -> dpu_kms_destroy() ->
msm_dp_mst_mgr_destroy() before drm_dev_put() executes
drm_mode_config_cleanup() and flushes dev->mode_config.connector_free_work.
msm_dp_mst_mgr_destroy() frees mst immediately without waiting for deferred
connector destruction or external connector references held by open DRM fds.

CPU0                              kworker (connector_free_work)
msm_drm_uninit()
  msm_drm_kms_uninit()
    ...
      msm_dp_mst_mgr_destroy()
        drm_dp_mst_topology_mgr_destroy()
          ... -> drm_connector_put()
        kfree(mst)
                                  dp_mst_connector_destroy()
                                    drm_dp_mst_put_port_malloc()
                                      port->mgr->dev  <-- use-after-free
  drm_dev_put()
    drm_mode_config_cleanup()

Because port->mgr points to &mst->mst_mgr inside the freed msm_dp_mst,
drm_dp_mst_put_port_malloc() dereferences freed memory, and any callback on
a still-referenced connector also dereferences the freed mst_conn->dp_mst.
Tying msm_dp_mst's lifetime to drm_device via drmm or refcounting it from
each MST connector would prevent this.

[ ... ]

> +/* DP MST Connector OPs */
> +static int
> +msm_dp_mst_connector_detect(struct drm_connector *connector,
> +			    struct drm_modeset_acquire_ctx *ctx,
> +			    bool force)
> +{
> +	struct msm_dp_mst_connector *mst_conn =3D to_dp_mst_connector(connector=
);
> +	struct msm_dp_mst *mst =3D mst_conn->dp_mst;
> +	struct msm_dp *dp_display =3D mst->msm_dp;
> +	struct device *dev =3D &dp_display->pdev->dev;
> +	enum drm_connector_status status =3D connector_status_disconnected;
> +	int ret;
> +
> +	if (!dp_display->mst_active)
> +		return status;
> +
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		return status;

[Severity: Medium]
Should msm_dp_mst_connector_detect() return connector_status_disconnected
when drm_connector_is_unregistered(connector) is true, before dereferencing
mst_conn->dp_mst or resuming runtime PM?

During msm_drm_uninit(), drm_dev_unregister() marks connectors unregistered
without unplugging the device, so an open DRM master issuing
DRM_IOCTL_MODE_GETCONNECTOR can still enter msm_dp_mst_connector_detect()
while KMS and IRQs are being torn down, or after msm_dp_mst_mgr_destroy()
frees mst (causing a use-after-free on mst->msm_dp).

> +	status =3D drm_dp_mst_detect_port(connector, ctx, &mst->mst_mgr,
> +					mst_conn->mst_port);
> +
> +	pm_runtime_put_autosuspend(dev);
> +
> +	return status;
> +}

[Severity: Medium]
Can pm_runtime_put_autosuspend() queue an async suspend that races with
msm_dp_display_remove()?

msm_dp_display_probe() only calls devm_pm_runtime_enable() and never
configures autosuspend, so pm_runtime_put_autosuspend() queues
dev->power.work asynchronously onto pm_wq.  During driver removal,
__device_release_driver() drops its runtime PM reference before
msm_dp_display_remove(), while devres_release_all() cancels dev->power.work
only after msm_dp_display_remove() returns.

CPU0                              kworker (pm_wq)
__device_release_driver()
  pm_runtime_put_sync(dev)
  msm_dp_display_remove()
    msm_dp_display_deinit_sub_modules()
      msm_dp_aux_put(dp->aux)
    platform_set_drvdata(pdev, NULL)
                                  pm_runtime_work()
                                    msm_dp_pm_runtime_suspend()
                                      disable_irq(dp->irq) <-- NULL deref
  device_unbind_cleanup()
    devres_release_all()
      pm_runtime_disable()

If pm_runtime_work() runs in that window, msm_dp_pm_runtime_suspend() hits
a use-after-free on dp->aux or a NULL pointer dereference via drvdata.
Using pm_runtime_put_sync(dev) here matches the rest of the msm DP driver
and avoids queuing async work.

[ ... ]

> +static enum drm_mode_status msm_dp_mst_connector_mode_valid(struct drm_c=
onnector *connector,
> +							    const struct drm_display_mode *mode)
> +{
> +	struct msm_dp_mst_connector *mst_conn;
> +	struct drm_dp_mst_port *mst_port;
> +	struct msm_dp *dp_display;
> +	int required_pbn;
> +
> +	if (drm_connector_is_unregistered(connector))
> +		return MODE_ERROR;
> +
> +	mst_conn =3D to_dp_mst_connector(connector);
> +	mst_port =3D mst_conn->mst_port;
> +	dp_display =3D mst_conn->dp_mst->msm_dp;
> +
> +	/* Use minimum possible bpp (6bpc RGB, 8b10b) to avoid rejecting modes
> +	 * that would be feasible at the actual link bpp. mode_valid must not
> +	 * depend on negotiated parameters.
> +	 */
> +	required_pbn =3D drm_dp_calc_pbn_mode(mode->clock, (6 * 3) << 4);

[Severity: Low]
Can mode->clock overflow signed 32-bit multiplication inside
drm_dp_calc_pbn_mode() when called before msm_dp_display_mode_valid()?

msm does not set a mode_config.funcs->mode_valid clock cap, and DisplayID
detailed timings can populate mode->clock up to 167,772,160 kHz.  With
bpp =3D 288, clock * bpp in drm_dp_calc_pbn_mode() overflows INT_MAX above
7,456,540 kHz and triggers UBSAN signed-integer-overflow; calling
msm_dp_display_mode_valid() first bounds mode->clock against
DP_MAX_PIXEL_CLK_KHZ.

> +	if (required_pbn > mst_port->full_pbn) {
> +		drm_dbg_dp(dp_display->drm_dev, "mode:%s not supported.\n", mode->name=
);
> +		return MODE_CLOCK_HIGH;
> +	}
> +
> +	return msm_dp_display_mode_valid(dp_display, &connector->display_info, =
mode);
> +}

[Severity: Medium]
Is this read of mst_port->full_pbn missing &mst->mst_mgr.base.lock?

drm_dp_mst_handle_conn_stat() and drm_dp_mst_handle_link_address_port()
update port->full_pbn under mgr->base.lock.  When connector->force is
DRM_FORCE_ON or DRM_FORCE_ON_DIGITAL,
drm_helper_probe_single_connector_modes() skips drm_helper_probe_detect(),
so mgr->base.lock is not held when mode_valid() runs, causing a data race
on full_pbn.  Using .mode_valid_ctx and acquiring
drm_modeset_lock(&mst->mst_mgr.base.lock, ctx) would close this race.

[ ... ]

> +static struct drm_encoder *
> +msm_dp_mst_atomic_best_encoder(struct drm_connector *connector, struct d=
rm_atomic_commit *state)
> +{
> +	struct msm_dp_mst *mst =3D to_dp_mst_connector(connector)->dp_mst;
> +	struct drm_connector_list_iter conn_iter;
> +	struct drm_encoder *enc =3D NULL;
> +	struct drm_connector *iter;
> +	unsigned long used =3D 0;
> +	int stream;
> +
> +	/*
> +	 * The core calls this twice per check, and relies on seeing the encoder
> +	 * change to run steal_encoder(). So decide from the committed encoders
> +	 * only, never write the connector state, and make the result depend
> +	 * only on which connectors are enabled in @state.
> +	 *
> +	 * A connector that stays enabled keeps its stream.
> +	 */
> +	if (connector->state->best_encoder)
> +		return connector->state->best_encoder;

[Severity: High]
Can ignoring state->duplicated here cause a NULL pointer dereference in
steal_encoder() during system resume?

On resume, msm_kms_pm_complete() -> drm_mode_config_helper_resume() ->
drm_atomic_helper_resume() calls drm_mode_config_reset(), which resets
every connector->state->crtc and connector->state->best_encoder to NULL,
and then commits the duplicated pre-suspend state where
new_connector_state->best_encoder still holds each connector's pre-suspend
encoder.

Because this function only inspects connector->state->best_encoder, it
reassigns streams from stream 0 in connector_list order.  If two active MST
connectors held stream encoders out of connector_list order before suspend,
returning an encoder held by another connector in the duplicated state
sends update_connector_routing() into steal_encoder(), which dereferences
old_connector_state->crtc (NULL after reset).  Even with a single active
MST connector previously on a non-zero stream, returning stream 0 triggers
WARN_ON(!crtc && encoder !=3D conn_state->best_encoder) in set_best_encoder=
()
and leaves the old encoder bit set in crtc_state->encoder_mask.

When state->duplicated is set, msm_dp_mst_atomic_best_encoder() should
preserve new_connector_state->best_encoder and reserve the duplicated
encoders in the first pass.

[ ... ]

> +	mst_conn->mst_port =3D port;
> +	drm_dp_mst_get_port_malloc(port);
> +
> +	drm_object_attach_property(&connector->base,
> +				   dev->mode_config.path_property, 0);
> +	drm_connector_set_path_property(connector, pathprop);

[Severity: Low]
Should the return value of drm_connector_set_path_property() be checked?

It allocates a DRM property blob and can fail with -ENOMEM, leaving the MST
connector registered without a PATH property.  If an error check is added,
the port malloc reference should be taken after it succeeds (or released on
the error path) to avoid leaking port->malloc_kref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D13
