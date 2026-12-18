Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A720606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8rIeX1g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCD63113609;
	Fri, 18 Dec 2026 11:50:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDE6310E37B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:49:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5EE54309C;
 Fri, 18 Dec 2026 11:49:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5EF1F000D9;
 Fri, 18 Dec 2026 11:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797594596;
 bh=Yc5e1cv2TSCmHBFN8j1RoEKflFoWaBYnJo5ibRVEA9M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b8rIeX1g3akyO/ZM1aG7wIT2HQh2paubA9H1AEUxFsnQfePqcvqzUs+QVR4hKg2nI
 fUpXsWaGOa8KKerEBqHI6FZJ1QJm75BX8cdAxHWpETS3jAMjQvI07KqezwF0K4kQkN
 Kju5J1hC9Hctf00RS/Euih4r6P4IDSQkoUb6dXsaDTDT+XqhQSUxQoRSFGOhHV3J2j
 pVEi67skgwOmTalB0Y1WLR25WHeEOqRFyM59Ch+x2+tRIt5wLGsvRr2CMrIdsWGJH+
 5xtkaQC05Fv4sefIh3QrwAP6QODQU8obN4O5YH+yEps+nuHkT/UGZ8axyi2Wa38oM3
 bV10m/WCm2KXg==
Message-ID: <sashiko-outbox-277510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047)
 DU support
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <6a92828d491a41055f5f8a1ca049a2c8ff8041f9.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <6a92828d491a41055f5f8a1ca049a2c8ff8041f9.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:49:56 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/renesas/rz-du: wrong VSP device link consumer breaks RZ/G3E
  PM ordering
- [Medium] drm/renesas/rz-du: overly permissive possible_clones on
  RZ/G3E encoders
- [Medium] drm/renesas/rz-du: UAF race between component unbind and
  master shutdown
--

commit 521f80b1542ea378055b641fef0e4c656b5f1a44
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU support

This commit adds RZ/G3E (R9A09G047) DU support using the component
framework to expose both DU instances under a single DRM device, and
extends the LVDS duty cycle configuration to cover LVDS1.

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_drv.c
> index 68f30aaf2f35a..6b3fb2833d031 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> @@ -79,6 +79,31 @@ static const struct rzg2l_du_device_info rzg2l_du_r9a0=
8g046_info =3D {
>  	.mode_clock_max =3D 87000,
>  };
> =20
> +static const struct rzg2l_du_device_info rzg2l_du_r9a09g047_info =3D {
> +	.channels_mask =3D BIT(0),
> +	.routes =3D {
> +		[RZG2L_DU_OUTPUT_DSI0] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 0,
> +		},
> +		[RZG2L_DU_OUTPUT_DPAD0] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 1,
> +		},
> +		[RZG2L_DU_OUTPUT_LVDS0] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 2,
> +		},
> +		[RZG2L_DU_OUTPUT_LVDS1] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 3,
> +		},
> +	},
> +	.features =3D RZG2L_DU_FEATURE_COMPONENT,
> +	.mode_clock_min =3D 5400,
> +	.mode_clock_max =3D 87000,
> +};

[Severity: High]
Does enabling RZG2L_DU_FEATURE_COMPONENT leave master DU0 unordered
relative to VSP1 during suspend, resume, and shutdown?

rzg2l_du_drm_init() only sets drvdata on master DU0, so DU1's
rzg2l_du_pm_suspend(), rzg2l_du_pm_resume(), and rzg2l_du_shutdown()
callbacks pass NULL and return as no-ops while DU0 tears down and
resumes both CRTC0/VSP0 and CRTC1/VSP1.  However, rzg2l_du_vsp_init()
links the per-instance device rather than the master DRM device:

drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c:rzg2l_du_vsp_init() {
	...
	vsp->link =3D device_link_add(rcdu->dev, vsp->vsp, DL_FLAG_STATELESS);
	...
}

Since the component framework does not create PM device links, DU0 is
unordered relative to VSP1.  Because vsp1_pm_suspend() and
vsp1_pm_resume() force-suspend and force-resume VSP1, DU0 can tear down
CRTC1 against an already-suspended VSP1 or call vsp1_du_enable() before
VSP1 resumes, breaking CRTC1 output on resume.  Linking rcdu->ddev->dev
instead of rcdu->dev would order master DU0 against VSP1.

[Severity: Medium]
Can unbinding component DU1 race with rzg2l_du_shutdown() on master DU0
and cause a use-after-free of ddev?

device_shutdown() holds device_lock(parent) and device_lock(DU0), while
a sysfs unbind of DU1 only takes device_lock(DU1) and component_mutex:

CPU0                              CPU1
device_shutdown(DU0)              unbind_store(DU1)
  device_lock(DU0)                  device_lock(DU1)
  rzg2l_du_shutdown(DU0)            rzg2l_du_remove(DU1)
    ddev =3D platform_get_drvdata()     component_del(DU1)
                                        take_down_aggregate_device()
                                          rzg2l_du_drm_fini(DU0, true)
                                            component_unbind_all()
                                            dev_set_drvdata(DU0, NULL)
                                          devres_release_group(DU0)
                                            drm_dev_put(ddev)
    drm_atomic_helper_shutdown(ddev)  <-- use-after-free

Because rzg2l_du_shutdown() reads drvdata without taking a reference on
ddev or synchronizing with component unbind, DU1's devres resources and
ddev can be freed while drm_atomic_helper_shutdown() is still using
them.

Separately, rzg2l_du_drm_init() calls drm_dev_register() before
dev_set_drvdata(dev, ddev) (and without holding device_lock(DU0) when
triggered from DU1's component_add()).

[ ... ]

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/g=
pu/drm/renesas/rz-du/rzg2l_du_encoder.c
> index e147db784785a..320b1634e15c7 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> @@ -81,7 +81,8 @@ static void rzg2l_du_encoder_atomic_mode_set(struct drm=
_encoder *encoder,
>  	 * - LVDS path has DUTY H/L=3D4/3, 4/7 duty cycle.
>  	 * - DSI/RGB path has symmetric 50% duty cycle.
>  	 */
> -	if (renc->output =3D=3D RZG2L_DU_OUTPUT_LVDS0)
> +	if (renc->output =3D=3D RZG2L_DU_OUTPUT_LVDS0 ||
> +	    renc->output =3D=3D RZG2L_DU_OUTPUT_LVDS1)
>  		clk_set_duty_cycle(clk_parent, 4, 7);
>  	else
>  		clk_set_duty_cycle(clk_parent, 1, 2);

[Severity: Medium]
Does rzg2l_du_modeset_init_finish() set possible_clones too broadly for
RZ/G3E?

It sets encoder->possible_clones =3D (1 << num_encoders) - 1 for every
encoder.  On RZ/G3E, LVDS0 (DU0) and DPAD0 (DU1) have disjoint
possible_crtcs yet are advertised to userspace as mutually cloneable.

In addition, each DU shares a single dclk parent mux, so cloning LVDS0
or LVDS1 with DSI0 or DPAD0 on the same CRTC passes
drm_atomic_check_valid_clones(), and the second encoder's
clk_set_duty_cycle() overwrites the clock mux parent needed by the
first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797591758.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D12
