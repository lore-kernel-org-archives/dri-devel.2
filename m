Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D857C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMZxOQe+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13E3C113B92;
	Fri, 18 Dec 2026 23:31:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D3ED113B92
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:31:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 441A740314;
 Fri, 18 Dec 2026 23:31:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF50E1F000D9;
 Fri, 18 Dec 2026 23:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636701;
 bh=7tXzFFOX6w3fZ3+bCrcPWuycPUpUUO+Ioa4RWPhHhMY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SMZxOQe+M6YdHfNAdhGxijvrdR5l/R3Z1oA3YsloCTcxlIHbfuGwsjIX409sAX/+X
 tDnMVvhTqfe6c10uwlhpeBBtXu4ZmZNrJrNCKMdA9Aa1VITpqVKFGMEHLyTpXRY5fV
 brUkgQftmToVcGHYnM83C4evL0F3S6PAMWCWncaQhxzzrUHahRWs8TJvHCfP5q0GB0
 QWk8i8uJhTU8LJwwd6JkL+bT5EpSMkEH6KFHj1ZLANwJlB5tgFvwqZFmHn0F0K6en1
 aAla3P1ukF0QAClWQ84NjaTNBDm2gFY0BlJjbhcpjihPJmHldFSVWMcvAUbYNG7rUu
 PAqRQy6NAanbw==
Message-ID: <sashiko-outbox-278794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 13/70] clk: qcom: clk-cbf-8996: vote the CPU rail
 level of the fabric rate
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-13-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-13-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:31:40 +0000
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
- [Medium] clk: qcom: NULL cell_id in cbf_msm8996_set_speed_bin() breaks
  -ENOENT check
- [Medium] clk: qcom: cbf-8996: PLL switched to 1382.4 MHz before
  capping and voting
- [Medium] clk: qcom: cbf-8996: NULL deref and refcount leak on deferred
  re-probe
- [Medium] clk: qcom: cbf-8996: orphan clock skips max_rate cap and
  undervotes rail
- [Medium] clk: qcom: cbf-8996: genpd performance state leaked on error
  or remove
- [Medium] clk: qcom: cbf-8996: sleeping genpd vote held under global
  prepare_lock
- [Low] clk: qcom: clk-cbf-8996 misses PM_OPP/NVMEM deps or -EOPNOTSUPP
  handling
- [Low] clk: qcom: cbf-8996: probe fails with -ENODEV without
  operating-points-v2
--

commit d1025f40d75cefbd71afc3c39a770dd3a6ee9462
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

clk: qcom: clk-cbf-8996: vote the CPU rail level of the fabric rate

This commit adds CPU rail performance-state voting to the MSM8996 CBF
clock driver when a power domain is attached, voting at probe and around
rate changes via a clock notifier. It also filters the OPP table by the
speed-bin nvmem fuse on MSM8996 and caps the clock to the highest
supported OPP rate.

> diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8=
996.c
> index 1bedd14aa3b02..3a4de1d8efdce 100644
> --- a/drivers/clk/qcom/clk-cbf-8996.c
> +++ b/drivers/clk/qcom/clk-cbf-8996.c
> @@ -9,7 +9,10 @@
>  #include <linux/interconnect-provider.h>
>  #include <linux/of.h>
>  #include <linux/module.h>
> +#include <linux/nvmem-consumer.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
> +#include <linux/pm_opp.h>
>  #include <linux/regmap.h>

[Severity: Low]
Should QCOM_CLK_APCC_MSM8996 in drivers/clk/qcom/Kconfig select or depend
on PM_OPP and NVMEM, or should the driver handle -EOPNOTSUPP?

When CONFIG_NVMEM or CONFIG_PM_OPP is disabled, the stubs for
nvmem_cell_read_variable_le_u32(), devm_pm_opp_set_supported_hw(), and
devm_pm_opp_of_add_table() return -EOPNOTSUPP. Because
cbf_msm8996_vote_init() propagates that error whenever dev->pm_domain is
attached, probe fails on kernels built without those options.

[ ... ]

> +/* Raise the rail before going faster, lower it once slower */
> +static int cbf_vote_notifier_cb(struct notifier_block *nb, unsigned long=
 event,
> +				void *data)
> +{
> +	struct cbf_msm8996_vote *vote =3D container_of(nb, struct cbf_msm8996_v=
ote, nb);
> +	struct clk_notifier_data *cnd =3D data;
> +	unsigned long rate;
> +
> +	switch (event) {
> +	case PRE_RATE_CHANGE:
> +		if (cnd->new_rate <=3D cnd->old_rate)
> +			return NOTIFY_DONE;
> +		rate =3D cnd->new_rate;
> +		break;
> +	case POST_RATE_CHANGE:
> +		if (cnd->new_rate >=3D cnd->old_rate)
> +			return NOTIFY_DONE;
> +		rate =3D cnd->new_rate;
> +		break;
> +	case ABORT_RATE_CHANGE:
> +		if (cnd->new_rate <=3D cnd->old_rate)
> +			return NOTIFY_DONE;
> +		rate =3D cnd->old_rate;
> +		break;
> +	default:
> +		return NOTIFY_DONE;
> +	}
> +
> +	return notifier_from_errno(cbf_msm8996_vote_rate(vote->dev, rate));
> +}

[Severity: Medium]
Does calling dev_pm_genpd_set_performance_state() from
cbf_vote_notifier_cb() cause system-wide clock lock contention?

Clock rate-change notifiers run under the global prepare_lock mutex in
drivers/clk/clk.c. During CPUfreq scaling on MSM8996, icc_clk_set()
updates the CBF rate on OPP transitions, which nests genpd_lock(genpd)
and sleeping CPR/PMIC voltage ramps inside prepare_lock and stalls
unrelated clk_prepare(), clk_set_rate(), and clk_get_rate() callers
across the system.

Because cbf_msm8996_vote does not cache the last voted pstate, this also
acquires genpd_lock(genpd) under prepare_lock even when the required
level has not changed.

> +
> +static int cbf_msm8996_set_speed_bin(struct device *dev)
> +{
> +	u32 supported_hw, speedbin;
> +	int ret;
> +
> +	/* All MSM8996Pro speed bins run the fabric at the same rates */
> +	if (of_device_is_compatible(dev->of_node, "qcom,msm8996pro-cbf"))
> +		return 0;
> +
> +	ret =3D nvmem_cell_read_variable_le_u32(dev, NULL, &speedbin);
> +	if (ret =3D=3D -ENOENT)
> +		return 0;
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can nvmem_cell_read_variable_le_u32(dev, NULL, &speedbin) ever return
-ENOENT?

When the optional nvmem-cells property is absent, of_nvmem_cell_get()
returns ERR_PTR(-ENOENT), but nvmem_cell_get() converts it to -EINVAL
when id is NULL:

drivers/nvmem/core.c:nvmem_cell_get() {
	...
	if (dev->of_node) { /* try dt first */
		cell =3D of_nvmem_cell_get(dev->of_node, id);
		if (!IS_ERR(cell) || PTR_ERR(cell) =3D=3D -EPROBE_DEFER)
			return cell;
	}

	/* NULL cell id only allowed for device tree; invalid otherwise */
	if (!id)
		return ERR_PTR(-EINVAL);
	...
}

As a result, the ret =3D=3D -ENOENT check is unreachable, and probe fails
with -EINVAL on any qcom,msm8996-cbf DT node that has power-domains
without nvmem-cells.

[ ... ]

> +static int cbf_msm8996_vote_init(struct device *dev, struct clk *clk)
> +{
> +	struct cbf_msm8996_vote *vote;
> +	struct dev_pm_opp *opp;
> +	unsigned long max_rate =3D ULONG_MAX;
> +	int ret;
> +
> +	if (!dev->pm_domain)
> +		return 0;
> +
> +	ret =3D cbf_msm8996_set_speed_bin(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_pm_opp_of_add_table(dev);
> +	if (ret)
> +		return ret;

[Severity: Low]
Will probe fail with -ENODEV if a DT node provides power-domains without
operating-points-v2?

Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml declares
power-domains and operating-points-v2 as independently optional, but
devm_pm_opp_of_add_table() returns -ENODEV when no OPP table is present.
Either cbf_msm8996_vote_init() could treat -ENODEV as no OPP table, or
the binding should require operating-points-v2 whenever power-domains is
set.

> +
> +	opp =3D dev_pm_opp_find_freq_floor(dev, &max_rate);
> +	if (IS_ERR(opp))
> +		return PTR_ERR(opp);
> +	dev_pm_opp_put(opp);
> +
> +	ret =3D clk_set_max_rate(clk, max_rate);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D cbf_msm8996_vote_rate(dev, clk_get_rate(clk));
> +	if (ret)
> +		return ret;

[Severity: Medium]
What happens if cbf_pll and cbf_mux register as orphan clocks during
probe?

qcom_msm8996_cbf_probe() does not fetch DT_XO before registering the
clocks, so if rpmcc has not registered yet (for example with fw_devlink
disabled), clk_get_rate(clk) is 0 while the PLL hardware is already
running at 1382.4 MHz. In that case clk_set_max_rate() rounds 0 back to
0 and returns early without lowering the PLL, while
cbf_msm8996_vote_rate() votes the lowest OPP level.

When rpmcc later registers, clk_core_reparent_orphans_nolock()
recalculates rates without firing clock notifiers or enforcing max_rate,
leaving the fabric running at 1382.4 MHz with the lowest rail vote.

> +
> +	vote =3D devm_kzalloc(dev, sizeof(*vote), GFP_KERNEL);
> +	if (!vote)
> +		return -ENOMEM;

[Severity: Medium]
Does this leak the genpd performance state vote if probe fails after
cbf_msm8996_vote_rate() or when the driver is removed?

genpd_dev_pm_detach() only drops default_pstate, and
genpd_remove_device() frees gpd_data without re-evaluating
genpd->performance_state. Without a devm cleanup action (or clearing the
vote in qcom_msm8996_cbf_remove()), the fabric domain stays pinned at
the last voted level after teardown.

[ ... ]

> @@ -324,6 +447,10 @@ static int qcom_msm8996_cbf_probe(struct platform_de=
vice *pdev)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D cbf_msm8996_vote_init(dev, cbf_mux.clkr.hw.clk);
> +	if (ret)
> +		return ret;
> +

[Severity: Medium]
Is it safe to switch the CBF mux to the 1382.4 MHz PLL before reading
the speed bin, capping the rate, and voting the CPU rail?

Earlier in qcom_msm8996_cbf_probe(), cbf_pll is configured with .l =3D 72
(1382.4 MHz) and selected as the active mux parent before
cbf_msm8996_vote_init() runs, and clk_set_max_rate() is also called
before cbf_msm8996_vote_rate(). On MSM8996 speed bins 1 and 2 (capped at
1305.6 MHz), this overclocks the fabric without a rail vote, and if
cbf_msm8996_vote_init() fails or defers, the fabric is left running at
1382.4 MHz instead of parked on the 300 MHz GPLL0 source.

[Severity: Medium]
Can a deferred probe from cbf_msm8996_vote_init() cause a NULL pointer
dereference on re-probe and leak clock refcounts?

cbf_pll_postdiv, cbf_pll, and cbf_mux are file-scope static structs
registered before cbf_msm8996_vote_init() calls
nvmem_cell_read_variable_le_u32(). __clk_register() clears hw->init to
NULL on the first registration, so if nvmem lookup returns
-EPROBE_DEFER, the retry faults dereferencing init->name in
__clk_register().

During the unwind of that failed probe, devres also unregisters the
CLK_IS_CRITICAL cbf_mux while prepared, triggering a warning in
clk_unregister() and leaking parent prepare and enable refcounts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D13
