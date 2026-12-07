Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BE3606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtNN/O9x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 623E610E4CA;
	Mon,  7 Dec 2026 10:52:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C610310E4CA
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:52:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3D2D60CF1;
 Mon,  7 Dec 2026 10:52:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F591F00936;
 Mon,  7 Dec 2026 10:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796640734;
 bh=kqC704lr7Zp0e1oRTsThmggA8eO0U9e4w+uhWh3sZz8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KtNN/O9x0Rqaq+lHRd7mRPDkgcOWTDlsjwRxkZfeMslyD/ZcPhrXVAmiovfLioucb
 BDFd8AWQsgenvk38bZe1PQj186k3tDF/BTcpXrftMFA4ebZoYS/H26ANqZoIKRtGjA
 dtN9YxlfQs38KZxEHZoeXPn0PvaKyzLYkIVhCSbXNG3Vwcyd4tC8YntJpDtk1kvO5B
 epcw5jsyD4KovuL1KkY/zjVlVaijuC+x6vrWoK/QrniAGyrHGXHMaRih0Sod12LhQp
 H3ST0Wdak5QJ9aa1TuGxNCcHhUSR57IZ3G7id6lDrhZotxINUYL98NBIrD/NUQk8tP
 B5iIred3smeRg==
Message-ID: <sashiko-outbox-253827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] drm/bridge: dw-hdmi-qp: serialize HDMI audio
 callbacks with PHY enable/disable
To: "Frank Zhang" <rmxpzlb@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207102634.179537-1-rmxpzlb@gmail.com>
References: <20261207102634.179537-1-rmxpzlb@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:52:13 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: dw-hdmi-qp: hdmi->mutex destroyed before ALSA codec
  unbind
--

commit f4265bd3460da89855f6d18c1774bf7bbe1e4b4b
Author: Frank Zhang <rmxpzlb@gmail.com>

drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks with PHY enable/disa=
ble

This patch uses hdmi->mutex and hdmi->tmds_char_rate to serialize HDMI
audio and audio infoframe callbacks with PHY enable and disable in
dw_hdmi_qp_bridge_atomic_enable() and dw_hdmi_qp_bridge_atomic_disable().

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index 9842209288369..926032298efd4 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c

[ ... ]

> @@ -262,6 +265,7 @@ static int dw_hdmi_qp_audio_enable(struct drm_bridge =
*bridge,
>  {
>  	struct dw_hdmi_qp *hdmi =3D dw_hdmi_qp_from_bridge(bridge);
> =20
> +	guard(mutex)(&hdmi->mutex);
>  	if (!hdmi->tmds_char_rate)
>  		return -EOPNOTSUPP;

[Severity: Low]
Can hdmi->mutex be used after mutex_destroy() here (and in the other HDMI
audio and audio infoframe callbacks) during driver unbind?

dw_hdmi_qp_bind() allocates struct dw_hdmi_qp with devm_drm_bridge_alloc(),
but initializes hdmi->mutex with devm_mutex_init().  That ties
mutex_destroy() to component unbind rather than the bridge kref lifetime.

In rockchip_drm_unbind(), component_unbind_all() destroys hdmi->mutex
before drm_dev_put() runs drm_connector_cleanup(), which is where
connector->hdmi_audio.codec_pdev is unregistered.

If userspace still holds /dev/dri/card* open during unbind, the ALSA HDMI
PCM device stays registered and can still invoke these callbacks after
mutex_destroy() has run, triggering DEBUG_LOCKS_WARN_ON warnings under
CONFIG_DEBUG_MUTEXES.

Initializing hdmi->mutex with mutex_init() and destroying it in a
drm_bridge_funcs.destroy callback would match the bridge object lifetime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102634.1795=
37-1-rmxpzlb@gmail.com?part=3D1
