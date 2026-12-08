Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8C3606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKDhRNPb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0717110E0F5;
	Tue,  8 Dec 2026 11:49:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF54310E0F5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:49:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3CABC60EEB;
 Tue,  8 Dec 2026 11:49:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5C8A1F00936;
 Tue,  8 Dec 2026 11:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730579;
 bh=OB0qrjjJg/2AVXq0Eq2Mv05BkHCwCc2eZdazbovr5cI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FKDhRNPboALqsMwORN6EAlJnzGnCdCrfM1oNb/Dw2LBXhKVs4UIb0ohy381RJDIjh
 AbhmKXxdYMa1pvIuIIdnBOW4u8r8dyMM90brtI/J0QqnPTWkSQQkbxnjVMJSC642ky
 vhe0YkYxrFyA1tnwNLVXok4opYlauOMo+xmPm7FzjhkZ1Be+O2mPf0zwaRoxp9usZf
 hXw+pIjWz2u0slvXCXcNkqCiYUFQh9uzl+JxlitBs2jBUgNJIaqMvbViz8W9FxMnuj
 gQ1+lJ4ORXRUj1Rvl1nOlrtX8EFCHeV0SKICQMZXcW0+H73m1AvwGVd51wQDoGMx9g
 KZvrU+A4GHDYQ==
Message-ID: <sashiko-outbox-256328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 31/31] drm/msm/dp: don't forward PLL_UNLOCK_DET to
 the AUX interrupt handler
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-31-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-31-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:49:39 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: unsynchronized read of ctrl->link_clks_on in
  msm_dp_ctrl_isr()
--

commit 245ec522c5144cf01316db24b32ec95abb79e732
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: don't forward PLL_UNLOCK_DET to the AUX interrupt handler

This commit handles DP_INTR_PLL_UNLOCKED in msm_dp_ctrl_isr() instead of
forwarding it to msm_dp_aux_isr(), logging a warning when link clocks are
active or a debug message when the link is off.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index 1989000592e1f..30d3ed89fa0b9 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -3049,6 +3049,18 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *ms=
m_dp_ctrl,
> =20
>  	/* DP aux isr */
>  	isr =3D msm_dp_ctrl_get_aux_interrupt(ctrl);
> +
> +	if (isr & DP_INTR_PLL_UNLOCKED) {
> +		if (ctrl->link_clks_on)
> +			dev_warn_ratelimited(ctrl->dev,
> +					     "DP PHY PLL unlocked while link is active\n");
> +		else
> +			drm_dbg_dp(ctrl->drm_dev, "DP PHY PLL unlocked, link off\n");
> +
> +		isr &=3D ~DP_INTR_PLL_UNLOCKED;
> +		ret =3D IRQ_HANDLED;
> +	}

[Severity: Low]
Can reading ctrl->link_clks_on here race with link clock transitions?

msm_dp_ctrl_isr() runs in hardirq context from msm_dp_display_irq_handler()
without locking, while dp->irq and DP_INTR_PLL_UNLOCKED stay enabled.
msm_dp_ctrl_link_clk_enable() and msm_dp_ctrl_link_clk_disable() do plain
writes to ctrl->link_clks_on in process context, causing a data race:

CPU0                                CPU1 (<hardirq>)
msm_dp_ctrl_off_link()
  msm_dp_ctrl_link_clk_disable()
    ctrl->link_clks_on =3D false;
  phy_power_off()
                                    msm_dp_display_irq_handler()
                                      msm_dp_ctrl_isr()
                                        msm_dp_ctrl_get_aux_interrupt()
                                        if (ctrl->link_clks_on) <-- race

In addition, msm_dp_ctrl_get_aux_interrupt() reads REG_DP_INTR_STATUS via
readl_relaxed(), which does not order the following load of
ctrl->link_clks_on on arm64.  The handler can observe a stale true after
link clocks are disabled and emit a spurious active-link warning.

Using smp_store_release() when updating ctrl->link_clks_on, paired with a
read barrier (or non-relaxed readl()) and READ_ONCE() in msm_dp_ctrl_isr(),
would mark the cross-context access and enforce the ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D31
