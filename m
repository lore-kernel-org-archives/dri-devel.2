Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0D1606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nScyllk5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78E1E10F0E4;
	Wed, 23 Dec 2026 12:53:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4950E10F179
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:53:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 800F760CF5;
 Wed, 23 Dec 2026 12:53:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B091F000D9;
 Wed, 23 Dec 2026 12:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030425;
 bh=E+NvL7ojasjzptRDUahfFn9oaO4wMIdsupUDusjRvoU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nScyllk5Dxt7tlOl3MQ48whaB4aJ67EMvLRFd3Be2CecqJg8w5nM3+HJ/sidbjk8Z
 Bup1jjFeaxRbTFYN1CYbofGPfCOL2OLDc/t0wTuP0KuuqFil0dAbQkE69BdzFUkwTa
 Q3ssUhbRPQXTiRCamRO0P8x93Tz4u2xxwiCEaCZ2quq5iT12z3+e4b4x8a9O10jE0J
 mpX8dN66jgvrhcOAjE6Bw0PxPwwcDGzNKDH6i4vM+vgYYIgcDJLfRYCDaQX59CIGjj
 jox6QYNMbTkepOcS9Qs5aD9S9UwO/WJRPRw759fpIIBnyNHd025ha7nxvHbYO8UdW6
 RraB5BsnprJlQ==
Message-ID: <sashiko-outbox-286158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/27] drm/connector: Add optional HDMI 2.1 TxFFE level
 control
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-18-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-18-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:53:44 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/connector: frl_set_ffe_level() lacks per-lane HDMI 2.1
  TxFFE control
--

commit 9901bc5e1d3f398cb0c058d3d8914120936273a7
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/connector: Add optional HDMI 2.1 TxFFE level control

This commit adds the supported_ffe_level field and optional
frl_set_ffe_level() callback to struct drm_connector_hdmi_funcs, along
with validation in drmm_connector_hdmi_init() for HDMI 2.1 TxFFE level
control.

> diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
> index f19bae9701e3f..1b0df6b3a8b0e 100644
> --- a/include/drm/drm_connector.h
> +++ b/include/drm/drm_connector.h

[ ... ]

> @@ -1734,6 +1745,24 @@ struct drm_connector_hdmi_funcs {
>  	 */
>  	int (*frl_fallback_tmds)(struct drm_connector *connector);
> =20
> +	/**
> +	 * @frl_set_ffe_level:
> +	 *
> +	 * Callback invoked by the FRL link training helper to set the TxFFE
> +	 * (Transmitter Feed-Forward Equalization) level. The level is reset
> +	 * to 0 whenever training starts at a given FRL rate, then raised one
> +	 * step at a time, up to @supported_ffe_level, each time the sink
> +	 * requests a TxFFE level increase during LTS:3.
> +	 *
> +	 * This is mandatory if @supported_ffe_level is non-zero, and ignored
> +	 * otherwise. In the latter case, any TxFFE level update request from
> +	 * the sink makes the helper fall back to LTS:L (legacy TMDS).
> +	 *
> +	 * Returns:
> +	 * 0 on success, a negative error code otherwise.
> +	 */
> +	int (*frl_set_ffe_level)(struct drm_connector *connector, u8 ffe_level);

[Severity: Medium]
Should frl_set_ffe_level() accept per-lane TxFFE levels instead of a single
link-wide ffe_level?

In HDMI 2.1 LTS:3, each FRL lane has its own SCDC Ln0..Ln3_LTP_req nibble,
and 0xE requests advancing TxFFE on that specific lane independently.

If a sink requests 0xE on individual lanes across separate FLT_update cycles
(e.g., Ln0, then Ln1, Ln2, Ln3), a single link-wide level alters untouched
lanes and prematurely exhausts supported_ffe_level, forcing link training to
fall back to legacy TMDS and drop high-bandwidth HDMI 2.1 modes.

The sibling frl_set_ltp() callback already takes per-lane parameters, and
PHY hardware such as rk_hdptx_frl_ffe_config() exposes per-lane TxFFE
registers.  Passing per-lane levels (like frl_set_ltp()) or a (lane,
ffe_level) pair avoids baking a link-wide limit into this interface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D18
