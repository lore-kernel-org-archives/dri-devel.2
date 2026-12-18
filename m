Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6075606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brbpSdow
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D315113BA9;
	Fri, 18 Dec 2026 23:40:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2378D113BA8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:40:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 034E040701;
 Fri, 18 Dec 2026 23:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827151F000D9;
 Fri, 18 Dec 2026 23:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637207;
 bh=O4cX8GJbCpipDpU+vgCihpyRl4Vnjiw0gpx/Xl5sHfs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=brbpSdowZ1y0FommUkazrDBfCI7aLaQfe0A0nnOf7wJVTHA4x3qSuDHihCwQhiieG
 ufS/KwFa/o7QvMbNHeRObxlMpGE04IcfDn8jUZTxKVcv/E0aqKuk3TkN3eXXg4n27t
 Ov8rMSpms9O2qucLv+4Ke+ioz9YFeWi/gMxhyfgXNmzY+KNuGoP8aC5ux2KuALMEar
 RzbLbudiIa0k67129oMKWNLQ4Vd1fhAdIa/XW5jtcY1RNt0JtA6DTLKyVvTX3PnG9s
 XlJ5oTZpfMK1sLgElEM3cA9+zumvpL+GKYpc2ERrAYQbH/qJMxLvYrcUkeYjZ5Tsrh
 tbJEAtmAO1Zig==
Message-ID: <sashiko-outbox-278818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 43/70] pmdomain: qcom: cpr3-cpu: run the CPU
 clusters from their LDOs
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-43-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-43-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:40:07 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] pmdomain: qcom: cpr3_cpu_scale_vdd() exceeds LDO max headroom
  on ramp-up
- [High] pmdomain: qcom: cpr3-cpu: cache parent rail voltage in
  dom->ldo_uV
- [High] pmdomain: qcom: cpr3-cpu: cpuhp UAF and leak on supplier unbind
- [Medium] pmdomain: qcom: CPR3 closed loop does not exclude LDO-powered
  clusters
- [Medium] pmdomain: qcom: cpr3_cpu_ldo_update() returns 0 early on
  enter failure
- [Medium] pmdomain: qcom: cpr3_cpu_ldo_set_mode() assumes bypass
  changed on 0 return
- [Medium] pmdomain: qcom: cpr3_cpu_ldo_write() discards
  regulator_set_voltage() errors
- [Medium] pmdomain: qcom: cpr3-cpu: drop LDO exit errors in
  cpr3_cpu_ldo_block()
- [Medium] pmdomain: qcom: cpr3-cpu: leave CPU cleared in drv->online on
  offline fail
- [Medium] pmdomain: qcom: cpr3-cpu: skip LDO exit in cpr3_cpu_update()
  when !valid
- [Medium] pmdomain: qcom: cpr3-cpu: leak regulator bypass_count on
  probe error
- [Medium] pmdomain: qcom: cpr3-cpu: LDO step rounding violates
  ldo_min_headroom_uV
--

commit 887fe01539af658a644c4d6907f937a5613f9450
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-cpu: run the CPU clusters from their LDOs

This commit adds support for powering MSM8996 CPU clusters from their
dedicated LDOs when VDD_APCC is at or above the APM threshold and has
enough headroom above a cluster's open-loop corner voltage.  It switches
clusters back to the CPU rail before cluster collapse on CPU offline,
system suspend, and shutdown.

> diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr=
3-cpu.c
> index 2ad96e9e4b5de..af7799d58047f 100644
> --- a/drivers/pmdomain/qcom/cpr3-cpu.c
> +++ b/drivers/pmdomain/qcom/cpr3-cpu.c

[ ... ]

> @@ -338,15 +378,158 @@ static int cpr3_cpu_switch_apm(struct cpr3_cpu_drv=
 *drv, bool apcc)

[ ... ]

> +static void cpr3_cpu_ldo_write(struct cpr3_cpu_drv *drv,
> +			       struct cpr3_cpu_domain *dom, int uV)
> +{
> +	int ret;
> +
> +	if (uV =3D=3D dom->ldo_uV)
> +		return;
> +
> +	ret =3D regulator_set_voltage(dom->ldo, uV, INT_MAX);
> +	if (ret) {
> +		dev_err_ratelimited(drv->dev, "%s: failed to set the LDO to %d uV: %d\=
n",
> +				    dom->pd.name, uV, ret);
> +		return;
> +	}
> +
> +	dom->ldo_uV =3D uV;
> +}

[Severity: Medium]
Should cpr3_cpu_ldo_write() propagate regulator_set_voltage() errors
instead of returning void?

If programming the LDO voltage fails, cpr3_cpu_ldo_enter() still switches
the live cluster onto whatever voltage the LDO holds, cpr3_cpu_ldo_move()
still flips APCC_MEM_ACC and reports success to cpufreq, and
cpr3_cpu_ldo_exit() still closes BHS with mismatched voltage and memory
accelerator settings.

[ ... ]

> +static int cpr3_cpu_ldo_set_mode(struct cpr3_cpu_drv *drv,
> +				 struct cpr3_cpu_domain *dom, bool ldo)
> +{
> +	int ret;
> +
> +	ret =3D regulator_allow_bypass(dom->ldo, !ldo);
> +	if (ret) {
> +		dev_err(drv->dev, "%s: failed to switch to %s: %d\n",
> +			dom->pd.name, ldo ? "LDO" : "BHS", ret);
> +		return ret;
> +	}
> +
> +	dom->ldo_on =3D ldo;
> +
> +	return 0;
> +}

[Severity: Medium]
Does cpr3_cpu_ldo_set_mode() wrongly set dom->ldo_on =3D true when
REGULATOR_CHANGE_BYPASS is not set?

regulator_allow_bypass() returns 0 without calling ops->set_bypass() when
REGULATOR_CHANGE_BYPASS is absent, which kryo_ldo_probe() explicitly
permits as a fallback that keeps the cluster on VDD_APCC.  Marking
dom->ldo_on =3D true in that case causes cpr3_cpu_ldo_move() to program
low-voltage APCC_MEM_ACC settings while the cluster is actually running on
the CPU rail at 850 mV or higher, and cpr3_cpu_set_mem_acc() will skip
updating that cluster's bits.

> +/*
> + * The LDO output starts from the rail minus the headroom, which is abov=
e the
> + * memory accelerator threshold, and the cluster memories keep the setti=
ngs
> + * of the rail until the output moves.
> + */
> +static int cpr3_cpu_ldo_enter(struct cpr3_cpu_drv *drv,
> +			      struct cpr3_cpu_domain *dom, int rail_uV)
> +{
> +	const struct cpr3_cpu_ldo_desc *ldo =3D &drv->desc->ldo;
> +
> +	dom->ldo_acc_low =3D drv->mem_acc_low;
> +	cpr3_cpu_ldo_write(drv, dom, min(rail_uV - dom->desc->ldo_min_headroom_=
uV,
> +					 ldo->max_uV));
> +
> +	return cpr3_cpu_ldo_set_mode(drv, dom, true);
> +}

[Severity: Medium]
Can the upward rounding in cpr3_cpu_ldo_write() violate
ldo_min_headroom_uV?

cpr3_cpu_ldo_write() passes (uV, INT_MAX) to regulator_set_voltage(),
which rounds every even 5000 uV target up onto the Kryo LDO grid
(325285 + sel * 4466 uV) by up to 4465 uV.  In cpr3_cpu_ldo_enter() and
cpr3_cpu_ldo_exit(), min(rail_uV - ldo_min_headroom_uV, ldo->max_uV) is an
upper bound, so at rail_uV =3D 855000 uV the 705000 uV target rounds up to
709361 uV and leaves only 145639 uV of headroom instead of 150000 uV.  The
same rounding applies to the headroom check on c->open_uV in
cpr3_cpu_ldo_update() and pushes an 890000 uV target to 892467 uV, above
ldo->max_uV.

[ ... ]

> +		if (!dom->ldo_on) {
> +			ret =3D cpr3_cpu_ldo_enter(drv, dom, now_uV);
> +			if (ret) {
> +				dom->ldo_failed =3D true;
> +				return cpr3_cpu_ldo_exit(drv, dom, now_uV);
> +			}
> +		}

[Severity: Medium]
Does returning cpr3_cpu_ldo_exit() on an enter failure abort the loop with
0 and skip the remaining domains?

When regulator_allow_bypass(dom->ldo, false) fails inside
cpr3_cpu_ldo_enter(), regulator_allow_bypass() leaves regulator->bypass
set to 1, so the follow-up regulator_allow_bypass(dom->ldo, true) in
cpr3_cpu_ldo_exit() is a no-op that returns 0.  If domain 0 fails to enter
LDO mode during a rail decrease or CPU offline, returning 0 exits the loop
before domain 1 can exit LDO mode, letting VDD_APCC drop below headroom or
letting domain 1's last CPU go offline while still on its LDO.  Continuing
the loop unless cpr3_cpu_ldo_exit() returns a non-zero error would avoid
skipping later domains.

[ ... ]

> @@ -362,8 +545,14 @@ static int cpr3_cpu_scale_vdd(struct cpr3_cpu_drv *d=
rv, int new_uV)
>  	unsigned int i;
>  	int ret;
>
> +	if (new_uV < drv->last_uV) {
> +		ret =3D cpr3_cpu_ldo_update(drv, new_uV, drv->last_uV);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (new_uV =3D=3D drv->last_uV)
> -		return 0;
> +		return cpr3_cpu_ldo_update(drv, new_uV, new_uV);

[ ... ]

> @@ -389,7 +578,11 @@ static int cpr3_cpu_scale_vdd(struct cpr3_cpu_drv *d=
rv, int new_uV)
>  		}
>  	}
>
> -	return cpr3_cpu_set_vdd(drv, new_uV);
> +	ret =3D cpr3_cpu_set_vdd(drv, new_uV);
> +	if (ret)
> +		return ret;
> +
> +	return cpr3_cpu_ldo_update(drv, new_uV, new_uV);
>  }

[Severity: High]
Can cpr3_cpu_scale_vdd() exceed ldo.max_headroom_uV while ramping VDD_APCC
up?

When new_uV > drv->last_uV, cpr3_cpu_set_vdd() raises VDD_APCC and runs
the TZ clock toggle before cpr3_cpu_ldo_update() raises or exits active
LDOs.  If an idle cluster is on its LDO at 545000 uV while VDD_APCC ramps
to a 1140000 uV turbo corner, the dropout transiently reaches 595000 uV
against the 470000 uV max_headroom_uV limit, and stays there if
cpr3_cpu_set_vdd() fails partway through the ramp.  Updating active LDOs
to the new headroom floor (or exiting them) before raising VDD_APCC would
keep the dropout within bounds.

> @@ -462,13 +655,13 @@ static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
>  	ceiling =3D max(ceiling, floor);
>  	last =3D clamp(last, floor, ceiling);
>
> +	drv->floor_uV =3D floor;
> +	drv->ceiling_uV =3D ceiling;
> +
>  	ret =3D cpr3_cpu_scale_vdd(drv, last);
>  	if (ret)
>  		return ret;
>
> -	drv->floor_uV =3D floor;
> -	drv->ceiling_uV =3D ceiling;
> -
>  	if (!drv->cloop)
>  		return 0;

[Severity: Medium]
Does the early return on !valid in cpr3_cpu_update() leave a cluster
stranded on its LDO when all domains drop their votes?

cpr3_cpu_set_performance_state() allows state =3D=3D 0, setting dom->corner=
 to
NULL.  If the last active domain clears its performance state while
running on its LDO, cpr3_cpu_update() returns 0 at if (!valid) without
calling cpr3_cpu_ldo_update(), so the cluster never switches back to
VDD_APCC.

[Severity: Medium]
Should closed-loop CPR3 exclude clusters that are running on their LDOs
and pause the loop across LDO transitions?

cpr3_cpu_program_quots() unmasks ROs and aggregates target quotients for
every domain with a corner regardless of dom->ldo_on.  On MSM8996, the
power cluster and the CPU bus fabric share thread 0, so unmasking the
power cluster's RO measures the fabric's VDD_APCC sensors against the
power cluster's target whenever their fused ROs differ; if hardware does
not automatically bypass LDO-powered cluster sensors, low-voltage LDO
sensors can also drive VDD_APCC to ceiling_uV.  In addition,
cpr3_cpu_track_voltage() does not skip domains with dom->ldo_on when
updating c->last_uV, cpr3_cpu_irq_handler() can change LDO mode via
cpr3_cpu_scale_vdd() without reprogramming quotients, and
cpr3_cpu_ldo_block(), cpr3_cpu_cpu_online(), cpr3_cpu_cpu_offline(), and
cpr3_cpu_suspend()/cpr3_cpu_resume() switch LDO mode while drv->loop.on is
true.

[ ... ]

> @@ -997,6 +1193,118 @@ static irqreturn_t cpr3_cpu_irq_handler(int irq, v=
oid *data)
>  	return IRQ_HANDLED;
>  }
>
> +static void cpr3_cpu_ldo_block(struct cpr3_cpu_drv *drv, bool block)
> +{
> +	guard(mutex)(&drv->lock);
> +
> +	drv->ldo_blocked =3D block;
> +	cpr3_cpu_ldo_update(drv, drv->last_uV, drv->last_uV);
> +}

[Severity: Medium]
Should cpr3_cpu_ldo_block() return the error from cpr3_cpu_ldo_update() so
cpr3_cpu_suspend() can abort suspend if switching back to BHS fails?

Right now cpr3_cpu_ldo_block() drops the return value and
cpr3_cpu_suspend() returns 0 even if a cluster stays on its LDO.  Also,
when cpr3_cpu_ldo_exit() fails on domain 0 inside cpr3_cpu_ldo_update(),
the immediate return skips attempting to exit LDO mode on domain 1 during
suspend, shutdown, and teardown.

[ ... ]

> +static int cpr3_cpu_cpu_offline(unsigned int cpu, struct hlist_node *nod=
e)
> +{
> +	struct cpr3_cpu_drv *drv =3D hlist_entry(node, struct cpr3_cpu_drv,
> +					       cpuhp_node);
> +
> +	guard(mutex)(&drv->lock);
> +
> +	cpumask_clear_cpu(cpu, &drv->online);
> +
> +	return cpr3_cpu_ldo_update(drv, drv->last_uV, drv->last_uV);
> +}

[Severity: Medium]
If cpr3_cpu_ldo_update() fails in cpr3_cpu_cpu_offline(), does drv->online
stay out of sync with the CPU's online state?

When a multi-instance cpuhp teardown callback returns an error,
cpuhp_invoke_callback() stops rollback at the failing instance and does
not re-invoke cpr3_cpu_cpu_online() for it.  The CPU remains online while
its bit stays cleared in drv->online, keeping LDO mode disabled for that
cluster until a later offline/online cycle.  Restoring the bit with
cpumask_set_cpu() on error would keep drv->online accurate.

[ ... ]

> +		ret =3D regulator_allow_bypass(ldo, true);
> +		if (ret)
> +			return dev_err_probe(drv->dev, ret,
> +					     "failed to bypass the %s supply\n",
> +					     ddesc->ldo_supply);

[Severity: Medium]
Can calling regulator_allow_bypass(ldo, true) before all supplies and
probe steps succeed leak rdev->bypass_count on probe error or deferral?

If a later domain returns -EPROBE_DEFER (qcom-kryo-ldo probes
asynchronously) or a later step in cpr3_cpu_probe() fails, devres frees
the regulator through destroy_regulator(), which decrements
rdev->open_count without decrementing rdev->bypass_count.  On reprobe,
rdev->bypass_count is inflated by 1, so regulator_allow_bypass(dom->ldo,
false) decrements bypass_count to equal open_count, skips
ops->set_bypass(), and returns 0 while hardware stays in BHS mode, leading
to low-voltage APCC_MEM_ACC settings on a high-voltage rail.  The loop
also writes APCC_PWR_CTL_OVERRIDE before all deferrable acquisitions
complete.

> +		ret =3D regulator_get_voltage(ldo);
> +		if (ret < 0)
> +			return ret;
> +
> +		dom->ldo =3D ldo;
> +		dom->ldo_uV =3D ret;

[Severity: High]
Does calling regulator_get_voltage() while the LDO is bypassed cache the
parent VDD_APCC voltage in dom->ldo_uV instead of the LDO VREF?

Because kryo_ldo_ops implements .get_bypass and reports bypassed =3D=3D true
here, regulator_get_voltage_rdev() returns the parent vin-supply (boot
VDD_APCC) voltage without reading APC_LDO_VREF_SET.  If the first
cpr3_cpu_ldo_enter() target matches that cached boot voltage (for example
890000 uV when rail_uV >=3D 1040000 uV), cpr3_cpu_ldo_write() elides
regulator_set_voltage() and switches the live cluster onto an unprogrammed
LDO, risking an immediate brownout.  Leaving dom->ldo_uV at 0 so the first
write always programs APC_LDO_VREF_SET would avoid this.

[ ... ]

> @@ -1372,24 +1685,37 @@ static int cpr3_cpu_probe(struct platform_device =
*pdev)
>  	if (ret)
>  		goto err_remove;
>
> -	ret =3D of_genpd_add_provider_onecell(dev->of_node, &drv->cell_data);
> +	ret =3D cpr3_cpu_ldo_init(drv);
>  	if (ret)
>  		goto err_remove;
>
> +	ret =3D of_genpd_add_provider_onecell(dev->of_node, &drv->cell_data);
> +	if (ret)
> +		goto err_ldo;
> +
>  	platform_set_drvdata(pdev, drv);
>  	cpr3_cpu_debugfs_init(drv);
>
>  	return 0;
>
> +err_ldo:
> +	cpr3_cpu_ldo_remove(drv);
>  err_remove:
>  	cpr3_cpu_domains_remove(drv);
>  	return ret;
>  }

[Severity: High]
Can unbinding the qcom-kryo-ldo supplier cause a use-after-free on
drv->cpuhp_node and leak the CPUHP_AP_ONLINE_DYN slot?

cpr3_cpu_ldo_remove() is only called on the err_ldo probe error path, and
cpr3_cpu_driver has no .remove callback.  Setting suppress_bind_attrs =3D
true does not prevent device_links_unbind_consumers() from unbinding
qcom-cpr3-cpu when qcom-kryo-ldo is unbound or unloaded, so
devres_release_all() frees drv while drv->cpuhp_node stays registered in
the cpuhp callback list and active clusters remain on their LDOs.  The
next CPU hotplug event or system suspend then invokes
cpr3_cpu_cpu_online() or cpr3_cpu_cpu_offline() on the freed drv.
Registering cpr3_cpu_ldo_remove() via devm_add_action_or_reset() would
cover both probe error and unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D43
