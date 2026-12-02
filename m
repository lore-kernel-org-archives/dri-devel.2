Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A58A606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbhXME6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9C58112367;
	Wed,  2 Dec 2026 16:36:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 370CB112367
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 16:36:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DC32845168;
 Wed,  2 Dec 2026 16:36:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521951F0092A;
 Wed,  2 Dec 2026 16:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796229394;
 bh=soaI0syHAjPoiyOBQpgVb0kuBZGYZKNcgOYwV2tXU/o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BbhXME6yhGhYsPrxTAqP8dlFdEw9hks2rdq39raJpJxOCUwRkk33xHyA81Bf4CbPn
 Pyw9H7X/yG23xqlw55DBi2tfm15ug711FWYMTws21pX67U77fzqSnqIwoX68Wo7/Pp
 FxM7mgDjoo+rUAICeM4pnr5b6waswDjtoHUzIGjjjsARoYXOF20iF2YDYExAcR35sq
 V8CFYSQx4VdyT+5WSbVEuFAwrsCk1/GPdY6rcmez2H1pBTrFKFUv07MAmEzZX3ZJv8
 wjMyUZB+KVzwjiTc12ZhuFY9XpNFEHpECA0uykeP6tp7Uy7pOcaTh3e8PS7kqJIfs1
 MwTzkEgxr5ssA==
Message-ID: <sashiko-outbox-246230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/16] drm/bridge: inno-hdmi: Add .disable platform
 operation
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-jh7110-clean-send-v9-7-6e546abf0ee8@samsung.com>
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
 <CGME20261202162823eucas1p23bffd32acd11c19158cd713c91400a14@eucas1p2.samsung.com>
 <20261202-jh7110-clean-send-v9-7-6e546abf0ee8@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:36:33 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: inno-hdmi: LIFO teardown inversion in
  atomic_disable()
--

commit fa1076c5905c14ed22ffc675387f7daefd68b005
Author: Michal Wilczynski <m.wilczynski@samsung.com>

drm/bridge: inno-hdmi: Add .disable platform operation

This commit adds a .disable callback to struct inno_hdmi_plat_ops and
invokes it in inno_hdmi_bridge_atomic_disable() for platform-specific
power-down sequences.

> diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/=
inno-hdmi.c
> index b1087f3e86a6a..556edb5282a78 100644
> --- a/drivers/gpu/drm/bridge/inno-hdmi.c
> +++ b/drivers/gpu/drm/bridge/inno-hdmi.c
> @@ -881,6 +881,10 @@ static void inno_hdmi_bridge_atomic_disable(struct d=
rm_bridge *bridge,
>  					    struct drm_atomic_commit *state)
>  {
>  	struct inno_hdmi *hdmi =3D bridge_to_inno_hdmi(bridge);
> +	const struct inno_hdmi_plat_ops *plat_ops =3D hdmi->plat_data->ops;
> +
> +	if (plat_ops && plat_ops->disable)
> +		plat_ops->disable(hdmi->dev);
> =20
>  	inno_hdmi_standby(hdmi);
>  }

[Severity: Medium]
Should inno_hdmi_standby(hdmi) run before plat_ops->disable(hdmi->dev)?

On the enable path, inno_hdmi_setup() runs plat_ops->enable() in
inno_hdmi_config_video_timing() before powering on the controller via
inno_hdmi_power_up() -> inno_hdmi_sys_power(hdmi, true).  Calling
plat_ops->disable() first powers off the PHY and gates the pixel/TMDS
clock while the controller is still active, and inno_hdmi_standby() then
writes to HDMI_SYS_CTRL and the internal PHY registers after their TMDS
clock source has been turned off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-jh7110-cle=
an-send-v9-0-6e546abf0ee8@samsung.com?part=3D7
