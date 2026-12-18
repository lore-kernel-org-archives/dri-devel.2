Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F62606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bl8kAUly
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2EDE10EB5E;
	Fri, 18 Dec 2026 23:32:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E6F8113B55
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:32:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2738144350;
 Fri, 18 Dec 2026 23:32:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6EA71F000D9;
 Fri, 18 Dec 2026 23:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636722;
 bh=fiJHE/AuY2ABm3eWvLjiiO3NO3Yhiy++yRwKpd0YFLI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Bl8kAUlyA8jnK66WjByezng6idP1lcYCWQlbTQdKm07uxsenkwqyGgTAvYEdo/Av4
 kR6NcgTYw6OCD7ntSm9I2pkt/aRwUa9WDbc4erPve6FDrtgk76InyfArjYDpoh6MT4
 Og2j98BaIaR/ip6PZ+JCEU5pIpDLiWDD+JhBzW/zweJmay2XHi7lgW5mEc9cX4omJ5
 M0Y4EWdVlHm2rOQMMfZDSnD4I5IhgxWKzQn8q9qLMFDzP5ZZuBGRdWUUyDXOQPbHkA
 AjN8zLGD3p8ER7m7mnGkltewjFOCyAYoKaxN6vgT1u2IzGbNQzl1eSpDHMgfzydfWh
 Xs7JNF4szYuXg==
Message-ID: <sashiko-outbox-278795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 34/70] pmdomain: qcom: cpr3-gfx: Add MSM8996 GFX
 CPR3 driver
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-34-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-34-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:32:01 +0000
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
- [Medium] pmdomain: qcom: uninitialized drv->last_uV misorders first
  mem-acc write
- [Medium] pmdomain: qcom: QCOM_CPR3_GFX selects genpd options without
  PM && OF
- [Medium] pmdomain: qcom: QCOM_CPRH selects genpd options without PM &&
  OF
- [Medium] pmdomain: qcom: unsafe pointer bounds check in
  cpr_set_performance_state()
- [Medium] pmdomain: qcom: missing TCSR mem-acc rollback on failed
  voltage drop
- [Medium] pmdomain: qcom: stale corners buffer reuse in
  cpr_pd_attach_dev()
- [Low] pmdomain: qcom: ignored regmap write errors in cpr_set_acc() and
  attach
- [Low] pmdomain: qcom: cpr_thread_init() returns -EINVAL on allocation
  failure
--

commit 7b205160f1285f8ad1e0da5eae4e9e63182f2ca5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-gfx: Add MSM8996 GFX CPR3 driver

This commit adds a genpd driver for the MSM8996 and MSM8996Pro GPU CPR3
controller, programming open-loop voltages from fuses and coordinating
the TCSR memory accelerator selector with rail voltage changes.

> diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> index 04ea5b918afd7..df91739064fe8 100644
> --- a/drivers/pmdomain/qcom/Kconfig
> +++ b/drivers/pmdomain/qcom/Kconfig
> @@ -21,6 +21,22 @@ config QCOM_CPR
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called qcom-cpr
> =20
> +config QCOM_CPR3_GFX
> +	tristate "Qualcomm Core Power Reduction v3 (GFX) driver"
> +	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
> +	depends on QCOM_SMEM
> +	default MSM_MMCC_8996
> +	select MFD_SYSCON
> +	select PM_GENERIC_DOMAINS
> +	select PM_GENERIC_DOMAINS_OF

[Severity: Medium]
Does QCOM_CPR3_GFX need to depend on PM && OF before selecting
PM_GENERIC_DOMAINS and PM_GENERIC_DOMAINS_OF?

PM_GENERIC_DOMAINS depends on PM and PM_GENERIC_DOMAINS_OF depends on
PM_GENERIC_DOMAINS && OF, and neither drivers/pmdomain/Kconfig nor
QCOM_SMEM enforces PM or OF.  Under COMPILE_TEST with PM=3Dn or OF=3Dn, this
produces unmet direct dependency warnings and fails to build or link
drivers/pmdomain/core.c.

[ ... ]

>  config QCOM_CPRH
>  	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
>  	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM

[Severity: Medium]
Does the adjacent QCOM_CPRH entry from commit "pmdomain: qcom: Add a
driver for CPR-Hardened" have the same missing PM && OF dependency?

It also selects PM_GENERIC_DOMAINS and PM_GENERIC_DOMAINS_OF under
COMPILE_TEST without depending on PM && OF, causing the same unmet
dependency warnings and build failure of drivers/pmdomain/core.c when PM
or OF is disabled.

> diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr=
3-gfx.c
> new file mode 100644
> index 0000000000000..e40fe35be9367
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr3-gfx.c

[ ... ]

> +static void cpr_set_acc(struct cpr_drv *drv, int f)
> +{
> +	const struct acc_desc *desc =3D drv->acc_desc;
> +	const struct reg_sequence *s =3D desc->settings;
> +	int n =3D desc->num_regs_per_fuse;
> +
> +	if (!s || f =3D=3D drv->fuse_level_set)
> +		return;
> +
> +	regmap_multi_reg_write(drv->tcsr, s + (n * f), n);
> +	drv->fuse_level_set =3D f;
> +}

[Severity: Low]
Should cpr_set_acc() check the return value of regmap_multi_reg_write()
before updating drv->fuse_level_set?

If the TCSR write fails, cpr_pre_voltage() and cpr_post_voltage() still
return 0 so voltage lowering proceeds with a stale mem-acc setting, and
caching drv->fuse_level_set prevents later votes for that level from
retrying.  The regmap_multi_reg_write() and regmap_update_bits() calls in
cpr_pd_attach_dev() ignore their return values as well.

[ ... ]

> +	if (new_uV =3D=3D drv->last_uV && fuse_level =3D=3D drv->fuse_level_set)
> +		return 0;
> +
> +	dir =3D new_uV < drv->last_uV ? DOWN : UP;

[Severity: Medium]
Can drv->last_uV being 0 on the first vote misorder the initial TCSR
mem-acc write?

cpr_probe() never seeds drv->last_uV from regulator_get_voltage(), so on
the first vote new_uV < drv->last_uV is always false and dir is UP.

If the bootloader left VDD_GFX higher than the first corner across the
mem-acc threshold, regulator_set_voltage() drops the already-enabled rail
before cpr_post_voltage() updates TCSR, contradicting the down-transition
ordering rule.

> +	ret =3D cpr_pre_voltage(thread, dir, fuse_level);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regulator_set_voltage(drv->vreg, new_uV, new_uV);
> +	if (ret) {
> +		int now_uV =3D regulator_get_voltage(drv->vreg);
> +
> +		dev_err_ratelimited(drv->dev, "failed to set voltage %d: %d\n",
> +				    new_uV, ret);
> +		if (now_uV > 0)
> +			drv->last_uV =3D now_uV;
> +		return ret;
> +	}

[Severity: Medium]
Does this error path leave the TCSR mem-acc selector at the lower corner
when regulator_set_voltage() fails on a DOWN transition?

State 0 sets thread->corner =3D NULL while drv->last_uV stays high.  If the
next lower vote fails in regulator_set_voltage() after cpr_pre_voltage()
switches mem-acc, old is NULL and cpr_set_performance_state() skips
rollback, leaving mem-acc set for a low corner on a high rail.

Even when old is non-NULL, rollback calls regulator_set_voltage() again
before cpr_post_voltage(), so a second regulator error still leaves the
selector mismatched.

[ ... ]

> +	/* The lowest performance state is 1 */
> +	corner =3D thread->corners + state - 1;
> +	end =3D &thread->corners[thread->num_corners - 1];
> +	if (corner > end || corner < thread->corners) {
> +		ret =3D -EINVAL;
> +		goto unlock;
> +	}

[Severity: Medium]
Can this bounds check be bypassed when thread->num_corners is 0?

Before attach (or after a failed 0-OPP attach), thread->corners is NULL
or ZERO_SIZE_PTR and &thread->corners[-1] underflows near ULONG_MAX, so
the check passes for any non-zero state and cpr_commit_state() crashes
dereferencing corner.

Forming thread->corners + state - 1 before validating state is also
undefined behavior and can wrap on 32-bit builds.  Checking
if (!thread->corners || state > thread->num_corners) before indexing
avoids both issues.

[ ... ]

> +static void cpr_pd_detach_dev(struct generic_pm_domain *domain,
> +			      struct device *dev)
> +{
> +	struct cpr_thread *thread =3D container_of(domain, struct cpr_thread, p=
d);
> +	struct cpr_drv *drv =3D thread->drv;
> +
> +	mutex_lock(&drv->lock);
> +
> +	dev_dbg(drv->dev, "detach callback for: %s\n", dev_name(dev));
> +	thread->attached_gpu_dev =3D NULL;
> +
> +	mutex_unlock(&drv->lock);
> +}
> +
> +static int cpr_pd_attach_dev(struct generic_pm_domain *domain,
> +			     struct device *dev,
> +			     const struct of_phandle_args *genpdspec)
> +{
> +	struct cpr_thread *thread =3D container_of(domain, struct cpr_thread, p=
d);
> +	struct cpr_drv *drv =3D thread->drv;
> +	const struct acc_desc *acc_desc =3D drv->acc_desc;
> +	int ret =3D 0;
> +
> +	mutex_lock(&drv->lock);
> +
> +	dev_dbg(drv->dev, "attach callback for: %s\n", dev_name(dev));
> +
> +	/* Corners are initialized once, on the first attach */
> +	if (thread->attached_gpu_dev)
> +		goto unlock;
> +
> +	thread->attached_gpu_dev =3D dev;
> +
> +	/*
> +	 * Everything related to (virtual) corners has to be initialized
> +	 * here, when attaching to the power domain, since the highest
> +	 * frequency associated with each fuse corner is only known once
> +	 * the consumer OPP table is available.
> +	 */
> +	ret =3D dev_pm_opp_get_opp_count(&thread->pd.dev);
> +	if (ret < 0) {
> +		dev_err(drv->dev, "could not get OPP count\n");
> +		thread->attached_gpu_dev =3D NULL;
> +		goto unlock;
> +	}
> +	thread->num_corners =3D ret;
> +
> +	if (!thread->corners)
> +		thread->corners =3D devm_kcalloc(drv->dev, thread->num_corners,
> +					       sizeof(*thread->corners),
> +					       GFP_KERNEL);
> +	if (!thread->corners) {
> +		ret =3D -ENOMEM;
> +		thread->attached_gpu_dev =3D NULL;
> +		goto unlock;
> +	}
> +
> +	ret =3D cpr3_corner_init(thread);
> +	if (ret) {
> +		thread->attached_gpu_dev =3D NULL;
> +		goto unlock;
> +	}

[Severity: Medium]
Can reusing thread->corners across attach retries write through
ZERO_SIZE_PTR or overflow the buffer in cpr3_corner_init()?

dev_pm_opp_get_opp_count() can return 0 or 1, storing ZERO_SIZE_PTR or a
1-element buffer in thread->corners before cpr3_corner_init() fails.
Since thread->corners is never cleared on error or sized for retries, a
later attach with more OPPs skips allocation and overflows it.

cpr_pd_detach_dev() also clears thread->attached_gpu_dev without checking
whether dev matches, which can re-run cpr3_corner_init() on a later
attach.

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
16-0-34de6f321794@oss.qualcomm.com?part=3D34
