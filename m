Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C80606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKiwzC6d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CB1911252B;
	Wed, 16 Dec 2026 08:30:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D91811252B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:30:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D4CAD61828;
 Wed, 16 Dec 2026 08:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311801F00936;
 Wed, 16 Dec 2026 08:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409833;
 bh=WYWz6LZmVSCwnNbqR6z9TKIVlzaFhD3RuP0ymhceDO4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UKiwzC6dGWC+QbagC+z+nCNFXAY5zeDW3ClWHtLlXPjQRMVLzlBJ+Z6I7h32YsmOt
 i+w55ve/RNsteQ2jvZsSqfetBLm/wQjXb+SdsYYBowDvcBoAUB9QhLezi7QwM+q74R
 GGwT9V0Yqo+KSCabs16dEqYIdoyhYwOAdDiXpI6BJVvM9SaQSP7uLuKGl/MOnEZ5l7
 bZ2f4BrLUbH7ZcEc56OyNeAn0fXn/hIgDSDQXVsjvTpabpHURXtpUgrZSpCUkjotEa
 xKtKSPtPR9NVrdN14H55gYS4XVgZKztSgXEhDcuE2z6OByOwiC2nQ3QFI8ORqSXIny
 UMMXne+JanY1Q==
Message-ID: <sashiko-outbox-272514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/6] drm/panel: add VIEWE JD9365TX 7 inch DSI panel
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com,
 lee@kernel.org
In-Reply-To: <tencent_078C6F7CDC5BC17ECB11963C41FF02A0420A@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_078C6F7CDC5BC17ECB11963C41FF02A0420A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:30:32 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: missing SET_TEAR_ON parameter in
  jd9365tx_init_sequence()
--

commit d4e4eb2c139368380781070e3a1df96f1df28696
Author: Hefei <3066883572@qq.com>

drm/panel: add VIEWE JD9365TX 7 inch DSI panel

This commit adds a DRM panel driver for the VIEWE 7KF82 720x1280 Jadard
JD9365TX 2-lane MIPI-DSI panel, along with Kconfig, Makefile, and
MAINTAINERS entries.

> diff --git a/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c b/drivers/gpu/d=
rm/panel/panel-viewe-jd9365tx.c
> new file mode 100644
> index 0000000000000..9bd2641f82255
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c

[ ... ]

> +static void jd9365tx_init_sequence(struct mipi_dsi_multi_context *dsi_ct=
x)
> +{

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x00);
> +	/* TEAR_ON; Sleep Out / Display On follow in prepare() */
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_TEAR_ON);
> +	mipi_dsi_msleep(dsi_ctx, 30);
> +}

[Severity: Low]
Does this MIPI_DCS_SET_TEAR_ON write omit the required 1-byte tearing
effect mode parameter?

Passing only the command byte to mipi_dsi_dcs_write_seq_multi() emits a
0-parameter MIPI_DSI_DCS_SHORT_WRITE instead of
MIPI_DSI_DCS_SHORT_WRITE_PARAM, so controllers validating the packet
type may not enable tearing-effect output.

Using mipi_dsi_dcs_set_tear_on_multi() with MIPI_DSI_DCS_TEAR_MODE_VBLANK
(or MIPI_DSI_DCS_TEAR_MODE_VHBLANK) sends the standard 1-parameter DCS
command.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D4
