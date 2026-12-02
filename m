Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A26606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHZkPpfw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73C5B10E0F9;
	Wed,  2 Dec 2026 16:43:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A769D10E633
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 16:43:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E674F6291A;
 Wed,  2 Dec 2026 16:43:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B071F00893;
 Wed,  2 Dec 2026 16:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796229805;
 bh=1gJ8PlHG+ADNrT2aAl8pQ3KKFDGil6OMnx0tEhhvtVc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZHZkPpfwMr4ZYMmW+9opLE8BHinwhtcVf28sbKHZNYaapvKjqTeu7m/JW6TRpV0/c
 f3uJy0M0HiZtGRWFbpiM7Vsc3YWEEniD4d9k4Xg0g/4PGTFn147JtB39+ckJ5j+zkm
 D6tXyktJ5C+ImKZpUY4E/lY/hiioqKfH/jh0yNDvZU6L8XM/Flvfq+J/iGjaR0T1Lb
 hBXmvn6CH7xShM3hPxJm/9+yjHrPj7kVcV+Bxrv91frS3o20sfgjswxB/sWcEtZsZI
 brph5PZXOeR/R6hnFnkvu7Myr6Vdfm/ADgZiE7PEWZ5bRvC8WV0VNW+ImuhF46vfZC
 g/xUYV/zhQC9w==
Message-ID: <sashiko-outbox-246243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/16] soc: starfive: Add jh7110-hdmi-subsystem driver
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-jh7110-clean-send-v9-12-6e546abf0ee8@samsung.com>
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
 <CGME20261202162833eucas1p23d3248bad3e410fd139cf9986b5fc2b3@eucas1p2.samsung.com>
 <20261202-jh7110-clean-send-v9-12-6e546abf0ee8@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:43:24 +0000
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
- [Medium] soc: starfive: mismatched regmap stride and val_bits in
  jh7110-hdmi-subsystem
--

commit 5b33973f185cb9247ee9bbc7f69aabd7f879bc50
Author: Michal Wilczynski <m.wilczynski@samsung.com>

soc: starfive: Add jh7110-hdmi-subsystem driver

This commit adds the parent driver for the StarFive JH7110 HDMI subsystem,
which creates a shared MMIO regmap and populates the HDMI PHY and
controller child devices.

> diff --git a/drivers/soc/starfive/jh7110-hdmi-subsystem.c b/drivers/soc/s=
tarfive/jh7110-hdmi-subsystem.c
> new file mode 100644
> index 0000000000000..b01dc66450f51
> --- /dev/null
> +++ b/drivers/soc/starfive/jh7110-hdmi-subsystem.c
> @@ -0,0 +1,72 @@
[ ... ]
> +static const struct regmap_config starfive_hdmi_regmap_config =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 8,
> +	.max_register =3D 0x3fff,
> +};

[Severity: Medium]
Should starfive_hdmi_regmap_config set .val_bits =3D 32, .reg_stride =3D 4,=
 and
.max_register =3D 0x3ffc?

Both child drivers that use this shared regmap address registers at 4-byte
offsets (reg * 4), and inno_hdmi_regmap_config in
drivers/gpu/drm/bridge/inno-hdmi.c configures .reg_bits =3D 32,
.val_bits =3D 32, and .reg_stride =3D 4.  With .val_bits =3D 8 and the defa=
ult
stride of 1, regmap-mmio uses byte accessors (readb/writeb) instead of
32-bit accessors (readl/writel), does not check 4-byte alignment, and
causes regmap debugfs reads to step by 1 byte across intermediate byte
offsets (+1, +2, +3) of each 32-bit register slot up to 0x3fff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-jh7110-cle=
an-send-v9-0-6e546abf0ee8@samsung.com?part=3D12
