Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F12606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIRY7bUE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045A210E37F;
	Fri,  1 Jan 2027 14:51:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 471C910E37F
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 14:51:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0053D43998;
 Fri,  1 Jan 2027 14:51:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79F41F000C4;
 Fri,  1 Jan 2027 14:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798815100;
 bh=nYTPninffSsrEHSFDrydex3H1z8/BFtVm4w9IR8slWc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DIRY7bUEDymQu4lwzXNCkphbfvnr+OWduOLHFeGhyOJOrke/Ln4zvIfhisUGWf7zs
 0JCIPZuhxIEeqphU5N9uKr6FB57Iu+M9mCpToSC8IvPhgV7C4RQnOmxl6430GX9NPU
 sZV4eZJUqQ+mCottfXMut8J+qbcOekp6dXU58fJBdstmYCgKfi2rmnJTYevK05sZwk
 BXFYstmxkEnyeQoqZpZ9d7IO2n2EdzlTkMaZEB+B6EvYelRKNNRkLft+rDoBwtf98n
 St7xyHnHylrH2Q+UIRLd6keV1noOeuvIce/tCnEaFAMV0KMJYABmcrQodBpQ44ScVN
 TyxwSVKZQc8wA==
Message-ID: <sashiko-outbox-294797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] backlight: qcom-wled: disable OVP IRQ outside
 wled->lock
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <179881396506.30927.16467473423046714002@whu.edu.cn>
References: <179881396506.30927.16467473423046714002@whu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 14:51:40 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] backlight: qcom-wled: wled_remove() calls disable_irq(0) when
  OVP IRQ absent
- [Medium] backlight: qcom-wled: stale wled->enabled on
  wled_auto_string_detection() error
- [Low] backlight: qcom-wled: missing mutex_destroy() for enable_lock in
  wled_remove()
--

commit 4a82c175ee7d3aa9ae5b5455352f6f6ce91b412e
Author: Keqin Zhang <2024302183046@whu.edu.cn>

backlight: qcom-wled: disable OVP IRQ outside wled->lock

This commit introduces an outer wled->enable_lock mutex to serialize
module enable and OVP IRQ lifecycle transitions, moving synchronous
disable_irq() and delayed work cancellation outside wled->lock.  It also
tracks wled->enabled and wled->ovp_irq_enabled and requests the OVP IRQ
with IRQF_NO_AUTOEN.

Link: https://lore.kernel.org/all/179790943910.243262.4702627617872226981@w=
hu.edu.cn/

> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backligh=
t/qcom-wled.c
> index a95eb67366429..19e23f88df6f9 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c

[ ... ]

> @@ -736,6 +770,7 @@ static void wled_auto_string_detection(struct wled *w=
led)
>  	if (!sink_valid) {
>  		dev_err(wled->dev, "No valid WLED sinks found\n");
>  		wled->disabled_by_short =3D true;
> +		wled->enabled =3D false;
>  		goto failed_detect;
>  	}

[Severity: Medium]
Can a regmap error in wled_auto_string_detection() leave wled->enabled
stale?

WLED3_CTRL_REG_MOD_EN is cleared earlier in this function without updating
wled->enabled.  If a later regmap call fails and jumps to failed_detect
(including the final re-enable), the hardware stays disabled while
wled->enabled remains true, breaking the check in wled_ovp_irq_handler().

[ ... ]

> @@ -1683,24 +1728,36 @@ static int wled_configure_ovp_irq(struct wled *wl=
ed,
>  				  struct platform_device *pdev)
>  {
>  	int rc;
> +	int irq;
> +	bool enable_ovp;
> =20
> -	wled->ovp_irq =3D platform_get_irq_byname(pdev, "ovp");
> -	if (wled->ovp_irq < 0) {
> +	irq =3D platform_get_irq_byname(pdev, "ovp");
> +	if (irq < 0) {
>  		dev_dbg(&pdev->dev, "OVP IRQ not found - disabling automatic string de=
tection\n");
>  		return 0;
>  	}

[Severity: Medium]
Does returning early without setting wled->ovp_irq cause wled_remove() to
call disable_irq(0)?

Previously wled->ovp_irq held the negative errno when the optional ovp
interrupt was absent (e.g. pm8941_wled).  Now it stays 0, and wled_remove()
calls disable_irq(wled->ovp_irq) unconditionally, disabling an unrelated
interrupt on !CONFIG_SPARSE_IRQ kernels or platforms with an active IRQ 0.

Guarding the call in wled_remove() with if (wled->ovp_irq > 0) would avoid
this.

[ ... ]

> @@ -1740,6 +1797,7 @@ static int wled_probe(struct platform_device *pdev)
>  	}
> =20
>  	mutex_init(&wled->lock);
> +	mutex_init(&wled->enable_lock);
>  	rc =3D wled_configure(wled);
>  	if (rc)
>  		return rc;

[Severity: Low]
Should wled_remove() also call mutex_destroy(&wled->enable_lock)?

wled_remove() explicitly destroys wled->lock, so omitting
mutex_destroy(&wled->enable_lock) skips the locked-at-teardown check and
magic poisoning under CONFIG_DEBUG_MUTEXES on driver removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179881396506.30927.=
16467473423046714002@whu.edu.cn?part=3D1
