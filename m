Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D9B606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC5uJjSl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B74D5113BA5;
	Fri, 18 Dec 2026 23:39:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44CAA113BA5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:39:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2227A441A4;
 Fri, 18 Dec 2026 23:39:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C351F000D9;
 Fri, 18 Dec 2026 23:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637161;
 bh=KZnggtRv4YiLW38WwNEzZ30s3gQL2zYOqqvR5UroDDY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OC5uJjSlKFj/tJsUX1qr2X6ccmmZBkzh7jlsYGRuZJAyidjrDVeoQnCYhFYKG+Ujx
 TiQzeucEA3FcmK2A6hA8eFfDtRC4+sx9DFjWbyd1PHuhIssXRB5TVcdsm0UkQKJ2Bh
 tpqjFZMaVu2TERC8oDvsig6RIFDcoMemMbgZc4Yew2KazSElZUSHNd6dGavWy3+UeH
 M3XdTSuWLQP+Q4qEaCShNNtjQ7b2d7XBjH+oQe/drd5TzwmsVVwM2FltQ+SuTU6hB4
 3MazgZmIqxxsmLie3HsTqB63A/T5pWJ8ZezBOxO67JbcRWcZzleOvseX64Dze+1/g+
 AP8urqjdTQYQQ==
Message-ID: <sashiko-outbox-278817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 42/70] pmdomain: qcom: add the MSM8996 CPU CPR3 driver
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-42-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-42-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:39:20 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] pmdomain: qcom: cpr3_cpu_corner_quots() corrupts LowSVS/SVS
  RO quotients
- [Medium] pmdomain: qcom: cpr3_cpu_scale_vdd() skips stale APM/mem-acc
  sync on equal uV
- [Medium] pmdomain: qcom: cpr3_cpu_update() omits
  cpr3_cpu_dynamic_floor() enforcement
- [Medium] pmdomain: qcom: incomplete rollback on cpr3_cpu_scale_vdd()
  failure
- [Medium] pmdomain: qcom: dangling dom->consumer pointer without
  detach_dev()
- [Medium] pmdomain: qcom: unsynchronized suspend/resume state in
  cpr3_cpu_update()
- [Medium] pmdomain: qcom: IRQ retry storm and log flood on scaling
  failure
- [Medium] pmdomain: qcom: ignored TZ clock assert failure in
  cpr3_cpu_switch_apm()
- [Low] pmdomain: qcom: QCOM_CPR3_CPU selects PM_GENERIC_DOMAINS without
  PM/OF deps
- [Low] pmdomain: qcom: redundant cpr3_cpu_set_vdd() calls at threshold
  voltages
--

commit 844f277e8930476d98ced50a88cabe1c006d6fd9
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: add the MSM8996 CPU CPR3 driver

This commit adds the MSM8996 CPU CPR3 performance domain driver, managing
the shared VDD_APCC rail across both CPU clusters and the CPU bus fabric
with open-loop fuse interpolation, software closed-loop scaling, and APM
and memory accelerator switching.

> diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> index da1669f05725c..10d1fbf453224 100644
> --- a/drivers/pmdomain/qcom/Kconfig
> +++ b/drivers/pmdomain/qcom/Kconfig
> @@ -39,6 +39,24 @@ config QCOM_CPR3_GFX
>  	  in step with it, and lowers it further in closed loop when the
>  	  controller clocks and interrupt are described.
> =20
> +config QCOM_CPR3_CPU
> +	tristate "Qualcomm Core Power Reduction v3 (CPU) driver"
> +	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on HAS_IOMEM
> +	depends on QCOM_SMEM
> +	default MSM_GCC_8996
> +	select MFD_SYSCON
> +	select PM_GENERIC_DOMAINS
> +	select PM_GENERIC_DOMAINS_OF
> +	select PM_OPP
> +	select QCOM_CPR_COMMON

[Severity: Low]
Can QCOM_CPR3_CPU select PM_GENERIC_DOMAINS and PM_GENERIC_DOMAINS_OF witho=
ut
depending on PM and OF?

Under COMPILE_TEST=3Dy with CONFIG_PM=3Dn, forcing PM_GENERIC_DOMAINS=3Dy t=
riggers
unmet dependency warnings and breaks the build in drivers/pmdomain/core.c,
which accesses dev->power fields compiled out when CONFIG_PM is disabled.
Adding "depends on PM && OF" (as QCOM_RPMPD does) avoids both.

> diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr=
3-cpu.c
> new file mode 100644
> index 0000000000000..2ad96e9e4b5de
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr3-cpu.c
> @@ -0,0 +1,1663 @@

[ ... ]

> +static void cpr3_cpu_tz_clk(struct cpr3_cpu_drv *drv, unsigned long op)
> +{
> +	struct arm_smccc_res res;
> +
> +	if (!drv->desc->tz_clk_ctrl)
> +		return;
> +
> +	arm_smccc_smc(QCOM_APCC_CLK_SMC, GENMASK(1, 0), op, 0, 0, 0, 0, 0,
> +		      &res);
> +	if (res.a0)
> +		dev_err_ratelimited(drv->dev, "TZ clock request %lu failed: %ld\n",
> +				    op, (long)res.a0);
> +}

[ ... ]

> +static int cpr3_cpu_switch_apm(struct cpr3_cpu_drv *drv, bool apcc)
> +{
> +	u32 sts;
> +	int ret;
> +
> +	cpr3_cpu_tz_clk(drv, QCOM_APCC_CLK_ASSERT);
> +
> +	regmap_write(drv->apcc, APCC_APM_MODE,
> +		     apcc ? APCC_APM_MODE_APCC : APCC_APM_MODE_MX);
> +	ret =3D regmap_read_poll_timeout_atomic(drv->apcc, APCC_APM_CTL_STS, st=
s,
> +					      FIELD_GET(APCC_APM_CTL_STS_MASK, sts) =3D=3D
> +					      (apcc ? APCC_APM_CTL_STS_APCC :
> +						      APCC_APM_CTL_STS_MX),
> +					      1, APCC_APM_SWITCH_TIMEOUT_US);
> +
> +	cpr3_cpu_tz_clk(drv, QCOM_APCC_CLK_DEASSERT);

[Severity: Medium]
Should cpr3_cpu_switch_apm() abort if QCOM_APCC_CLK_ASSERT fails?

cpr3_cpu_tz_clk() logs a non-zero res.a0 but returns void, so
cpr3_cpu_switch_apm() proceeds to write APCC_APM_MODE without the CPU clocks
parked and then sends an unpaired QCOM_APCC_CLK_DEASSERT.  Returning an err=
or
from cpr3_cpu_tz_clk() would let cpr3_cpu_switch_apm() bail out before
touching the APM.

[ ... ]

> +static int cpr3_cpu_scale_vdd(struct cpr3_cpu_drv *drv, int new_uV)
> +{
> +	const struct cpr3_cpu_desc *desc =3D drv->desc;
> +	int acc =3D roundup(desc->mem_acc_threshold_uV, desc->vreg_step);
> +	int apm =3D roundup(desc->apm_threshold_uV, desc->vreg_step);
> +	int lo =3D min(new_uV, drv->last_uV), hi =3D max(new_uV, drv->last_uV);
> +	bool up =3D new_uV > drv->last_uV;
> +	unsigned int i;
> +	int ret;
> +
> +	if (new_uV =3D=3D drv->last_uV)
> +		return 0;

[Severity: Medium]
Does this early return skip syncing a stale APM or mem-acc state when
new_uV already matches drv->last_uV?

When stepping up to the APM threshold, cpr3_cpu_set_vdd() updates
drv->last_uV before cpr3_cpu_switch_apm() runs.  If the APM switch times ou=
t,
drv->last_uV stays at the threshold while drv->apm_apcc remains false, and a
later cpr3_cpu_scale_vdd() for that voltage returns 0 without retrying the
switch, letting cpr3_cpu_update() re-arm the closed loop with mismatched APM
state.

> +	for (i =3D 0; i < 2; i++) {
> +		bool acc_first =3D up =3D=3D (acc <=3D apm);
> +
> +		if (acc_first =3D=3D !i) {
> +			if (!acc || drv->mem_acc_low =3D=3D (new_uV < acc))
> +				continue;
> +
> +			ret =3D cpr3_cpu_set_vdd(drv, clamp(acc, lo, hi));
> +			if (ret)
> +				return ret;
> +			cpr3_cpu_set_mem_acc(drv, new_uV < acc);
> +		} else {
> +			if (!apm || drv->apm_apcc =3D=3D (new_uV >=3D apm))
> +				continue;
> +
> +			ret =3D cpr3_cpu_set_vdd(drv, clamp(apm, lo, hi));
> +			if (ret)
> +				return ret;
> +			ret =3D cpr3_cpu_switch_apm(drv, new_uV >=3D apm);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	return cpr3_cpu_set_vdd(drv, new_uV);
> +}

[Severity: Low]
Is the redundant cpr3_cpu_set_vdd() call at threshold voltages intentional?

When stepping up to acc or apm, clamp() equals new_uV, so the loop sets
drv->last_uV =3D new_uV and the final cpr3_cpu_set_vdd(drv, new_uV) calls i=
t a
second time; stepping down from a threshold similarly passes drv->last_uV in
the loop.  Because cpr3_cpu_set_vdd() has no uV =3D=3D drv->last_uV check, =
each
redundant call performs an uncached SPMI readback and a QCOM_APCC_CLK_TOGGLE
SMC under drv->lock.

[ ... ]

> +static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
> +{
> +	const struct cpr3_cpu_desc *desc =3D drv->desc;
> +	int floor =3D 0, ceiling =3D 0, last =3D 0, ret;
> +	bool valid =3D false;
> +	unsigned int i;
> +
> +	if (drv->cloop)
> +		cpr3_loop_enable(&drv->loop, false);
> +
> +	for (i =3D 0; i < desc->num_domains; i++) {
> +		struct cpr3_cpu_corner *corner =3D drv->domains[i].corner;
> +
> +		if (!corner)
> +			continue;
> +
> +		floor =3D max(floor, corner->floor_uV);
> +		ceiling =3D max(ceiling, corner->ceiling_uV);
> +		last =3D max(last, corner->last_uV);
> +		valid =3D true;
> +	}
> +
> +	if (!valid)
> +		return 0;
> +
> +	if (!cpr3_cpu_all_voted(drv))
> +		floor =3D max(floor, drv->boot_uV);
> +	ceiling =3D max(ceiling, floor);
> +	last =3D clamp(last, floor, ceiling);
> +
> +	ret =3D cpr3_cpu_scale_vdd(drv, last);
> +	if (ret)
> +		return ret;
> +
> +	drv->floor_uV =3D floor;
> +	drv->ceiling_uV =3D ceiling;
> +
> +	if (!drv->cloop)
> +		return 0;
> +
> +	cpr3_cpu_program_quots(drv);
> +	cpr3_loop_arm(&drv->loop, last < ceiling, last > floor);

[Severity: Medium]
Can cpr3_cpu_update() drop the rail below a collapsed domain's
dynamic_floor_level voltage?

cpr3_cpu_irq_handler() enforces cpr3_cpu_dynamic_floor(), but
cpr3_cpu_update() only aggregates active dom->corner entries.  If the
performance cluster is collapsed with dom->corner =3D=3D NULL, or at a high=
er
corner that settled below corners[0].last_uV, a vote from another domain can
scale VDD_APCC below the voltage the cluster needs to come back up.
cpr3_loop_arm() also arms CPR3_IRQ_DOWN against this unadjusted floor.

[ ... ]

> +	ret =3D cpr3_cpu_update(drv);
> +	if (ret) {
> +		dom->corner =3D old;
> +		dom->voted =3D voted;
> +		if (cpr3_cpu_update(drv))
> +			dev_err(drv->dev, "%s: cannot restore the previous corner\n",
> +				pd->name);
> +	}

[Severity: Medium]
Will this rollback always restore the rail, mem-acc, and APM state when
cpr3_cpu_update() fails partway through a threshold crossing?

If old is NULL and no other domain has a non-NULL corner (for example on the
first vote after probe), the second cpr3_cpu_update() sees !valid and retur=
ns
0 without reverting partial voltage, mem-acc, or APM changes.  Even with a
non-NULL old corner, if the prior voltage sits at a threshold and a downward
transition toggled mem-acc or APM before failing, cpr3_cpu_scale_vdd() hits
its new_uV =3D=3D drv->last_uV early return and leaves hardware out of sync=
 while
re-enabling the closed loop.

[ ... ]

> +	quot_high[CPR3_CPU_FC_LOWSVS] =3D f->quot[CPR3_CPU_FC_SVS] -
> +		f->quot_offset[CPR3_CPU_FC_SVS];
> +	quot_low[CPR3_CPU_FC_LOWSVS] =3D f->quot[CPR3_CPU_FC_MINSVS];
> +	quot_high[CPR3_CPU_FC_LOWSVS] =3D max(quot_high[CPR3_CPU_FC_LOWSVS],
> +					    quot_low[CPR3_CPU_FC_LOWSVS]);
> +	if (f->ro_sel[CPR3_CPU_FC_MINSVS] !=3D f->ro_sel[CPR3_CPU_FC_SVS])
> +		quot_low[CPR3_CPU_FC_LOWSVS] =3D quot_high[CPR3_CPU_FC_LOWSVS];
> +
> +	for (i =3D CPR3_CPU_FC_SVS; i < CPR3_CPU_NUM_FUSE_CORNERS; i++) {
> +		quot_high[i] =3D f->quot[i];
> +		if (f->ro_sel[i] =3D=3D f->ro_sel[i - 1])
> +			quot_low[i] =3D quot_high[i - 1];
> +		else
> +			quot_low[i] =3D quot_high[i] - f->quot_offset[i];
> +		quot_high[i] =3D max(quot_high[i], quot_low[i]);
> +	}
> +
> +	for (i =3D 1; i < CPR3_CPU_NUM_FUSE_CORNERS; i++) {
> +		quot_high[i] +=3D cpr_quot_adjustment(scale[i], adj[i]);
> +		if (f->ro_sel[i] =3D=3D f->ro_sel[i - 1])
> +			quot_low[i] =3D quot_high[i - 1];
> +		else
> +			quot_low[i] +=3D cpr_quot_adjustment(scale[i], adj[i - 1]);
> +		quot_high[i] =3D max(quot_high[i], quot_low[i]);
> +	}

[Severity: Medium]
Can cpr3_cpu_corner_quots() corrupt the LowSVS and SVS target quotients when
MinSVS uses a different ring oscillator from LowSVS/SVS?

On redundant-fused MSM8996 parts, MinSVS has its own RO fuse separate from
LowSVS and SVS, and different ROs have different baseline counts.  Clamping
quot_high[CPR3_CPU_FC_LOWSVS] against f->quot[CPR3_CPU_FC_MINSVS] before
checking ro_sel can overwrite LowSVS (and, via SVS inheritance, SVS) with an
incompatible RO count.

In the adjustment loop below, when ro_sel[LOWSVS] !=3D ro_sel[MINSVS], the =
else
branch adds adj[MINSVS] to quot_low[LOWSVS] while quot_high[LOWSVS] gets
adj[LOWSVS].  On MSM8996 power cluster rev 1..7 (20000 uV vs 10000 uV),
max() then overwrites quot_high[LOWSVS] with the MinSVS-adjusted value.

Also, the check compares ro_sel[CPR3_CPU_FC_MINSVS] against
ro_sel[CPR3_CPU_FC_SVS] rather than ro_sel[CPR3_CPU_FC_LOWSVS], unlike the
rest of the function.

[ ... ]

> +static int cpr3_cpu_attach_dev(struct generic_pm_domain *pd,
> +			       struct device *dev,
> +			       const struct of_phandle_args *genpdspec)
> +{
> +	struct cpr3_cpu_domain *dom =3D container_of(pd, struct cpr3_cpu_domain=
, pd);
> +	struct cpr3_cpu_drv *drv =3D dom->drv;
> +	int cpu;
> +
> +	guard(mutex)(&drv->lock);
> +
> +	if (dom->consumer)
> +		return 0;
> +
> +	cpu =3D of_cpu_node_to_id(dev->of_node);
> +	dom->consumer =3D cpu >=3D 0 ? get_cpu_device(cpu) : dev;
> +	if (!dom->consumer)
> +		return -ENODEV;
> +
> +	return 0;
> +}

[Severity: Medium]
Can dom->consumer become a dangling pointer if a non-CPU consumer detaches?

cpr3_cpu_attach_dev() stores dev directly without taking a reference, and
cpr3_cpu_domains_init() does not set dom->pd.detach_dev.  If a non-CPU
consumer or virtual genpd device is detached and freed (genpd_dev_pm_detach=
()
calls device_unregister() on virtual devices) before the first vote, a later
attach returns early and cpr3_cpu_corner_init() -> cpr_get_opp_hz_for_req()
will use-after-free dom->consumer.

[ ... ]

> +	if (new_uV !=3D last_uV && !cpr3_cpu_scale_vdd(drv, new_uV)) {
> +		cpr3_cpu_track_voltage(drv, meas);
> +		stepped =3D true;
> +	}
> +
> +	can_up =3D drv->last_uV < drv->ceiling_uV;
> +	can_down =3D can_down && drv->last_uV > drv->floor_uV;
> +
> +	if (desc->clock_throttle)
> +		cpr_write(drv, CPR3_REG_PD_THROTTLE,
> +			  drv->last_uV < drv->ceiling_uV ?
> +			  desc->clock_throttle : 0);
> +
> +	cpr3_loop_ack(&drv->loop, up, stepped, can_up, can_down);

[Severity: Medium]
Can a persistent failure in cpr3_cpu_scale_vdd() cause an IRQ retry storm?

When cpr3_cpu_scale_vdd() fails, stepped remains false while drv->last_uV
stays between floor_uV and ceiling_uV, so cpr3_loop_ack() keeps the failing
direction enabled and NACKs.  With up_down_delay set to 3000 ns, the
controller re-fires the IRQ every 3 us while holding drv->lock, starving
CPUfreq and CBF transitions.

In addition, cpr3_cpu_switch_apm() uses un-ratelimited dev_err(), which will
flood the kernel log on repeated APM timeout retries.

[ ... ]

> +static int cpr3_cpu_suspend(struct device *dev)
> +{
> +	struct cpr3_cpu_drv *drv =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&drv->lock);
> +
> +	drv->resume_loop =3D drv->loop.on;
> +	if (drv->loop.on)
> +		cpr3_loop_enable(&drv->loop, false);
> +
> +	return 0;
> +}
> +
> +static int cpr3_cpu_resume(struct device *dev)
> +{
> +	struct cpr3_cpu_drv *drv =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&drv->lock);
> +
> +	if (drv->resume_loop)
> +		cpr3_loop_enable(&drv->loop, true);
> +
> +	return 0;
> +}

[Severity: Medium]
Can a performance-state update between cpr3_cpu_suspend() and
cpr3_cpu_resume() re-enable the closed loop while suspended or leave
drv->resume_loop stale?

During resume, suspend_enter() calls pm_sleep_enable_secondary_cpus() before
dpm_resume().  Re-onlining the secondary cluster enters
cpufreq_policy_online() -> __cpufreq_driver_target() ->
cpr3_cpu_set_performance_state() -> cpr3_cpu_update() under cpufreq-dt's
CPUFREQ_NEED_INITIAL_FREQ_CHECK before cpr3_cpu_resume() runs.

Because cpr3_cpu_update() does not know the controller is suspended, it
re-enables the loop whenever ceiling > floor; conversely, if the update mov=
es
to ceiling =3D=3D floor, drv->resume_loop stays true and cpr3_cpu_resume() =
later
enables the loop with ceiling =3D=3D floor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D42
