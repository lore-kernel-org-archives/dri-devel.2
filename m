Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A709606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJthxWJ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7C5610F736;
	Mon, 14 Dec 2026 15:22:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F413110E897
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:22:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E853C6202C;
 Mon, 14 Dec 2026 15:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E4F1F01564;
 Mon, 14 Dec 2026 15:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797261738;
 bh=ocfc5PCVPTKC5Vpo/ZoinaQ1HG8ivljZRdt61yVLJ+s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GJthxWJ9/u/gLt0UYOvT1NHNnyZTcaDqOFbXAl9KjhgZ7/UCdAO2//S5Q8vnWhNnK
 3mixrAT8Gz85pT+axtnla4lYiZHatEJtp+EotqwS1ro73+gTS8FNDm2EHBLc02XL2v
 AdKfNB+NesYS+x3kabKUs06+xaiPOxj8jsi7CVStl/n3NTt2DAdOjD3mSJWUptQ68n
 09EGLV1hpMybmh+OlC5LJcEJMK7n5TYRZ9xPl2Bk1xkIEKQIsuBTtpN5+5x9uym5u0
 sPyxzJzl/sL7bm9jlcbaUmyWPG5qjQaGeRufXqjslotpkeq2d4+o9nbopKiHSAQSrt
 2415dLGo9JY8w==
Message-ID: <sashiko-outbox-268849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] video: backlight: lm3533: Support getting LED
 sources from DT
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214151034.46226-1-clamor95@gmail.com>
References: <20261214151034.46226-1-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:22:18 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] backlight: lm3533_bl_setup() leaves unlisted HVLEDs mapped to
  control bank
--

commit 8a3fe25668c559fbfabb07d19d389d070a0fce47
Author: Svyatoslav Ryhel <clamor95@gmail.com>

video: backlight: lm3533: Support getting LED sources from DT

This commit reads the led-sources device tree property in lm3533_bl_setup()
and updates LM3533_REG_OUTPUT_CONF1 to map the specified HVLED outputs to
the backlight's control bank.

> diff --git a/drivers/video/backlight/lm3533_bl.c b/drivers/video/backligh=
t/lm3533_bl.c
> index fd6e7f4f1f61c..022424e89edca 100644
> --- a/drivers/video/backlight/lm3533_bl.c
> +++ b/drivers/video/backlight/lm3533_bl.c

[ ... ]

> @@ -243,6 +249,42 @@ static int lm3533_bl_setup(struct lm3533_bl *bl)

[ ... ]

> +	for (int i =3D 0; i < num_leds; i++) {
> +		if (led_strings[i] >=3D LM3533_HVCTRLBANK_COUNT)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "HVLED index exceeds maximum 1: %u\n",
> +					     led_strings[i]);
> +
> +		output_cfg_val |=3D ctrlbank << led_strings[i];
> +		output_cfg_mask |=3D BIT(led_strings[i]);
> +	}
> +
> +	if (num_leds) {
> +		ret =3D regmap_update_bits(bl->regmap, LM3533_REG_OUTPUT_CONF1,
> +					 output_cfg_mask, output_cfg_val);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can this leave an unlisted HVLED mapped to ctrlbank in
LM3533_REG_OUTPUT_CONF1?

At reset, HVLED1 (bit 0) defaults to control bank A and HVLED2 (bit 1)
defaults to control bank B. If a device tree defines backlight@0 (bank A)
with led-sources =3D <1>, output_cfg_mask only sets bit 1, leaving bit 0
cleared so both HVLEDs stay mapped to bank A.

Because lm3533_ctrlbank_enable() enables the entire control bank rather
than individual HVLED sinks, bank A then drives both HVLED1 and HVLED2
instead of HVLED2 alone, which can drive an unused pin or the wrong LED
string.

When num_leds is non-zero, updating both bits with
GENMASK(LM3533_HVCTRLBANK_COUNT - 1, 0) to route listed HVLEDs to
ctrlbank and unlisted ones to !ctrlbank would detach any unlisted HVLED
while leaving the register untouched when led-sources is omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151034.4622=
6-1-clamor95@gmail.com?part=3D1
