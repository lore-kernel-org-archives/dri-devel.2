Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE0F606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvcMP2M3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18FA1113B9D;
	Fri, 18 Dec 2026 23:38:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE093113B9D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:38:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0BA861D9C;
 Fri, 18 Dec 2026 23:38:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318341F000D9;
 Fri, 18 Dec 2026 23:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637082;
 bh=H0jaKFXtCRqZcIfJH7UqxT4dNNwzS+IndWgX91IZdQE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lvcMP2M3Ut2qpDio73rbARGBpFShnS1KJE1KuI6Z+m0ZO3VuzmwcaiXS+3xfuMOZf
 OCuEvpGcMd6Gd4h4GpFn/whkJ9BtprNzb6GEKgS/UYPur3gG/jI/63j4av0+QBfl+v
 tgBqlny8sdYmexz9wPLW+w61RSFjGDXnfJId8vwlRrLUSTerE2ODOBSfT+/F3iYbuk
 hw8I+Pg91PX/trUYqSltkOUR2B5Ru/4cESPXdnSUIW1ns8YQPmmvz0bPtTMmVTy559
 i9ToePpyCBUrISkLjd2eoHyEl/bIctySAYDXXimjLp+f9lS3LTLTzLLR0tajnyXomA
 thUcTitBRAgXw==
Message-ID: <sashiko-outbox-278816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 49/70] cpufreq: qcom: Add CPRh aware OSM driver for
 MSM8998
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-49-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-49-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:37:59 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] cpufreq: qcom-osm: unsafe teardown and live reprobe of enabled
  OSM/ACD/CPRh
- [Medium] cpufreq: qcom-osm: missing NVMEM Kconfig dependency breaks
  probe
- [Medium] cpufreq: qcom-osm: probe self-deferral before clock provider
  registration
- [Medium] cpufreq: qcom-osm: wrong index clamp in qcom_osm_get_freq()
- [Medium] cpufreq: qcom-osm: missing NULL check on get_cpu_device() in
  qcom_osm_probe()
- [Medium] cpufreq: qcom-osm: UAF of policy and freq_table in
  qcom_osm_recalc_rate()
- [Medium] cpufreq: qcom-osm: unlocked device_is_bound() call in
  qcom_osm_probe()
- [Medium] cpufreq: qcom: missing fast_switch and unconditional OPP
  calls on DVFS switch
- [Low] cpufreq: qcom-osm: hardcoded power-domains index 0 in
  qcom_osm_probe()
- [Low] cpufreq: qcom-osm: acc_val underflow and sentinel collision in
  LUT setup
- [Low] cpufreq: qcom-osm: unchecked xo_rate division and unmasked LUT
  bitfields
- [Low] cpufreq: qcom-osm: uninitialized args.args[0] read in
  qcom_osm_cpu_domain()
- [Low] cpufreq: qcom-osm: format specifier mismatches in log messages
- [Low] cpufreq: qcom: qcom_osm_probe() overwrites live global qcom_osm
  on re-probe
--

commit e3559dd595f8f5a7594bc49ddd981063a92fb7cd
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

cpufreq: qcom: Add CPRh aware OSM driver for MSM8998

This commit adds the qcom-cpufreq-osm driver to program and operate the
Operating State Manager (OSM) on MSM8998 using CPU OPP tables, CPRh
corners, and fused speed bins.

> diff --git a/drivers/cpufreq/Kconfig.arm b/drivers/cpufreq/Kconfig.arm
> index a5482b12be575..a5ee8ddc7476e 100644
> --- a/drivers/cpufreq/Kconfig.arm
> +++ b/drivers/cpufreq/Kconfig.arm
> @@ -164,6 +164,21 @@ config ARM_QCOM_CPUFREQ_HW
>  	  The driver implements the cpufreq interface for this HW engine.
>  	  Say Y if you want to support CPUFreq HW.
> =20
> +config ARM_QCOM_CPUFREQ_OSM
> +	tristate "Qualcomm OSM v1 CPUFreq driver"
> +	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on COMMON_CLK
> +	depends on QCOM_CPRH
> +	default MSM_GCC_8998
> +	select PM_OPP
> +	select QCOM_SCM

[Severity: Medium]
Should ARM_QCOM_CPUFREQ_OSM depend on NVMEM?

Neither ARM_QCOM_CPUFREQ_OSM nor QCOM_CPRH depends on or selects NVMEM, so
builds with CONFIG_NVMEM=3Dn are allowed.  In that configuration,
nvmem_cell_read_variable_le_u32() is a stub returning -EOPNOTSUPP, which
qcom_osm_set_supported_hw() does not ignore, causing qcom_osm_probe() to
always fail.

> diff --git a/drivers/cpufreq/qcom-cpufreq-osm.c b/drivers/cpufreq/qcom-cp=
ufreq-osm.c
> new file mode 100644
> index 0000000000000..13741d242b44d
> --- /dev/null
> +++ b/drivers/cpufreq/qcom-cpufreq-osm.c

[ ... ]

> +static int qcom_osm_target_index(struct cpufreq_policy *policy, unsigned=
 int index)
> +{
> +	struct qcom_osm_data *data =3D policy->driver_data;
> +	unsigned long freq =3D policy->freq_table[index].frequency;
> +
> +	writel_relaxed(index, data->base + REG_PERF_STATE);
> +	qcom_osm_set_bw(policy, freq);
> +
> +	return 0;
> +}

[Severity: Medium]
Can qcom_osm_cpufreq_driver implement .fast_switch and skip
qcom_osm_set_bw() when no CPU interconnect paths are present?

Without .fast_switch and policy->fast_switch_possible, schedutil falls back
to its deferred irq_work and RT kthread path on every frequency change even
though OSM switching is a single non-blocking MMIO write.  In addition,
qcom_osm_target_index() calls qcom_osm_set_bw() unconditionally, acquiring
the global opp_table_lock twice and genpd_lock() only to invoke no-op
interconnect and cprh_dummy_set_performance_state() callbacks on MSM8998.

> +/* Get the frequency requested by the cpufreq core for the CPU */
> +static unsigned int qcom_osm_get_freq(struct cpufreq_policy *policy)
> +{
> +	struct qcom_osm_data *data;
> +	unsigned int index;
> +
> +	if (!policy)
> +		return 0;
> +
> +	data =3D policy->driver_data;
> +
> +	index =3D readl_relaxed(data->base + REG_PERF_STATE);
> +	index =3D min(index, LUT_MAX_ENTRIES - 1);
> +
> +	return policy->freq_table[index].frequency;
> +}

[Severity: Medium]
Can qcom_osm_get_freq() return 0, CPUFREQ_TABLE_END, or
CPUFREQ_ENTRY_INVALID when REG_PERF_STATE holds an index at or past the end
of the populated table?

qcom_osm_read_lut() stops at num_rows, writes CPUFREQ_TABLE_END there, and
leaves the remaining entries up to LUT_MAX_ENTRIES - 1 zeroed, while
qcom_osm_get_freq() clamps index only to LUT_MAX_ENTRIES - 1.  If
REG_PERF_STATE contains a higher index (for instance before the first write
after enabling OSM), returning 0 aborts cpufreq_policy_online() with -EIO,
and returning CPUFREQ_TABLE_END or CPUFREQ_ENTRY_INVALID reports a bogus
frequency.

[ ... ]

> +		l_val =3D div_u64(rate, xo_rate);
> +		row->freq_lut_val =3D FIELD_PREP(LUT_SRC, !!i) | l_val |
> +				    FIELD_PREP(LUT_CORE_COUNT, cpu_count) |
> +				    FIELD_PREP(LUT_PLL_DIV, i && l_val < OSM_PLL_MIN_LVAL);

[Severity: Low]
Could a zero xo_rate or out-of-range l_val/cpu_count cause a divide-by-zero
or corrupt row->freq_lut_val?

qcom_osm_probe() never checks that xo_rate or cpu_hw_rate is non-zero before
div_u64(rate, xo_rate) runs (and a zero cpu_hw_rate breaks out of
qcom_osm_read_lut() at index 0).  In addition, l_val is ORed directly into
freq_lut_val without FIELD_PREP(LUT_L_VAL, l_val) or bounds checking against
FIELD_MAX(LUT_L_VAL), and cpu_count is not validated against the 3-bit
LUT_CORE_COUNT field.

[ ... ]

> +	for (i =3D 0; i < lut->num_rows && acc_idx < SEQ_MEM_ACC_MAX_LEVELS; i+=
+) {
> +		if (lut->rows[i].spare_val <=3D last_spare)
> +			continue;
> +
> +		last_spare =3D lut->rows[i].spare_val;
> +		acc_val[acc_idx++] =3D i - 1;
> +		acc_val[acc_idx++] =3D i;
> +	}
> +
> +	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
> +		dev_err(&pdev->dev, "Only found %d of the two mem-acc crossovers\n",
> +			acc_idx / 2);
> +		return -EINVAL;
> +	}
> +
> +	/* Some MSM8998 parts need MEM-ACC switched one corner early */
> +	if (lut->acc_vc >=3D 0) {
> +		int acc_vc =3D lut->acc_vc;
> +
> +		if (acc_vc < LUT_MAX_ENTRIES - 1)
> +			acc_vc--;
> +
> +		ret =3D qcom_osm_seq_write(seq, SEQ_MEM_ACC_CROSSOVER_VC, lut->num_row=
s + 1);
> +		if (ret)
> +			return ret;
> +
> +		acc_val[2] =3D acc_vc - 1;
> +		acc_val[3] =3D max(acc_vc, 0);
> +		if (acc_val[2] <=3D acc_val[1])
> +			acc_val[1] =3D acc_val[2] - 1;
> +		if (acc_val[1] <=3D acc_val[0])
> +			acc_val[0] =3D acc_val[1] - 1;
> +
> +		for (i =3D 0; i < SEQ_MEM_ACC_MAX_LEVELS; i++)
> +			if (acc_val[i] < 0)
> +				acc_val[i] =3D SEQ_VC_NONE;
> +	}

[Severity: Low]
Can acc_val[0] be written to SEQ_MEM_ACC_0 as -1 (0xffffffff) instead of
SEQ_VC_NONE?

If row 0 already has spare_val > 1, the crossover loop sets acc_val[0] =3D =
-1,
and because the negative-to-SEQ_VC_NONE conversion runs only inside
if (lut->acc_vc >=3D 0), -1 is written verbatim when lut->acc_vc < 0.  Also,
qcom_osm_gen_params() accepts count =3D=3D LUT_MAX_ENTRIES (40), which makes
the LUT_MAX_ENTRIES - 1 sentinel (39) collide with active corner 39 and
writes crossover indices 40 and 41 beyond the 40-entry LUT.

[ ... ]

> +	/* 0xff is -1 to the sequencer: no corner below the threshold */
> +	ret =3D qcom_osm_seq_write(seq, SEQ_APM_THRESH_PREVC, apm_vc ? apm_vc -=
 1 : 0xff);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D qcom_osm_seq_write(seq, SEQ_APM_PARAM, 0x39 | apm_vc << 6);
> +	if (ret)
> +		return ret;
> +	dev_dbg(cpu_dev, "Wrote APM Pair: [%u-%u]\n", apm_vc - 1, apm_vc);

[Severity: Low]
Does this dev_dbg() print 4294967295 instead of 255 when apm_vc is 0?

SEQ_APM_THRESH_PREVC is written with 0xff when apm_vc is 0, whereas the log
formats apm_vc - 1 with %u.  Similarly, acc_val[] is signed int formatted
with %u above, and qcom_osm_update_opp() formats unsigned long freq_khz
with %ld instead of %lu.

[ ... ]

> +	ret =3D of_parse_phandle_with_args(cpu_np, "qcom,freq-domain",
> +					 "#freq-domain-cells", 0, &args);
> +	of_node_put(cpu_np);
> +	if (ret)
> +		return ret;
> +
> +	of_node_put(args.np);
> +
> +	return args.args[0] < OSM_NUM_DOMAINS ? args.args[0] : -EINVAL;

[Severity: Low]
Can qcom_osm_cpu_domain() read an uninitialized args.args[0] off the stack?

If a DT specifies #freq-domain-cells =3D <0>, of_parse_phandle_with_args()
succeeds with args.args_count =3D=3D 0 without writing args.args[0].  Check=
ing
args.args_count !=3D 1 (or using of_parse_phandle_with_fixed_args()) would
avoid the uninitialized read.

[ ... ]

> +static unsigned long qcom_osm_recalc_rate(struct clk_hw *hw, unsigned lo=
ng parent_rate)
> +{
> +	struct qcom_osm_data *data =3D container_of(hw, struct qcom_osm_data, c=
pu_clk);
> +
> +	return qcom_osm_get_freq(data->policy) * HZ_PER_KHZ;
> +}

[Severity: Medium]
Can qcom_osm_recalc_rate() use-after-free policy or policy->freq_table when
all CPUs in a domain go offline or the driver is removed?

qcom_osm_recalc_rate() reads data->policy without any lock or RCU
protection, while qcom_osm_cpu_exit() frees policy->freq_table immediately
and cpufreq_unregister_driver() in qcom_osm_remove() frees policy before
devres unregisters the clock provider:

CPU0                              CPU1
qcom_osm_recalc_rate()
  policy =3D data->policy
                                  __cpufreq_offline()
                                    qcom_osm_cpu_exit(policy)
                                      data->policy =3D NULL
                                      kfree(policy->freq_table)
  qcom_osm_get_freq(policy)
    policy->freq_table[index]  <-- use-after-free

On ARM64, the plain store data->policy =3D policy in qcom_osm_cpu_init() al=
so
lacks release/acquire ordering against qcom_osm_recalc_rate().

[ ... ]

> +	pd_node =3D of_parse_phandle(cpu_dev->of_node, "power-domains", 0);
> +	if (!pd_node)
> +		return dev_err_probe(dev, -ENODEV, "CPU power domain not found\n");

[Severity: Low]
Should this look up the "perf" entry in power-domain-names instead of
hardcoding index 0?

qcom_osm_init_opps() attaches the CPRh domain by name "perf", matching
cpus.yaml where a CPU node may list "psci" at index 0 before "perf".  With
index 0 hardcoded here, of_find_device_by_node() returns NULL on the PSCI
domain subnode and qcom_osm_probe() defers forever.

> +	pd_dev =3D of_find_device_by_node(pd_node);
> +	of_node_put(pd_node);
> +	bound =3D pd_dev && device_is_bound(&pd_dev->dev);
> +	if (pd_dev)
> +		put_device(&pd_dev->dev);
> +	if (!bound)
> +		return dev_err_probe(dev, -EPROBE_DEFER, "waiting for the CPRh\n");

[Severity: Medium]
Should device_is_bound(&pd_dev->dev) be called with
device_lock(&pd_dev->dev) held?

drivers/base/dd.c requires the device lock around device_is_bound() because
it reads dev->p and knode_driver without atomics.  Without it, a concurrent
CPRh probe can race on knode_driver and let qcom_osm_probe() proceed before
driver_bound() finishes.

[ ... ]

> +	qcom_osm.pdev =3D pdev;
> +
> +	/* Check for optional interconnect paths on CPU0 */
> +	ret =3D dev_pm_opp_of_find_icc_paths(cpu_dev, NULL);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to find icc paths\n");
> +
> +	memset(qcom_osm.data, 0, sizeof(qcom_osm.data));
> +	qcom_osm.soc_data =3D soc_data;

[Severity: Low]
Can a second matching platform device corrupt the live global qcom_osm
state?

qcom_osm_probe() unconditionally overwrites qcom_osm.pdev and zeroes
qcom_osm.data[] before checking whether an instance is already bound.  If a
second device probes, this zeroes the active MMIO base pointers and embedded
struct clk_hw objects before cpufreq_register_driver() later fails with
-EEXIST.

[ ... ]

> +		cpu_dev =3D get_cpu_device(cpumask_first(&cpus));
> +		ret =3D qcom_osm_setup(cpu_dev, &qcom_osm.data[i], cpu_count, i);

[Severity: Medium]
Is a NULL check missing on get_cpu_device() here?

If a present secondary CPU failed or deferred registration in
cpu_dev_register_generic(), get_cpu_device() returns NULL even though CPU 0
succeeded, causing a NULL pointer dereference inside qcom_osm_setup().

[ ... ]

> +	ret =3D devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_dat=
a);
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to add clock provider\n");
> +		return ret;
> +	}

[Severity: Medium]
Does registering the OF clock provider after the qcom_osm_setup() loop cause
a permanent -EPROBE_DEFER deadlock when CPU DT nodes reference this clock
provider?

qcom_osm_setup() -> qcom_osm_init_opps() -> dev_pm_opp_of_add_table(cpu_dev)
calls clk_get_optional(cpu_dev, NULL).  If the CPU node has
clocks =3D <&cpufreq_hw N>, that returns -EPROBE_DEFER because
devm_of_clk_add_hw_provider() has not run yet, so probe aborts before it can
register its own provider.  Moving devm_of_clk_add_hw_provider() ahead of
the qcom_osm_setup() loop avoids the deadlock.

[ ... ]

> +static void qcom_osm_remove(struct platform_device *pdev)
> +{
> +	cpufreq_unregister_driver(&qcom_osm_cpufreq_driver);
> +}
> +
> +static struct platform_driver qcom_osm_platform_driver =3D {
> +	.probe =3D qcom_osm_probe,
> +	.remove =3D qcom_osm_remove,
> +	.driver =3D {
> +		.name =3D "qcom-cpufreq-osm",
> +		.of_match_table =3D qcom_osm_match,
> +	},
> +};

[Severity: High]
Is unbinding, unloading, or failing probe after enabling OSM/ACD/CPRh safe
when the hardware handover is irreversible?

qcom_osm_probe() enables the alternate clock via devm_clk_get_enabled() for
LUT row 0 and power-collapse override, switches the CPUSS clock mux to ACD,
enables CPRh OSM mode, and sets REG_ENABLE before fallible clock provider
and cpufreq registration.  When qcom_osm_remove() runs (or a late probe step
fails), OSM stays live in hardware while devres disables the alternate clock
(HMSS_GPLL0_CLK_SRC / gpll0) and detaches the CPRh genpd, breaking CPRh
suspend/resume and risking a CPU hang.

On a subsequent rebind or module reload, qcom_osm_probe() does not check
whether REG_ENABLE is already set: it re-enters cprh_corner_init(), which
clears CPRH_CTL_OSM_ENABLED while OSM is active, and overwrites live LUT,
sequencer, and ACD registers.  Suppressing bind/unbind (like cprh_driver)
and keeping the alternate clock enabled across the handover would avoid
tearing down or reprogramming live hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D49
