Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A50F606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz8tPZMv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE65D10F273;
	Fri, 18 Dec 2026 23:32:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6084910F273
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:32:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4AFE443F0C;
 Fri, 18 Dec 2026 23:32:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10AB1F000DA;
 Fri, 18 Dec 2026 23:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636766;
 bh=yK0wtfT58UFgICgVZAUT349Zp1/piXDPBfpdlT68B7M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Uz8tPZMvvQxRNzADw3wY2LWfEWGgd7v506O5tjJj8dYXGmqWj9QblRatMausJ7vq1
 9OJfeGureuWUy9eZD0kpiHKK/lK+5FIxxCc2AYTXwoMZbzjmd/UqakbZ4763Nqn5c3
 4EPGTi3wrUCArV9flBsWypWYKTvnkaiAU8TdOhcIqJxXjvJbeOdHLNpVlO11g0Gm3l
 1iza02OqkgeuoMn1pH/ZCJ73d2oNfji+A8THTj0IWWvTYRF18U52xi6UKscpzSQxCa
 VA8L00B5ViyjKcQhW4nruEBXhILFB0DpPimJmS5gibEcJtGR5x7UR2kw9h9UcFlfGf
 m9+MGqWf7rZVQ==
Message-ID: <sashiko-outbox-278799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 32/70] pmdomain: qcom: Add a driver for CPR-Hardened
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-32-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-32-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:32:45 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] pmdomain: qcom: QCOM_CPRH selects PM_GENERIC_DOMAINS{,_OF}
  without PM and OF
- [Medium] pmdomain: qcom: double-applied cloop adjust in
  cprh_fuse_corner_quots()
- [Medium] pmdomain: qcom: stale ring_osc_mask/base_quot after
  force_highest_corner
- [Medium] pmdomain: qcom: leak of devm_kcalloc() cdata on error paths
  in cprh_corner_init()
- [Medium] pmdomain: qcom: unlocked read of thread->corners in
  cprh_debug_info_show()
- [Medium] pmdomain: qcom: broken attach/detach lifecycle and stale
  corners in cprh
- [Medium] pmdomain: qcom: cprh: CPR3_CPR_CTL_LOOP_EN left enabled on
  detach and re-init
- [Low] pmdomain: qcom: cprh: return -ENOMEM on devm_kasprintf() failure
--

commit 3f6bea605ddcc266f223e0be6b3953393ca13c6d
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: Add a driver for CPR-Hardened

This commit adds a new driver for Qualcomm CPR-Hardened (CPRh) power
domain controllers on MSM8998 and SDM630, computing CPU corner voltages
from fuses, adjusting CPU OPP tables, and handing closed-loop control
over to the OSM.

> diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> index 4abd43a88d088..eaf847b42bccd 100644
> --- a/drivers/pmdomain/qcom/Kconfig
> +++ b/drivers/pmdomain/qcom/Kconfig

[ ... ]

> @@ -17,6 +21,26 @@ config QCOM_CPR
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called qcom-cpr
> =20
> +config QCOM_CPRH
> +	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
> +	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
> +	depends on QCOM_SMEM
> +	default MSM_GCC_8998 || SDM_GCC_660
> +	select PM_GENERIC_DOMAINS
> +	select PM_GENERIC_DOMAINS_OF

[Severity: Medium]
Does QCOM_CPRH need "depends on PM && OF" before selecting
PM_GENERIC_DOMAINS and PM_GENERIC_DOMAINS_OF?

PM_GENERIC_DOMAINS depends on PM and PM_GENERIC_DOMAINS_OF depends on
OF, while QCOM_SMEM depends on neither.  Under COMPILE_TEST with PM=3Dn
or OF=3Dn, selecting them triggers Kconfig unmet direct dependency
warnings and breaks compilation, unlike sibling QCOM_RPMPD which
declares "depends on PM && OF".

> diff --git a/drivers/pmdomain/qcom/cprh.c b/drivers/pmdomain/qcom/cprh.c
> new file mode 100644
> index 0000000000000..f1ec892fa8c37
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cprh.c

[ ... ]

> +static int cprh_fuse_corner_quots(struct cpr_thread *thread,
> +				  int *quot_low, int *quot_high)
> +{
> +	const struct cpr_thread_desc *tdesc =3D thread->desc;
> +	struct fuse_corner *fuse =3D thread->fuse_corners;
> +	struct cpr_drv *drv =3D thread->drv;
> +	int i, ro_fac, ret;
> +	u32 offset;
> +
> +	ro_fac =3D cprh_ro_factor(tdesc, 0, fuse[0].ring_osc_idx);
> +	quot_low[0] =3D thread->fused_quots[0] +
> +		cpr_quot_adjustment(ro_fac,
> +				    tdesc->fuse_corner_data[0].volt_cloop_adjust);
> +	quot_high[0] =3D quot_low[0];
> +
> +	for (i =3D 1; i < tdesc->num_fuse_corners; i++) {
> +		const char *name =3D thread->cpr_fuses[i].quotient_offset;
> +
> +		quot_high[i] =3D thread->fused_quots[i];
> +		if (fuse[i].ring_osc_idx =3D=3D fuse[i - 1].ring_osc_idx) {
> +			quot_low[i] =3D quot_high[i - 1];
> +		} else {
> +			if (!name)
> +				return -EINVAL;
> +
> +			ret =3D cpr_read_quot_offset(drv->dev, name,
> +						   &tdesc->fuse_corner_data[i],
> +						   &offset);
> +			if (ret)
> +				return ret;
> +
> +			quot_low[i] =3D quot_high[i] - offset;
> +		}
> +		quot_high[i] =3D max(quot_high[i], quot_low[i]);
> +	}
> +
> +	for (i =3D 1; i < tdesc->num_fuse_corners; i++) {
> +		ro_fac =3D cprh_ro_factor(tdesc, i, fuse[i].ring_osc_idx);
> +		quot_high[i] +=3D cpr_quot_adjustment(ro_fac,
> +						    tdesc->fuse_corner_data[i].volt_cloop_adjust);

[Severity: Medium]
Can this double-apply volt_cloop_adjust to quot_high[1] when fuse
corners 0 and 1 share a ring oscillator?

volt_cloop_adjust[0] is added to quot_high[0] before the first loop, so
at i =3D 1 the max() compares raw fused_quots[1] against the already
adjusted quot_high[0], and the second loop then adds
volt_cloop_adjust[1] on top.  On msm8998_thread_silver, where both
adjustments are positive, a part with fused_quots[1] below
fused_quots[0] + adj_0 gets both adjustments applied to quot_high[1],
skewing the programmed target quotients.

Initializing quot_low[0] and quot_high[0] to unadjusted fused_quots[0]
before the first loop and applying fuse_corner_data[0].volt_cloop_adjust
right before the second loop keeps both passes consistent.

[ ... ]

> +static int cprh_corner_init(struct cpr_thread *thread)
> +{

[ ... ]

> +	cdata =3D devm_kcalloc(drv->dev, thread->num_corners + drv->extra_corne=
rs,
> +			     sizeof(struct corner_data), GFP_KERNEL);
> +	if (!cdata)
> +		return -ENOMEM;

[Severity: Medium]
Does cprh_corner_init() leak cdata on error paths?

cdata is only freed via devm_kfree() on the success path, and because
cprh_corner_init() runs after cpr_probe() on a driver with
suppress_bind_attrs =3D true and no remove callback, any early error
return leaks the allocation permanently.  Using kcalloc() with
__free(kfree) like quot_low and quot_high avoids the leak.

[ ... ]

> +	/*
> +	 * Partially binned parts are only qualified at the highest corner:
> +	 * every corner keeps its frequency but runs with its parameters.
> +	 */
> +	if (drv->force_highest_corner) {
> +		struct corner *top =3D &thread->corners[thread->num_corners - 1];
> +
> +		for (corner =3D thread->corners; corner < top; corner++) {
> +			u64 freq =3D corner->freq;
> +
> +			*corner =3D *top;
> +			corner->freq =3D freq;
> +		}
> +	}

[Severity: Medium]
When force_highest_corner is set, should ring_osc_mask and base_quot[]
also be updated to match the top corner?

The loop above already unmasked ring oscillators and recorded minimum
quotients from lower corners that are now discarded.  Leaving them stale
keeps unused ring oscillators unmasked, inflates the programmed target
quotient via DIV_ROUND_UP() when the delta is not a multiple of 4, and
can spuriously fail with -EINVAL if the top corner exceeds a discarded
lower corner on the same RO by more than 2044 counts.

[ ... ]

> +	/* Disable the interface between OSM and CPRh */
> +	cpr_masked_write(thread, drv->reg_ctl,
> +			 CPRH_CTL_OSM_ENABLED, 0);

[Severity: Medium]
Should CPR3_CPR_CTL_LOOP_EN also be cleared on detach and before
reprogramming the corner registers here?

cpr_pd_detach_dev() clears thread->attached_cpu_dev without stopping
CPR3_CPR_CTL_LOOP_EN.  If the consumer detaches (for example after a
secondary-domain probe failure or driver unbind), cpr_suspend() via
cprh_set_loop() skips disabling the running hardware loop because
attached_cpu_dev is NULL, and a subsequent cprh_init_corners()
reprograms CPR3_REG_GCNT, CPR3_REG_RO_MASK, CPR3_REG_TARGET_QUOT, and
CPRH_REG_CORNER while the closed loop is still active.

[ ... ]

> +static void cpr_pd_detach_dev(struct generic_pm_domain *domain,
> +			      struct device *dev)
> +{
> +	struct cpr_thread *thread =3D container_of(domain, struct cpr_thread, p=
d);
> +	struct cpr_drv *drv =3D thread->drv;
> +
> +	guard(mutex)(&drv->lock);
> +
> +	dev_dbg(drv->dev, "detach callback for: %s\n", dev_name(dev));
> +	thread->attached_cpu_dev =3D NULL;
> +	thread->pd_dev =3D NULL;
> +}

[Severity: Medium]
Can cpr_pd_detach_dev() prematurely clear shared cluster state when
multiple devices attach to the same thread?

cpr_pd_attach_dev() allows multiple devices to share a thread by
returning early when thread->pd_dev is set, but cpr_pd_detach_dev()
unconditionally clears thread->attached_cpu_dev and thread->pd_dev
without reference counting.  If another device later attaches while
attached_cpu_dev is non-NULL, cpr_pd_attach_dev() resets ext_data and
restores thread->num_corners to the full OPP count, allowing
cprh_debug_info_show() to dereference a NULL corner->fuse_corner on
entries past the active corners.

Also, cpr_pd_attach_dev() reuses an existing thread->corners array
without zeroing it, so is_open_loop =3D true from earlier APM or MEM-ACC
corners can remain set on active slots after re-initialization.

Finally, cprh_corner_init() shrinks thread->num_corners in place before
later fallible steps without restoring it on error, leaving num_corners
permanently truncated on retry.

[ ... ]

> +static int cprh_debug_info_show(struct seq_file *s, void *unused)
> +{
> +	struct cpr_thread *thread =3D s->private;
> +	struct fuse_corner *fuse =3D thread->fuse_corners;
> +	struct corner *corner =3D thread->corners;
> +	u32 tid =3D thread->desc->hw_tid;
> +	u32 ctl, reg;
> +	unsigned int i;
> +
> +	guard(mutex)(&thread->drv->lock);

[ ... ]

> +	if (!thread->attached_cpu_dev)
> +		return 0;
> +
> +	for (i =3D 0; i < thread->num_corners; i++, corner++)
> +		seq_printf(s, "corner %d - uV=3D[%d %d %d] quot=3D%d freq=3D%llu\n",
> +			   i, corner->min_uV, corner->uV, corner->max_uV,

[Severity: Medium]
Can cprh_debug_info_show() dereference a NULL corner pointer when
racing with initial consumer attach?

CPU0                              CPU1
cprh_debug_info_show()
  corner =3D thread->corners (NULL)
                                  cpr_pd_attach_dev()
                                    lock(&drv->lock)
                                    thread->corners =3D devm_kcalloc(...)
                                    unlock(&drv->lock)
                                  cprh_init_corners()
                                    lock(&drv->lock)
                                    thread->attached_cpu_dev =3D cpu_dev
                                    unlock(&drv->lock)
  lock(&drv->lock)
  if (!thread->attached_cpu_dev)
  corner->min_uV  <-- NULL pointer dereference

cprh_debugfs_init() exposes the debugfs files at the end of cpr_probe()
while thread->corners is still NULL, so reading thread->corners before
acquiring drv->lock is a data race that can capture NULL and oops.
Reading thread->corners after taking drv->lock and checking
thread->attached_cpu_dev closes the race.

[ ... ]

> +	thread->pd.name =3D devm_kasprintf(drv->dev, GFP_KERNEL,
> +					 "%s_thread%d",
> +					 drv->dev->of_node->full_name,
> +					 thread->id);
> +	if (!thread->pd.name)
> +		return -EINVAL;

[Severity: Low]
Should this return -ENOMEM instead of -EINVAL when devm_kasprintf()
fails?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D32
