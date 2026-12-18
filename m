Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE32606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhmkKR3W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 127CB113B96;
	Fri, 18 Dec 2026 23:33:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15B19113B96
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:33:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EBA46184E;
 Fri, 18 Dec 2026 23:33:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44991F000D9;
 Fri, 18 Dec 2026 23:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636808;
 bh=wtcL74FqgrCbixEZx8LqB3vli4OtTtrI48GOSee4uc8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dhmkKR3W23THXOe70RLt/LBZon0Wg5dsF/JR2pfnivEPpDUz9N/uiUcNs8pkpE8w8
 /VO4YVz6K7sx1ZL1RDZsGjThFzZaZpYDQlCHAhKGDrr8hRikbcWgQa4XP+dHSvXci1
 yfEd7f6M2KmINCWOKnIiPCLZpEzwDMvjnSxTOeHQXxISKMl9UQxUAWJfKv1I2uQgAJ
 6VUjkLtTONK5ugthS+Juh0nXrSmRl0r6xo969/oF0DRDKeSKS0j2Ec4OLcu6lX0uMd
 gVK/Hm0OiKZsdJ6CJLg1LUv4IYsYlRpb25u+o8wtNDSZz3wR1FivjXvWVnuHT9HItv
 ZMp0ipWw8JqAQ==
Message-ID: <sashiko-outbox-278801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 35/70] pmdomain: qcom: cpr3-gfx: Implement
 closed-loop voltage control
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-35-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-35-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:33:27 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pmdomain: qcom: cpr3-gfx closed loop can cross mem-acc
  threshold
- [Medium] pmdomain: qcom: inverted BUSY poll in cpr3_loop_request()
- [Low] pmdomain: qcom: Kconfig open-loop fallback contradicts
  cpr_cl_init()
--

commit 2eecd78a4ca169a9b554dbce9c41d9facc9d143b
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-gfx: Implement closed-loop voltage control

This commit adds software closed-loop voltage control for the MSM8996
GFX CPR3 controller using per-corner target quotients, floor bounds,
and an interrupt handler that steps the GPU rail voltage.

> diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> index df91739064fe8..58a1703b32161 100644
> --- a/drivers/pmdomain/qcom/Kconfig
> +++ b/drivers/pmdomain/qcom/Kconfig
> @@ -35,7 +35,9 @@ config QCOM_CPR3_GFX
>  	  Say Y here to enable support for the CPR3 controller of the GPU
>  	  rail on MSM8996 and MSM8996Pro. It sets the GFX supply voltage of
>  	  each GPU performance level from the open-loop voltages fused into
> -	  the part, keeping the memory accelerator setting in step with it.
> +	  the part, keeping the memory accelerator setting in step with it,
> +	  and lowers it further in closed loop when the controller clocks and
> +	  interrupt are described.

[Severity: Low]
Does this help text match cpr_cl_init()?  When the core clock or interrupt
is missing, cpr_cl_init() returns an error and cpr_probe() fails instead
of falling back to open-loop operation.

Either cpr_cl_init() should leave drv->cloop false when those resources
are omitted, or the Kconfig text should describe them as required.

> diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr=
3-gfx.c
> index e40fe35be9367..ea4d04f38318b 100644
> --- a/drivers/pmdomain/qcom/cpr3-gfx.c
> +++ b/drivers/pmdomain/qcom/cpr3-gfx.c

[ ... ]

> +static void cpr_cl_corner_init(struct cpr_drv *drv, struct cpr_corner *c=
orner,
> +			       struct cpr_corner *prev_corner, unsigned int n)
> +{

[ ... ]

> +	corner->cl_floor_uV =3D max(corner->corner.min_uV,
> +				  roundup(corner->corner.uV - cl->floor_range[n],
> +					  (int)drv->vreg_step));

[Severity: High]
Can closed-loop stepping lower VDD_GFX across the 745/825 mV MEM-ACC
threshold?

msm8996_gfx_acc_settings[] fixes TCSR 0xf004 to 0x0 for fuse corner 2
and 0x1 below the threshold, yet all fuse corners have min_uV set to
520 mV and cpr_restrict_corner() from commit "pmdomain: qcom: cpr-common:
add the corner threshold restriction" is never called.

For corner 4 (510 MHz, fuse corner 2), floor_range is 90 mV, so even at
the nominal 905 mV voltage cl_floor_uV is 815 mV, and negative fused
offsets drop it to or below 745 mV.  cpr_irq_handler() then steps vdd
down without updating TCSR 0xf004, risking GPU SRAM corruption or hangs.

Once a fuse corner 2 corner settles below corner 2 (fuse corner 1,
ACC 0x1), switching between them also inverts dir in cpr_commit_state(),
applying the TCSR ACC update in the wrong order relative to vdd.

[ ... ]

> +static irqreturn_t cpr_irq_handler(int irq, void *data)
> +{

[ ... ]

> +	guard(mutex)(&drv->lock);
> +
> +	/* Without a vote the controller clocks are off */
> +	corner =3D drv->threads[0].corner;
> +	if (!corner)
> +		return IRQ_HANDLED;
> +
> +	req =3D cpr3_loop_request(&drv->loop);

[Severity: Medium]
Is the busy poll condition inverted in cpr3_loop_request()?

When neither CPR3_IRQ_UP nor CPR3_IRQ_DOWN is set (for example when an
interrupt races with a corner switch in cpr_commit_state()), commit
"pmdomain: qcom: cpr-common: add the CPR3 software closed loop" polls
for CPR3_CPR_STATUS_BUSY being set rather than clear:

drivers/pmdomain/qcom/cpr-common.c:cpr3_loop_request() {
    ...
		cpr3_loop_enable(loop, false);
		readl_poll_timeout(loop->base + CPR3_REG_CPR_STATUS, status,
				   status & CPR3_CPR_STATUS_BUSY, 10,
				   CPR3_LOOP_TOGGLE_TIMEOUT_US);
    ...
}

CPR3_CPR_STATUS_BUSY is active-high, as in cpr3_loop_wait_idle().  As a
result, cpr3_loop_request() exits immediately while the controller is
still busy (clearing IRQs and re-enabling the loop early) and stalls for
the full 200 us timeout under drv->lock whenever it is already idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D35
