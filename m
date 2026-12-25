Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4294F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5ZFEicw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6394C10E00D;
	Fri, 25 Dec 2026 06:06:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2219910E00D
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 06:06:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 477CD6062A;
 Fri, 25 Dec 2026 06:06:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21591F000DA;
 Fri, 25 Dec 2026 06:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798178778;
 bh=qnYF+ZUUNHT5+HKb2ojZYqocB9Y5z633Kh8mWtDu5dc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F5ZFEicwWpk4Wund45OOs0rIY4cz0MHjjFtaJPTg8qa3/fluEH0UQGGjQT+dVpCQj
 jghR05vXyypw10ULoCwRFsJDkbBcyBpolRwGk1jd4rUUtYwbyVq5VWuxmoO/ufrhv+
 fth8nxbn8kr8+Ni1y8GmQAjbcEjW+ROxfJLuAKcQX2+CNZMpxbRfdtoWQgJqNSlo6Y
 ucN//gUZcHMlMnuVFH5aW48eiBlaaILnIjRdYJ4vSZfNJNOU7DP/1i+O+s9g9Qntde
 B7bLs+IdSCjiEAGr6uh5WJv0g+u9Yyr/jpAaJ1SUeidYLX2fnpLnSnfmmsELblH9hM
 /zw9QRZYApAyg==
Message-ID: <sashiko-outbox-287940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/disp: program HDMI audio AVAL on MCP89
To: "Hiraku Sato" <hirap1939@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225054533.203088-1-hirap1939@gmail.com>
References: <20261225054533.203088-1-hirap1939@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 06:06:17 +0000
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
- [Medium] drm/nouveau/disp: rounded 26667 AVAL causes 12.5 ppm HDMI ACR
  drift on MCP89
--

commit 391853460d6cecc26e0785f7b602d9d8d50b6279
Author: Hiraku Sato <hirap1939@gmail.com>

drm/nouveau/disp: program HDMI audio AVAL on MCP89

This commit adds an MCP89-specific HDMI control callback that writes
24 MHz audio clock reference (AVAL) values for each sample rate before
calling gt215_sor_hdmi_ctrl().

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/mcp89.c
> index e0c5fb6df3d72..73a539bb9a8be 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> @@ -26,6 +26,40 @@
> =20
>  #include <nvif/class.h>
> =20
> +/*
> + * Audio clock reference values (AVAL), one per sample rate, in the order
> + * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.  Their reset
> + * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so each
> + * value here is 24000000 * N / (128 * fs).  With the reset values the
> + * ACR packets are wrong and the sink mutes the audio.
> + */
> +static const u32
> +mcp89_sor_hdmi_aval[] =3D {
> +	24000, 26667, 26667, 26667, 24000, 24000, 24000, 24000,
> +};

[Severity: Medium]
Does rounding mcp89_sor_hdmi_aval[] to 26667 for the 44.1 kHz family
introduce a permanent +12.5 ppm HDMI ACR CTS error?

With the default NVAL values (6272, 12544, 25088), the exact AVAL at
24 MHz is 80000 / 3.  Rounding up to 26667 makes an ACR-locked sink
recover a clock 12.5 ppm slower than the HDA stream, overflowing its
receive FIFO and causing periodic clicks or dropped samples.

In drivers/gpu/drm/tegra/sor.c, tegra_sor_hdmi_audio_enable() avoids a
fractional AVAL at 24 MHz by pairing AVAL =3D 20000 with NVAL =3D 4704, 940=
8,
and 18816 for 44.1, 88.2, and 176.4 kHz.  If the NVAL registers are
writable on MCP89, programming those pairs would give an exact 0 ppm ratio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225054533.2030=
88-1-hirap1939@gmail.com?part=3D1
