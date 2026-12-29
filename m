Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CAC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx3fZsX4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0D0E10E94F;
	Tue, 29 Dec 2026 16:33:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D5C710F811
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:33:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D4A6601E1;
 Tue, 29 Dec 2026 16:33:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249DB1F000D9;
 Tue, 29 Dec 2026 16:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798562027;
 bh=Ga0dSC8x1Cuiw8/7WcRW53Z6hevHMiGQ9uRkOkBi2hc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Cx3fZsX4wZkGB1GtctXg1Os4KMGXVQr8rMZ19LFYObLTY/4p8eypMjHfy1j+5i8Js
 4sCktpR42h7FJZJJoXkjK+6zBFR/W66JMRcNn2bmpO/J3u3pTti7ELfe8YTLjWlaTL
 XFz56ai4DuaQhlwA3tQs9QD3s5T5cF7erlFDcotbr4nYWrG8pZL55VaYq4Aljm6BG8
 XS00QNKk/mIm1wEpP4sjgqePXDDuxDa7f1+doR/hMj79M7z4dZE88FhXcj3LS05/DN
 YHDdqL/ucve4WSY9bik60X+mNYFYveZU60xqwWtLOCZBkCLBOP2VyETWmR6O8qTJbG
 Cz5DdhBaQUDnQ==
Message-ID: <sashiko-outbox-291799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/10] drm/msm: create the display connectors from
 common code
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-drm-msm-bridge-connectors-v2-4-24c961ad07cc@oss.qualcomm.com>
References: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
 <20261229-drm-msm-bridge-connectors-v2-4-24c961ad07cc@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:33:46 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm: commit message cites removed ->hw_init() instead of
  kms_init()
- [Low] drm/msm: msm_kms_init_connectors() passes NULL encoder for
  unhandled MDP4 DSI1
--

commit 7b19b78c4c9b5e625c147baefaea050553307d9b
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/msm: create the display connectors from common code

This commit moves the msm_dsi_modeset_init(), msm_dp_modeset_init(), and
msm_hdmi_modeset_init() calls out of the mdp4, mdp5, and dpu1 backends
into a common msm_kms_init_connectors() helper in msm_kms.c, having each
backend record its created encoders in struct msm_kms.

> the msm_*_modeset_init() dispatch into a common msm_kms_init_connectors()
> called from msm_drm_kms_init() after the backend's ->hw_init(), where the

[Severity: Low]
Should this say ->kms_init() instead of ->hw_init()?  struct msm_kms_funcs
has no ->hw_init() callback, and msm_drm_kms_init() calls priv->kms_init()
right before msm_kms_init_connectors(), matching the comment above
msm_kms_init_connectors().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
> index 9fa770db7a480..58898f23a0005 100644
> --- a/drivers/gpu/drm/msm/msm_kms.c
> +++ b/drivers/gpu/drm/msm/msm_kms.c
> @@ -262,6 +262,57 @@ void msm_drm_kms_uninit(struct device *dev)
>  		kms->funcs->destroy(kms);
>  }
> =20
> +/*
> + * Set up the bridges and connectors for the display sub-blocks, using t=
he
> + * encoders the backend created in ->kms_init().
> + */
> +static int msm_kms_init_connectors(struct drm_device *ddev)
> +{
> +	struct msm_drm_private *priv =3D ddev->dev_private;
> +	struct msm_kms *kms =3D priv->kms;
> +	int i, ret;
> +
> +	/*
> +	 * The second link of a bonded DSI pair shares the first link's encoder
> +	 * and creates no connector of its own; msm_dsi_modeset_init() handles
> +	 * that internally, so it needs no special-casing here.
> +	 */
> +	for (i =3D 0; i < ARRAY_SIZE(kms->dsi); i++) {
> +		if (!kms->dsi[i])
> +			continue;
> +
> +		ret =3D msm_dsi_modeset_init(kms->dsi[i], ddev, kms->dsi_encoder[i]);
> +		if (ret) {
> +			DRM_DEV_ERROR(ddev->dev,
> +				      "modeset_init failed for dsi[%d]: %d\n", i, ret);
> +			return ret;
> +		}
> +	}

[Severity: Low]
Can this pass a NULL encoder to msm_dsi_modeset_init() for a non-bonded
DSI1 controller on MDP4?

On APQ8064, qcom-apq8064.dtsi defines dsi1 and apq8064_dsi_cfg maps it to
DSI ID 1, so a board DT enabling dsi1 populates kms->dsi[1], while
mdp4_modeset_init_intf() only handles dsi_id =3D 0 and leaves
kms->dsi_encoder[1] as NULL.

Previously MDP4 ignored kms->dsi[1], whereas now msm_dsi_modeset_init() ->
msm_dsi_manager_connector_init() -> drm_bridge_attach() returns -EINVAL
and aborts msm_drm_kms_init(), breaking working outputs as well.

If _dpu_kms_initialize_dsi() also recorded priv->kms->dsi_encoder[other] =3D
encoder for bonded pairs, this loop could skip entries with a NULL
encoder.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-drm-msm-br=
idge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com?part=3D4
