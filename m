Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7034606A32F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 08:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAvSbBDt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64A1110E0CD;
	Sat,  5 Dec 2026 08:47:04 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C2A110E0CD
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:46:58 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-386c71feeeaso2208176eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 00:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460417; cv=none;
 d=google.com; s=arc-20260327;
 b=jVnu94v09NdcDq3FkyK/+nVuVHEQgVe1IHz4miYf0+w9zRwwpL1+w9Tl6H5ExqCigP
 GXO1NL2ae0biycG+0I5TzdtXqakGUaLw1YtlWIGm7JvBdIxA27TgUL1v5tEIZsobv51Y
 s9F+kXhZpI9zzBinoZ6trXXhd00k8lKkyKxMVJaI3PlmpdFcpDKWk2CMsX9FyAnuTEtC
 qea8EltOZDekyA/+ww9mOgjTCZNbePrLC/wGdlURaiCWOZVIVrrDllU5zLMgnjj3tVN/
 sGDUQK5o1aD1hNwSlxitNC/dSKJweiiGbNVpN8FmRsbR8jv463J4Kv2wqwE7hu2xKuwh
 kq3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
 fh=Wdc6kVdabN2V8yl/2VhIbnt3X2kGyPixJgGTeZC8XoQ=;
 b=mZ97WdPYUEYfHNEZH2FBTnterQ+Bmgq3HlMXdHlLuAkILQ61f6OLcq1KX1VkU1xI0q
 rsN7LMP+Xup1WAsfLOt8bwN1gvbW8TgEn9p5EsVA91rWPBuYMVad4aiIYH+I011SpAbL
 gtbi0ZOHeZ7tb3T20WHzd0JjNmKjArKAzHYE/PADBKndKII1ELwo/4TQiI7DJuYWaiFd
 tcjTQFt+8ARk8HVBf8o/wcOBuNfGuyKsP1Aan1YFmG9XIX+eP5Ouz1Cr6fQykolApuKN
 vHPGv9uNT0lsvAQCEi/YNdKmRwb3VTOhtKgApZ6Iig46skduJwy7vMtdTGlEenGEqwN1
 kIJw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796460417; x=1797065217; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
 b=nAvSbBDtBFzLyH/EZ9JkS/fSgx72c98lvhTKNiNFW46Ni7TKYjcsEkfBFsksQwaJdd
 vp4K5ItuvUIW5nbMyAzowq4ubsg+rv7qso0MKPJZkmZ/Jxs3r3AlQH34pMn0VvunjafJ
 XWhEbin+WIjdMIz7gzVI64vmLI/05wkIQvGV7HyR2+Ot7v/ESB06xe3BOSPqE6H0+WDM
 OGS0V/BBSbk9x4GQ7UmN4ZPVAE7RNyr2AB+4my0NIl5EgCnhgGg6RvYtX9IHOV44xtKl
 B94rWpTVVlgf5Sy7LRH4R1qP4u0W/09UurbnvD+U93aY2Tv5UM5hKRuJBbSrOPlDSLgL
 jSqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796460417; x=1797065217;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
 b=iVQW+wdWVaqZwuyCIs7cQ6phNBua5Het6ABct6Zu8ClOQI30q8tHVJ4bFTEm+7w8Cw
 3t4Z1S/D+5SPSYl9SLlYeXzVgLyHZLfaBeqyYKc5L0INHlIBpQOkkZH60pW0dGh5bBaE
 /MpTQ2pYi8oBZZ4p1DgvgEbIAsqRZavkOTMhZSQaC1SAaSQdH6g3dmG61rjGn3IHpLHm
 aI1On9Wto45i+JhMoFJf7fHipl06lBV9tUz0Q6r4VvzNgq4Rx53E5h+Ssz/J0cE2kdaa
 qa+SZRUfOZUcRLItJaEDxKCSfja2PisbPz4ywwPxgf9WdAFGFEJ/PNN41xyPvpJEPaU4
 WfVA==
X-Forwarded-Encrypted: i=1;
 AL+hErHRVEfpCNPidvkdTZr00yuCd2vWE2rwIvQ85vQdNQtQCReYaTxhBo936+jsy3zY3qp5NPbk6jV8nqI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEGln7lyPq60nHNSEzPVNFcswoCO1qk8ZLtu05VY+r1tNKcolg/
 AY20qVmivqtLWGBLGLG3KeIFoo1hPRccgVh533tKui8YA74Ya9WpuuZWbOrT969nSp8FCVTen58
 MsyFyVjfJBdLa7mtZpbyYjqn1wd0On7Q=
X-Gm-Gg: AZFdTZfU2jS1MCzAFbdgvyIqB/cn9/0Ew9ESQKyTl9xuC8CoITF2tG3eB15vlVdVaBo
 wI+b5AU2p00ApWadnVL0M1z2mxd1O4ExpqUpQcE5xyxZkkimFZ/+dx+2hiqwbeVkOgOViW9nkRi
 7yw4BPQSPDh06w/Zdu/lL/QiHofs9mJMylkmjkRlfz1e7OPk8or7017mFwNvuRyPRylLMal2gx+
 N7ZlYbCQ4GKvHPA7pL1dPf8KCcIA5Fo92nL9KHF6LGSG3tZ23nLKN98KoNDAAxfYN9W7hMFFU63
 MCwBbspC5gzmhCpMIf048fsiNtOlwxWtjDbUtZX60b0rwkKboIq/Hbe8PK3nTF5pdbTZmxvsw0x
 a3s71U5oxe78Its0pJAEwXNvVnyKgZqGgWzrCecIhB0AoWDd5dpdE70qyh8jLPmAs2HIQnzGi/V
 rjCZQoN8dT4/K44MOYTyjQfYyBR/chbvwB1dOZkzCutz8Regjkrqo=
X-Received: by 2002:a05:693c:831a:b0:383:b90a:3535 with SMTP id
 5a478bee46e88-387521b3227mr4437025eec.24.1796460417211; Sat, 05 Dec 2026
 00:46:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-4-clamor95@gmail.com>
 <sashiko-outbox-249210@kernel.org>
In-Reply-To: <sashiko-outbox-249210@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:46:45 +0200
X-Gm-Features: Aa3M54pvENreVrBrLdkaycmcU5BJIPRyPRb8HVSM8shBuZ4ITC6qaSkgErojhfw
Message-ID: <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:26=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
> - [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
>   dependency
> --
>
> commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Convert to use OF bindings
>
> This commit converts the AAT2870 MFD core, regulator, and backlight drive=
rs
> to use Device Tree bindings and gpiod helpers, removing platform data
> support and the MFD cell registration table.
>
> > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > index c7ff8997beb15..889155282b82f 100644
> > --- a/drivers/mfd/Kconfig
> > +++ b/drivers/mfd/Kconfig
> > @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
> >       select MFD_CORE
> >       depends on I2C=3Dy
> >       depends on GPIOLIB || COMPILE_TEST
> > -     depends on GPIOLIB_LEGACY
> >       help
> >         If you say yes here you get support for the AAT2870.
> >         This driver provides common support for accessing the device,
>
> [Severity: Low]
> Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
> (or OF || COMPILE_TEST)?
>
> The driver no longer uses the MFD core API after switching to
> devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
> devm_of_platform_populate() compiles to a stub that unconditionally
> returns -ENODEV, causing aat2870_i2c_probe() to always fail.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index 5d43fd1da96e9..f5409dd91efb3 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *c=
lient)
>
> [ ... ]
>
> > +     ret =3D devm_of_platform_populate(&client->dev);
> > +     if (ret) {
> > +             gpiod_set_value_cansleep(aat2870->en_pin, 0);
> > +             return dev_err_probe(&client->dev, ret, "Failed to popula=
te cells\n");
> >       }
>
> [Severity: Medium]
> Can this populate the root Device Tree node and leak child devices if
> client->dev.of_node is NULL?
>
> Because aat2870_i2c_driver retains .id_table, an I2C client can still bin=
d
> without a Device Tree node (for example via sysfs new_device).  When root
> is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
> and populates top-level DT nodes under &client->dev.
>
> On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
> NULL, leaking any devices populated during probe.  Dropping .id_table or
> returning an error when client->dev.of_node is NULL would prevent this.
>

Should I drop .id_table? Since this driver was set for removal due to
lack of in-kernel users I see no benefit in keeping .id_table. The new
device using this driver (LG Optimus 2X P990) I am going to upstream
relies on device tree.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D3
