Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FEB606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaYLa5aW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F92B10E474;
	Sat, 12 Dec 2026 16:47:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F13C10E474
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:47:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2980144F98;
 Sat, 12 Dec 2026 16:47:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9851F00936;
 Sat, 12 Dec 2026 16:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797094067;
 bh=ddovxkCd190PTGeq019pHaH0s3uXLp8Dv6nZTeK7amc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WaYLa5aW8DsDXL67SFiyD5o0GVXp2fvPT54z2xb/xhyOwM12ftyBWrCUDRhHSDE7B
 F4KacRB7g2iC9Av813rcQD82SoV5FI/6uM7u1FV4lpn1eBafIe+A3s2IL7gz4pOrio
 MKCyHAc++U7s+PCbpHzTycO6ceL8FuHL0Fu+UBEszsS2DSkFbYhmHhmBymCA0Vg+HY
 Y2uHCPAQo017Mjgqq8/REJI/dkqPXOwG3slmiQwTDSfPy4tSy5dI4xLGBURaHDgBVw
 aeWsMyCE81kAKz0ROghN6iCRzSCrGvFsBBnagqVl1+5vdJnF9pk1qHnvKvZ+sY0zom
 p8OxtIOds78QA==
Message-ID: <sashiko-outbox-265809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi: Fix use-after-free during device
 removal
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_2CE61F0AC870302E1D215140EC579EBC3807@qq.com>
References: <tencent_2CE61F0AC870302E1D215140EC579EBC3807@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 16:47:46 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/bridge: dw-hdmi: devm_free_irq() in dw_hdmi_remove() breaks
  ingenic
--

commit c6b4e553a11984774fd1183771e5dcf92607fac2
Author: Lingfei Cheng <chenglingfei@foxmail.com>

drm/bridge: dw-hdmi: Fix use-after-free during device removal

This commit saves the IRQ number in struct dw_hdmi during probe and
explicitly releases it with devm_free_irq() at the end of dw_hdmi_remove()
so the IRQ is freed before devres frees the internal I2C state.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/=
bridge/synopsys/dw-hdmi.c
> index d63cd7a9f243b..9644b97f6351b 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c

[ ... ]

> @@ -3618,6 +3620,8 @@ void dw_hdmi_remove(struct dw_hdmi *hdmi)
>  		i2c_del_adapter(&hdmi->i2c->adap);
>  	else
>  		i2c_put_adapter(hdmi->ddc);
> +
> +	devm_free_irq(hdmi->dev, hdmi->irq, hdmi);
>  }
>  EXPORT_SYMBOL_GPL(dw_hdmi_remove);

[Severity: High]
Can devm_free_irq() trigger a WARN_ON(-ENOENT) and leave the IRQ armed
when dw_hdmi_remove() runs from a devm cleanup action?

ingenic_dw_hdmi_probe() registers ingenic_dw_hdmi_cleanup() via
devm_add_action_or_reset() instead of a platform_driver .remove callback.
During teardown, devres_release_all() splices all devres entries off
dev->devres_head onto a local todo list before running callbacks.

When ingenic_dw_hdmi_cleanup() calls dw_hdmi_remove(), devm_free_irq()
searches the empty dev->devres_head, hits WARN_ON(-ENOENT), and skips
freeing the IRQ.  release_nodes() then frees hdmi->i2c before calling
devm_irq_release(), leaving the use-after-free unfixed on ingenic-dw-hdmi.

Using request_threaded_irq() in dw_hdmi_probe() paired with free_irq() in
dw_hdmi_remove() avoids the devres lookup and works in both .remove
callbacks and devm actions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_2CE61F0AC87=
0302E1D215140EC579EBC3807@qq.com?part=3D1
