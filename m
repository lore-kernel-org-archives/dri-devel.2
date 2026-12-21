Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEE0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ju0+T1VC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB66510E2BD;
	Mon, 21 Dec 2026 11:03:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38E6B10E2BD
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:03:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 55839609F5;
 Mon, 21 Dec 2026 11:03:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE211F000D9;
 Mon, 21 Dec 2026 11:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797851026;
 bh=ks5tulIrJxFCwmc1p0An47X8M/pHM0cOJgaf8EDc10M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ju0+T1VC1yXtriMVQlwivedaAhpKHuwHqxDtTs3w1dNJ/rzl0FcY1DACbYnb5nGO4
 FKwUQHJhsbihlrH6XAFF43dJTllQvfQGeK79qnEN8rZu3U9UBy4+5KKMZuf2OBSm20
 Q4NM+u58zK2hoxmVVSDGX70/ygS+9wi79BmzzUhx49ajIq8iF3h79h6rtCqNUCSnWP
 4i/S9jrZF2odCzemhxddhkwDcmxIt7rgR7xZFBHVklPnycp82HXMteTnnYoFCGi5wX
 N9R23B9ioOqz7tMdZXu6TxDVuX4F4uimgJshhQ4pta3h4VGWqCt9XDtMjsgNuydnaH
 wLerVliqbr3cw==
Message-ID: <sashiko-outbox-281515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled
 rates without sink SCDC
To: "Alexey Charkov" <alchark@flipper.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:03:45 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/display: hdmi_clock_valid() omits info->is_hdmi in
  scrambling check
--

commit e3b4dc1f771dfc3b8cd360e5f6654a71fdab80ec
Author: Alexey Charkov <alchark@flipper.net>

drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC

This commit rejects TMDS character rates above 340 MHz in hdmi_clock_valid()
when the sink does not advertise SCDC scrambling support.

Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.o=
rg/

> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gp=
u/drm/display/drm_hdmi_state_helper.c
> index 7cdb7ca3dc12f..0d56701611da4 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> @@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *connect=
or,
>  	    clock > connector->hdmi.max_tmds_char_rate)
>  		return MODE_CLOCK_HIGH;
> =20
> +	/* Rates above 340MHz need scrambling, which is set up through SCDC */
> +	if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
> +	    !info->hdmi.scdc.scrambling.supported)
> +		return MODE_CLOCK_HIGH;

[Severity: Low]
Should this check also require info->is_hdmi (and info->hdmi.scdc.supported)
to match drm_scdc_sink_supports_scrambling()?

drm_parse_cea_ext() parses HF-VSDB/HF-SCDB via drm_parse_hdmi_forum_scds()
independently of the HDMI 1.4 VSDB, so a malformed EDID with HF-VSDB/HF-SCDB
and SCDC_Present but no H14b-VSDB leaves info->is_hdmi false while setting
info->hdmi.scdc.scrambling.supported.

In that case a >340 MHz 8 bpc RGB mode passes hdmi_clock_valid(), and
drm_connector_hdmi_enable_scrambling() then fails with -EINVAL at enable ti=
me
because drm_scdc_sink_supports_scrambling() requires info->is_hdmi, leaving
the link unscrambled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-hdmi-scdc-=
max-rate-v1-0-d0c2a13cb690@flipper.net?part=3D1
