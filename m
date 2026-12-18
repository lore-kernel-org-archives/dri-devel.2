Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CE0606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLsxOmsL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30319113B98;
	Fri, 18 Dec 2026 23:34:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AF1C113B97
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:34:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64C3744137;
 Fri, 18 Dec 2026 23:34:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10E71F000D9;
 Fri, 18 Dec 2026 23:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636883;
 bh=whPrZruehrIXLFo+1E5cvS4eO0SI20n0VK6e9ilKi6s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JLsxOmsLGQcsk0xIfmD/3WbzTELgfZNepaQTNIvhuuOs3IuVZQHBraBVdtIthbQt+
 UNoZQ567zW7O7PtW4lrV3V/IzKFkXoHm0vNj0VsV8OsMYw+HV3CiA6j1pHqvLng6ZC
 xwudpl/v6hKkSaJp7AsT01A0NXz+cLvUjHXYRY/2DlFCUuODNKdToeBSVEmGrqEB1H
 GVUPvn0SAKbIPyTuBZDxFcRbvmXhQJyNKDi6ddd+nxOvL5yl6yRNTwMFGP3LsxPjvE
 RDKL4HmypMXLKiuQqAB4OuBzi3E10zMPYvTj/PmyPvIcjg6Onr/wo8aKT/rDdLNqrG
 74sWz7xEFltfA==
Message-ID: <sashiko-outbox-278806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 36/70] pmdomain: qcom: cpr3-gfx: compensate for
 silicon aging
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-36-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-36-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:34:42 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pmdomain: qcom: cpr_gfx_aging() wakes IRQ hitting inverted
  BUSY poll
- [Medium] pmdomain: qcom: uninitialized last_uV misorders mem-acc in
  cpr_gfx_set_vdd()
- [Low] pmdomain: qcom: cpr_gfx_aging() treats REGULATOR_MODE_INVALID as
  success
- [Low] pmdomain: qcom: cpr3_corner_init() splits __free(kfree) init
  from alloc
--

commit 7d1d9ff42090cee9b68cbc7e5ba81478fe4db7d5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-gfx: compensate for silicon aging

This commit adds silicon aging compensation for MSM8996 and MSM8996Pro GFX
CPR3 by measuring the aging sensor once at the reference voltage and
rebuilding the corner table with the resulting margin.

> diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr=
3-gfx.c
> index ea4d04f38318b..765b133b6d65d 100644
> --- a/drivers/pmdomain/qcom/cpr3-gfx.c
> +++ b/drivers/pmdomain/qcom/cpr3-gfx.c

[ ... ]

> @@ -219,6 +250,42 @@ static int cpr_post_voltage(struct cpr_thread *threa=
d,
>  	return 0;
>  }
> =20
> +static int cpr_gfx_set_vdd(struct cpr_thread *thread, int new_uV,
> +			   int fuse_level)
> +{
> +	struct cpr_drv *drv =3D thread->drv;
> +	enum voltage_change_dir dir;
> +	int ret;
> +
> +	if (new_uV =3D=3D drv->last_uV && fuse_level =3D=3D drv->fuse_level_set)
> +		return 0;
> +
> +	dir =3D new_uV < drv->last_uV ? DOWN : UP;
> +
> +	ret =3D cpr_pre_voltage(thread, dir, fuse_level);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regulator_set_voltage(drv->vreg, new_uV, new_uV);

[Severity: Medium]
Can dir evaluate to UP when the first rail transition lowers vdd_gfx?

cpr_probe() leaves drv->last_uV at 0 without querying the boot voltage via
regulator_get_voltage(). When cpr_gfx_aging() does not run first (for
example on MSM8996 with fusing revision below 3) and the first corner
transition lowers the rail from a higher boot voltage to a corner below
the 745 mV mem-acc threshold, dir evaluates to UP. cpr_pre_voltage() then
skips cpr_set_acc(), so regulator_set_voltage() drops the voltage before
cpr_post_voltage() programs the low-voltage TCSR mem-acc setting, risking
GPU SRAM instability.

[ ... ]

> +static void cpr_gfx_aging(struct cpr_thread *thread)
> +{
> +	struct cpr_drv *drv =3D thread->drv;
> +	const struct cpr_gfx_aging_desc *aging =3D &drv->desc->aging;
> +	struct cpr_corner *ref =3D &thread->corners[aging->level - 1];
> +	unsigned int sensor =3D aging->sensor.sensor, tries, mode;
> +	int diff, ret;
> +
> +	if (readl(drv->loop.base + CPR3_REG_SENSOR_MASK_READ(sensor / 32)) &
> +	    BIT(sensor % 32))
> +		return;
> +
> +	ret =3D regulator_get_mode(drv->vreg);
> +	mode =3D ret;
> +	if (ret > 0)
> +		ret =3D regulator_set_mode(drv->vreg, REGULATOR_MODE_NORMAL);
> +	if (ret) {
> +		dev_warn(drv->dev, "cannot force PWM, keeping the full aging margin: %=
d\n",
> +			 ret);
> +		drv->aging_pending =3D false;
> +		return;
>  	}

[Severity: Low]
What happens if regulator_get_mode() returns REGULATOR_MODE_INVALID (0)?

Because ret > 0 and if (ret) are both false for 0, cpr_gfx_aging() skips
forcing REGULATOR_MODE_NORMAL, measures the aging sensor in whatever mode
the rail is in (where PFM ripple can skew the reading), and then passes
REGULATOR_MODE_INVALID back to regulator_set_mode() when restoring mode.

[ ... ]

> +	for (tries =3D 0; tries < CPR_GFX_AGING_TRIES; tries++) {
> +		ret =3D cpr3_loop_measure_aging(&drv->loop, &aging->sensor, &diff);
> +		if (!ret || ret =3D=3D -EAGAIN)
> +			break;
> +	}

[Severity: Medium]
Does calling cpr3_loop_measure_aging() with drv->irq unmasked trigger a
spurious IRQ that hits an inverted busy poll in cpr3_loop_request()?

cpr3_loop_measure_aging() enables CPR3_IRQ_UP | CPR3_IRQ_DOWN |
CPR3_IRQ_MID during its polled measurement and restores CPR3_REG_IRQ_EN
before clearing pending interrupts, waking the threaded cpr_irq_handler():

cpr_set_performance_state()           cpr_irq_handler()
  mutex_lock(&drv->lock)
  cpr_gfx_aging()
    cpr3_loop_measure_aging()
      enables UP|DOWN|MID IRQs
                                      <threaded irq wakes>
                                      mutex_lock(&drv->lock) [blocks]
      clears IRQs
  cpr_commit_state()
    cpr_cl_start()  /* loop->on =3D true */
  mutex_unlock(&drv->lock)
                                      cpr3_loop_request()
                                        no UP/DOWN status set
                                        cpr3_loop_enable(loop, false)
                                        polls status & BUSY  <-- inverted

In drivers/pmdomain/qcom/cpr-common.c:cpr3_loop_request():

	if (!(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN))) {
		cpr3_loop_enable(loop, false);
		readl_poll_timeout(loop->base + CPR3_REG_CPR_STATUS, status,
				   status & CPR3_CPR_STATUS_BUSY, 10,
				   CPR3_LOOP_TOGGLE_TIMEOUT_US);

CPR3_CPR_STATUS_BUSY is active-high (cpr3_loop_wait_idle() polls
!(sts & CPR3_CPR_STATUS_BUSY)), so this poll returns immediately while the
controller is still busy (clearing IRQs and re-enabling the loop early), or
stalls for the full 200 us timeout under drv->lock when already idle.

[ ... ]

>  static int cpr3_corner_init(struct cpr_thread *thread)
>  {
>  	struct cpr_drv *drv =3D thread->drv;
>  	const struct cpr_desc *desc =3D drv->desc;
>  	struct fuse_corner *fuse;
>  	struct cpr_corner *corner, *prev_corner, *end;
> -	struct corner_data *cdata;
> +	struct corner_data *cdata __free(kfree) =3D NULL;
>  	const struct cpr_thread_desc *tdesc =3D thread->desc;
>  	struct dev_pm_opp *opp;
>  	unsigned long freq;
> @@ -465,11 +622,12 @@ static int cpr3_corner_init(struct cpr_thread *thre=
ad)
>  	prev_corner =3D &thread->corners[0];
>  	end =3D &corner[thread->num_corners - 1];
> =20
> -	cdata =3D devm_kcalloc(drv->dev, thread->num_corners,
> -			     sizeof(struct corner_data), GFP_KERNEL);
> +	cdata =3D kcalloc(thread->num_corners, sizeof(*cdata), GFP_KERNEL);
>  	if (!cdata)
>  		return -ENOMEM;

[Severity: Low]
This isn't a bug, but per Cleanup API conventions, __free() variables
should be declared and initialized in a single statement at the allocation
site rather than initialized to NULL at the top of the function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D36
