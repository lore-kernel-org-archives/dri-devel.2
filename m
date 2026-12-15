Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941C0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyqCYLR7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F10CE10E1E1;
	Tue, 15 Dec 2026 17:53:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C0FF10E1E1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:53:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EF5C345833;
 Tue, 15 Dec 2026 17:53:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7694E1F00936;
 Tue, 15 Dec 2026 17:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357225;
 bh=XGAHI11ew5PZkqGoP8bAPOoaLM4EKGFkVT8Uok4tedc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DyqCYLR7WUKh8vloQTvajGpB9OANLFw3LoXXaDcw09cV/Mt5O/WZi8R/Y2T5wSe8f
 S1XCZgbgCo+tOekeLQmZc8A6cY/iWuomgC+gc+6E/pebN3Q4SyLtWA+mYwK1tssv88
 dRQwKrA0h+qXMP3duhK2bjXSGqmGZbWWVUEA9nNtQ0Y33mkA1S7JoFdAu3RVHhVjgs
 1wuJL17WKqKF/XeEW1cSa2RvWnMxZZ8xdM1Fppo6YlISHs4C0mqTqjw7Lc4hEQCRDu
 xVsQj2JEyiTEPT0DH0vOhp1+tO53q2cmw9kC0gJ9BOYr7X/M3XnKl3PhaKwcJ3krbF
 J/SEGp7Ek2KJQ==
Message-ID: <sashiko-outbox-271187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/12] iio: adc: stm32-mdf: provide cck clocks
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-3-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-3-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:53:45 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] iio: adc: stm32-mdf: static global clk_hw structs corrupt
  multi-instance state
- [High] iio: stm32-mdf: CCK clocks registered before
  pm_runtime_enable() in probe
- [Medium] iio: adc: stm32-mdf: NULL deref on duplicate
  clock-output-names entries
- [Medium] iio: adc: stm32-mdf: unpopulated clk_data->hws left NULL
  instead of -ENOENT
- [Medium] iio: adc: stm32-mdf: stm32_mdf_core_get_cck() returns zero or
  stale rate
- [Medium] iio: adc: stm32-mdf: stm32_mdf_core_restore_cck() skips
  divider restoration
- [Medium] iio: stm32-mdf: clock provider published before setting
  CCK0DIR and CCK1DIR
- [Medium] iio: stm32-mdf: unprotected PROCDIV/CCKDIV writes while clock
  gen is active
- [Medium] iio: adc: stm32-mdf: race between kclk rate lock and
  MDF_CKG_CKGDEN
- [Low] iio: stm32-mdf: unlocked read of cck_freq_actual in
  stm32_mdf_core_get_cck()
- [Low] iio: stm32-mdf: strncmp prefix match and NULL clk_name log in
  clock setup
- [Low] iio: stm32-mdf: undisclosed st,interleave activation in core
  probe
- [Low] iio: adc: stm32-mdf: STM32_MDF_CCK0/1 macros collide with DT
  binding
--

commit b2604ba9fc4cd88931fb27b7ecb4d8d862b94c74
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: provide cck clocks

This commit registers the MDF CCK divider and CCK0/CCK1 gate clocks with
the common clock framework and exposes helpers for child drivers to query
and restore the CCK clock configuration.

> diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf=
-core.c
> index 3a66a86f0aef3..766ed5780c409 100644
> --- a/drivers/iio/adc/stm32-mdf-core.c
> +++ b/drivers/iio/adc/stm32-mdf-core.c

[ ... ]

> @@ -195,6 +216,20 @@ int stm32_mdf_core_trigger(struct stm32_mdf *mdf)
>  }
>  EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_trigger, "stm32-mdf-adc");
> =20
> +/**
> + * stm32_mdf_core_get_cck() - Get the configured CCK frequency
> + * @mdf: MDF instance
> + *
> + * Return: The actual CCK frequency, in Hz.
> + */
> +unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf)
> +{
> +	struct stm32_mdf_priv *priv =3D to_stm32_mdf_priv(mdf);
> +
> +	return priv->cck_freq_actual;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_get_cck, "stm32-mdf-adc");
> +

[Severity: Medium]
Can stm32_mdf_core_get_cck() return zero or a stale rate?

priv->cck_freq_actual is zero-initialized and only written inside
stm32_mdf_core_cck_divider_set_rate().  Before any divider change, or when
clk_set_rate() bails out early because the requested rate already matches
the current recalculated rate, .set_rate() is skipped and this returns 0.

When parent priv->kclk changes rate, clk_change_rate() ignores errors from
.set_rate() and updates core->rate via clk_recalc(), leaving
priv->cck_freq_actual stale if .set_rate() fails, or overwriting it with
the drifted rate if .set_rate() succeeds.  Querying the live rate via
clk_hw_get_rate() (and storing any expected target rate separately if drift
detection is needed) avoids this divergence.

[Severity: Low]
Is this read of priv->cck_freq_actual a data race with
stm32_mdf_core_cck_divider_set_rate()?

stm32_mdf_core_cck_divider_set_rate() writes priv->cck_freq_actual under
the CCF prepare_lock, while stm32_mdf_core_get_cck() reads it without any
lock or READ_ONCE()/WRITE_ONCE().  Querying CCF directly or synchronizing
the accesses would avoid the KCSAN data race.

[ ... ]

> @@ -234,6 +269,33 @@ void stm32_mdf_core_unlock_kclk_rate(struct stm32_md=
f *mdf)
>  }
>  EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_unlock_kclk_rate, "stm32-mdf-ad=
c");
> =20
> +/**
> + * stm32_mdf_core_restore_cck() - Restore the MDF kernel clock rate
> + * @mdf: MDF instance
> + *
> + * Set the kernel clock to the rate recorded when the MDF core was probe=
d.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int stm32_mdf_core_restore_cck(struct stm32_mdf *mdf)
> +{
> +	struct stm32_mdf_priv *priv =3D to_stm32_mdf_priv(mdf);
> +	struct device *dev =3D priv->dev;
> +	int ret;
> +
> +	ret =3D clk_set_rate(priv->kclk, priv->kclk_rate_hz);
> +	if (ret) {
> +		dev_err(dev, "Failed to change kernel clock rate from [%lu]Hz to [%lu]=
Hz: [%d]\n",
> +			clk_get_rate(priv->kclk), priv->kclk_rate_hz, ret);
> +		return ret;
> +	}
> +
> +	dev_dbg(dev, "MDF kernel clock rate changed to [%lu]Hz.\n", priv->kclk_=
rate_hz);
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_restore_cck, "stm32-mdf-adc");
> +

[Severity: Medium]
Can stm32_mdf_core_restore_cck() silently overclock CCK above
STM32_MDF_MAX_CCK_RATE or leave it at the wrong frequency?

This only restores priv->kclk without adjusting PROCDIV or CCKDIV.  When
kclk is raised while MDF_CKGCR_REG holds smaller dividers, clk_calc_subtree=
()
recalculates the child rate without calling .determine_rate(), and
clk_change_rate() ignores the -EINVAL returned by
stm32_mdf_core_cck_set_rate() if the resulting rate exceeds 25 MHz.  The
call still returns 0 with MDF_CKGCR_REG unchanged and priv->cck_freq_actual
stale.

[Severity: Medium]
Can stm32_mdf_core_restore_cck() race with MDF_CKG_CKGDEN enable/disable in
stm32_mdf_core_start_mdf() and stm32_mdf_core_stop_mdf()?

stm32_mdf_core_start_mdf() sets MDF_CKG_CKGDEN before calling
clk_rate_exclusive_get(priv->kclk), and stm32_mdf_core_stop_mdf() calls
clk_rate_exclusive_put(priv->kclk) before clearing MDF_CKG_CKGDEN.  Because
stm32_mdf_core_restore_cck() does not hold priv->state_lock, a concurrent
call can change priv->kclk while the clock generator is active:

CPU0                                    CPU1
stm32_mdf_core_start_mdf()
  regmap_set_bits(..., MDF_CKG_CKGDEN)
                                        stm32_mdf_core_restore_cck()
                                          clk_set_rate(priv->kclk, ...)
                                            <-- kclk changes while active
  clk_rate_exclusive_get(priv->kclk)

Calling clk_rate_exclusive_get() before setting MDF_CKG_CKGDEN (releasing
it on error) and clk_rate_exclusive_put() after clearing MDF_CKG_CKGDEN
closes both windows.

[ ... ]

> +static int stm32_mdf_core_cck_divider_set_rate(struct stm32_mdf_priv *pr=
iv, unsigned long rate,
> +					       unsigned long parent_rate)
> +{
> +	struct device *dev =3D priv->dev;
> +	unsigned long procdiv;
> +	unsigned int cckdiv;
> +	int ret;
> +
> +	ret =3D stm32_mdf_core_cck_dividers(dev, rate, parent_rate, &procdiv, &=
cckdiv);
> +	if (ret)
> +		return ret;
> +
> +	/* Configure CKGCR register */
> +	dev_dbg(dev, "Set MDF dividers: CCKDIV [%u], PROCDIV [%lu]\n", cckdiv, =
procdiv);
> +	ret =3D regmap_update_bits(priv->regmap, MDF_CKGCR_REG,
> +				 MDF_CKG_CCKDIV_MASK | MDF_CKG_PROCDIV_MASK,
> +				 FIELD_PREP(MDF_CKG_CCKDIV_MASK, cckdiv - 1) |
> +				 FIELD_PREP(MDF_CKG_PROCDIV_MASK, procdiv - 1));
> +	if (!ret)
> +		priv->cck_freq_actual =3D DIV_ROUND_CLOSEST(parent_rate, procdiv * cck=
div);
> +
> +	return ret;
> +}

[Severity: Medium]
Can an external consumer reprogram PROCDIV and CCKDIV while the MDF clock
generator is active?

stm32_mdf_core_start_mdf() calls clk_rate_exclusive_get(priv->kclk), but
CCF's clk_core_rate_protect() only propagates upward to parents, not
downward to child clk_cck.  A clk_set_rate() call on cck0 or cck1 therefore
reaches stm32_mdf_core_cck_divider_set_rate() while MDF_CKG_CKGDEN and
MDF_CKG_ACTIVE are set, glitching live fproc/cck clocks or desynchronizing
the REGCACHE_FLAT cache from hardware if divider writes are ignored while
active.

Because stm32_mdf_core_start_mdf() holds priv->state_lock across
clk_rate_exclusive_get() (which acquires CCF prepare_lock), clk_cck_ops
must not take priv->state_lock; rate-protecting clk_cck itself (which also
propagates up to kclk) or rejecting updates while MDF_CKG_CKGDEN/ACTIVE is
set avoids an ABBA deadlock.

[ ... ]

> +static struct clk_mdf_cck clk_cck;

[ ... ]

> +static struct clk_cckx_gate clk_cck0 =3D {
> +	.map_offset =3D MDF_CKGCR_REG,
> +	.bit_idx =3D 1,
> +};
> +
> +static struct clk_cckx_gate clk_cck1 =3D {
> +	.map_offset =3D MDF_CKGCR_REG,
> +	.bit_idx =3D 2,
> +};
> +
> +static int stm32_mdf_core_register_clock_provider(struct platform_device=
 *pdev,
> +						  struct stm32_mdf_priv *priv)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct device_node *node =3D dev_of_node(dev);
> +	struct clk_hw_onecell_data *clk_data;
> +	struct property *prop;
> +	const char *clk_name;
> +	u32 ckgcr =3D 0;
> +	int index =3D 0, ret, clk_id;
> +	struct clk_hw *mdf_hw[] =3D { &clk_cck0.hw, &clk_cck1.hw };
> +	struct clk_cckx_gate *gate;
> +
> +	clk_cck.hw.init =3D CLK_HW_INIT_PARENTS_DATA("clk_cck", clk_cck_parent_=
data, &clk_cck_ops, 0);
> +	clk_cck0.hw.init =3D CLK_HW_INIT_HW(STM32_MDF_CCK0, &clk_cck.hw, &clk_c=
ckx_gate_ops,
> +					  CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);
> +	clk_cck1.hw.init =3D CLK_HW_INIT_HW(STM32_MDF_CCK1, &clk_cck.hw, &clk_c=
ckx_gate_ops,
> +					  CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);
> +
> +	clk_cck.priv =3D priv;
> +
> +	ret =3D devm_clk_hw_register(dev, &clk_cck.hw);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to register clk_cck");

[Severity: High]
Can probing a second MDF instance corrupt the first instance's clocks and
cause a use-after-free?

clk_cck, clk_cck0, and clk_cck1 are file-scope globals with hardcoded CCF
names.  When a second instance probes, it overwrites clk_cck.priv and
hw.init on the live first instance before devm_clk_hw_register() fails with
-EEXIST on the duplicate name.  On that error path, __clk_register() clears
hw->clk and hw->core to NULL on the shared struct, and devres frees the
second instance's priv.  Subsequent CCF callbacks on the first instance
then dereference the freed priv (use-after-free), and unbinding the first
instance silently skips clk_unregister(NULL), leaking its clk_core.

Concurrent probes also race unsynchronized on these globals.  Even with a
single instance, assigning CLK_HW_INIT_HW() before the loop leaves a
dangling stack compound-literal pointer in global hw.init if cck0 or cck1
is omitted from clock-output-names.  Allocating clk_mdf_cck and
clk_cckx_gate per device with device-scoped names and initializing hw.init
just before registration avoids all three issues.

> +	clk_data =3D devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX=
_CCK), GFP_KERNEL);
> +	if (!clk_data)
> +		return -ENOMEM;
> +
> +	/*
> +	 * Set num to max number of clock. This allows any clocks indice below =
maximum in
> +	 * of_clk_hw_onecell_get, whatever the actual number of providers.
> +	 */
> +	clk_data->num =3D STM32_MDF_MAX_CCK;

[Severity: Medium]
Should unpopulated slots in clk_data->hws[] be initialized to
ERR_PTR(-ENOENT)?

Because devm_kzalloc() leaves unused entries NULL while clk_data->num is
STM32_MDF_MAX_CCK, a consumer looking up an omitted cck0 or cck1 gets NULL
from of_clk_hw_onecell_get() -> clk_hw_create_clk().  Consumers checking
IS_ERR() then treat it as a valid dummy clock instead of reporting a
missing clock.

> +	of_property_for_each_string(node, "clock-output-names", prop, clk_name)=
 {
> +		if (index >=3D STM32_MDF_MAX_CCK) {
> +			dev_err(dev, "Too many cck providers defined\n");
> +			return -EINVAL;
> +		}
> +
> +		if (!strncmp(clk_name, "cck0", 4)) {
> +			clk_id =3D 0;
> +		} else if (!strncmp(clk_name, "cck1", 4)) {
> +			clk_id =3D 1;
> +		} else {
> +			dev_err(dev, "Unexpected cck clock provider name [%s]\n", clk_name);
> +			return -EINVAL;
> +		}
> +
> +		gate =3D to_clk_cckx_gate(mdf_hw[clk_id]);
> +		gate->map =3D priv->regmap;
> +
> +		ret =3D devm_clk_hw_register(dev, mdf_hw[clk_id]);

[Severity: Medium]
Can duplicate entries in clock-output-names trigger a NULL pointer
dereference in __clk_register()?

If clock-output-names lists two entries mapping to the same clk_id (such as
"cck0", "cck0"), the first devm_clk_hw_register() clears hw->init to NULL,
and the second call dereferences init->name unconditionally in
__clk_register().  Checking whether clk_data->hws[clk_id] is already
populated and returning -EINVAL prevents this.

[ ... ]

> +	ret =3D devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_dat=
a);
> +	if (ret) {
> +		dev_err(dev, "Failed to add %s clock provider: %d\n",
> +			clk_name ? clk_name : "", ret);
> +		return ret;
> +	}

[Severity: Low]
Will clk_name always be NULL here?

The of_property_for_each_string() loop has no break, so it exits only when
clk_name is NULL and this error message always prints an empty name.  Also,
using strcmp() instead of strncmp(..., 4) in the loop above would reject
invalid suffixed names like "cck0_bad".

> +	/* Configure CKGCR register */
> +	return regmap_update_bits(priv->regmap, MDF_CKGCR_REG,
> +				  MDF_CKG_CCK1DIR | MDF_CKG_CCK0DIR, ckgcr);
> +}

[Severity: Medium]
Should MDF_CKG_CCK0DIR and MDF_CKG_CCK1DIR be configured before calling
devm_of_clk_add_hw_provider()?

of_clk_add_hw_provider() immediately publishes the provider and calls
of_clk_set_defaults() to apply DT assigned-clocks, so consumers can
configure and enable CCK0/CCK1 while the pins are still in their reset
input direction.  Programming MDF_CKGCR_REG first also avoids leaving a
published provider if the register update fails.

[ ... ]

> @@ -412,6 +733,13 @@ static int stm32_mdf_core_probe(struct platform_devi=
ce *pdev)
>  		return ret;
> =20
>  	priv->kclk_rate_hz =3D clk_get_rate(priv->kclk);
> +	ret =3D stm32_mdf_core_register_clock_provider(pdev, priv);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D stm32_mdf_core_configure_interleave(priv);
> +	if (ret)
> +		return ret;

[Severity: High]
Does registering the CCK clocks before pm_runtime_enable(dev) disable CCF
runtime PM management for them?

__clk_register() -> clk_pm_runtime_init() checks pm_runtime_enabled(dev)
once at registration time.  Because pm_runtime_enable(dev) runs later in
stm32_mdf_core_probe(), core->rpm_enabled stays false and
clk_pm_runtime_get() becomes a no-op.  Once probe calls pm_runtime_put(dev),
subsequent clock operations access MDF_CKGCR_REG via priv->regmap while the
MDF device and its power domain may be runtime-suspended.  Enabling runtime
PM before registering the clocks lets CCF manage it properly.

[Severity: Low]
Does the call to stm32_mdf_core_configure_interleave() belong in commit
"iio: adc: stm32-mdf: add core registration" instead?

The commit message only describes CCK clock registration and helpers, yet
this also activates st,interleave DT parsing and MDF_GCR_ILVNB_MASK
programming for a static function that was left unused in the preceding
commit.

> diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
> index 7e1056ad2d079..f870d9c811699 100644
> --- a/drivers/iio/adc/stm32-mdf.h
> +++ b/drivers/iio/adc/stm32-mdf.h
> @@ -177,6 +177,9 @@
> =20
>  #define STM32MP25_MDF_IPIDR_NUMBER 0x00110032
> =20
> +#define STM32_MDF_CCK0 "clk_cck0"
> +#define STM32_MDF_CCK1 "clk_cck1"
> +

[Severity: Low]
Do STM32_MDF_CCK0 and STM32_MDF_CCK1 collide with the integer clock ID
macros in include/dt-bindings/clock/st,stm32mp25-mdf.h?

Commit "dt-bindings: iio: adc: add stm32mp2 mdf filter" defines those exact
macro names as 0 and 1, so any source file including both headers would hit
redefinition errors and mismatched expansions.  Using distinct names such
as STM32_MDF_CCK0_NAME and STM32_MDF_CCK1_NAME avoids the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D3
