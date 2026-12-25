Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0752606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 01:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXhMVhnq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 232D310E4B2;
	Fri, 25 Dec 2026 01:57:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D69DD10E4B2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:56:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DBEB760E62;
 Fri, 25 Dec 2026 01:56:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3A31F000DA;
 Fri, 25 Dec 2026 01:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798163816;
 bh=Psy7NkCXwX1R4wvltnwAaAcKcxZPUPpGTjfhtaRioqg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EXhMVhnqMHn1nteOaQ/0VIZ1uxGSm+7BeWZjap+uvia5qniXfFsN4tWaa86Bc4oG+
 IvFbGzMVpnGCXmS0sxGMzSamz1FwkOS9I7ArpZaGj8uCIijqMwJacekzxUKVdCyjHY
 MM0+qzxRv7MkRo1FmlGvMRAps28GVz5M6E0CIwoPVVOlieAdMJ7sjhZj73mapQkS7y
 huSy+B+xKyoNMax/+e1yt2bQoP2qZEVeabeC0KBiQYitdMaQhGE0H47vztSdQtjudp
 s2dpJkxjzznnLtglnpY10lvR8caJqvTWzwAWqqSAQyQ9XPVKVntCebU7fr/d85AKum
 OcTDbcFrJoJnA==
Message-ID: <sashiko-outbox-287841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] gpio: waveshare-dsi: Add support for the
 Freenove panel MCU
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_E9B7060CFB722A4BD767A1F6368F2DFDAC07@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
 <tencent_E9B7060CFB722A4BD767A1F6368F2DFDAC07@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 01:56:55 +0000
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
- [Medium] gpio: waveshare-dsi: regmap debugfs WARN_ON and infinite read
  loop on Freenove
--

commit a79f15f02e3f99b55392565c7d7b51ba7aa6b7a9
Author: Zhentao Lin <173039613@qq.com>

gpio: waveshare-dsi: Add support for the Freenove panel MCU

This commit adds support for the Freenove FNK0118C panel MCU by adding
per-compatible match data, serialising register writes with a delay, and
marking its registers unreadable to prevent repeated-start reads from
regmap debugfs.

> diff --git a/drivers/gpio/gpio-waveshare-dsi.c b/drivers/gpio/gpio-wavesh=
are-dsi.c
> index bf7fbcc95d411..781f4b38c79c4 100644
> --- a/drivers/gpio/gpio-waveshare-dsi.c
> +++ b/drivers/gpio/gpio-waveshare-dsi.c

[ ... ]

> @@ -46,6 +56,23 @@ static const struct regmap_config waveshare_gpio_regma=
p_config =3D {
>  	.max_register =3D REG_VERSION,
>  };
> =20
> +static const struct regmap_range freenove_fnk0118c_no_rd_ranges[] =3D {
> +	regmap_reg_range(0, REG_VERSION),
> +};
> +
> +static const struct regmap_access_table freenove_fnk0118c_rd_table =3D {
> +	.no_ranges =3D freenove_fnk0118c_no_rd_ranges,
> +	.n_no_ranges =3D ARRAY_SIZE(freenove_fnk0118c_no_rd_ranges),
> +};
> +
> +/* Keeps debugfs from issuing repeated-start reads */
> +static const struct regmap_config freenove_fnk0118c_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D REG_VERSION,
> +	.rd_table =3D &freenove_fnk0118c_rd_table,
> +};
> +

[Severity: Medium]
Does marking every register unreadable with max_register set and no
regcache break regmap debugfs reads?

Because max_register is non-zero, regmap_debugfs_init() still creates the
registers file alongside range.  When userspace reads registers,
regmap_debugfs_get_dump_start() finds no readable or cached registers,
leaving map->debugfs_off_cache empty and hitting WARN_ON() on every read.

Because regmap_debugfs_get_dump_start() leaves *pos unchanged and returns
0, regmap_read_debugfs() emits "00: XX\n" on every read without reaching
end-of-file, hanging readers like cat in an infinite loop while repeatedly
firing WARN_ON().  Reading the range file hits the same WARN_ON().

Providing a regcache with defaults for the written registers (so debugfs
prints cached values without touching the bus) or disabling debugfs for
this regmap would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DE2C9B9ED1D=
A7F3C68F4DDDFD630CCCAD909@qq.com?part=3D3
