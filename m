Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B29606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7FHTRrg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A14DE11215B;
	Tue, 15 Dec 2026 17:54:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6ADF10ED6A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:54:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E93762120;
 Tue, 15 Dec 2026 17:54:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3BC1F00936;
 Tue, 15 Dec 2026 17:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357266;
 bh=nulWPHen/ee3gQ0rqsF0dNNTZ40E7fYtfhk7KvG+jKA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c7FHTRrgMXdc133HP4ZiWF2qTiQ26LOPWrojd9MvWzIQTK0xiSNUqbowzk4At0jXi
 XYiA618ZE6NewCgrDvNpJDspaZf2Nza+bVlG9yxaaqZmZfr1ov4+NM7J7usKSrGyC5
 Ofzxy6MuJ7KRnP76+ckQoLKM847sUWrJkhl5iW/nru3kYA5zgxSPE3sOaFGe0bN01w
 8ymgRYOIYtPih3Idnpc+LF5ZRM1Glyy/wf6F6cV9q4ZcUZr2psxsLv0IQfCFr2zKFg
 NMoAG9B/63pMtoF6c87Alp0t7khti9JCFfzNHzHoxQwic+Zb7klJ/TKKOqaiT70ZhU
 xKXrntUz8D6wQ==
Message-ID: <sashiko-outbox-271192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/12] iio: adc: stm32-mdf: add serial interfaces
 support
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-4-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-4-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:54:25 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] iio: adc: stm32-mdf: unregistered clk_data->hws slots left
  NULL
- [Medium] iio: adc: stm32-mdf: static clk_cck structs cause UAF on
  second probe
- [Medium] iio: adc: stm32-mdf: CCKx external input clock mode fails
  probe
- [Medium] iio: adc: stm32-mdf: undocumented incomplete Manchester modes
  in SITF
- [Low] iio: adc: stm32-mdf: split __free(kfree) declaration and
  assignment
- [Low] iio: adc: stm32-mdf: premature refcnt decrement in
  stm32_mdf_sitf_stop()
- [Low] iio: adc: stm32-mdf: MMIO map and read before reg check in sitf
  init
- [Low] iio: adc: stm32-mdf: missing fwnode refcount in
  stm32_mdf_sitf_parse()
--

commit a795760be4b2ec24a8742e20195de465d5e006d7
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add serial interfaces support

This commit adds STM32 MDF serial interface (SITF) initialization,
clock mux registration, regmap setup, and reference-counted start/stop
helpers in stm32-mdf-serial.c, and wires SITF init, clock provider
registration, and suspend/resume cache handling into stm32-mdf-core.c.

> diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf=
-core.c
> index 766ed5780c409..19d93e44634ff 100644
> --- a/drivers/iio/adc/stm32-mdf-core.c
> +++ b/drivers/iio/adc/stm32-mdf-core.c
> @@ -516,6 +516,7 @@ static int stm32_mdf_core_register_clock_provider(str=
uct platform_device *pdev,
>  	int index =3D 0, ret, clk_id;
>  	struct clk_hw *mdf_hw[] =3D { &clk_cck0.hw, &clk_cck1.hw };
>  	struct clk_cckx_gate *gate;
> +	struct stm32_mdf_sitf *sitf;
> =20
>  	clk_cck.hw.init =3D CLK_HW_INIT_PARENTS_DATA("clk_cck", clk_cck_parent_=
data, &clk_cck_ops, 0);
>  	clk_cck0.hw.init =3D CLK_HW_INIT_HW(STM32_MDF_CCK0, &clk_cck.hw, &clk_c=
ckx_gate_ops,

[Severity: Medium]
Can probing a second MDF instance corrupt the first instance's clocks via
the file-scope static clk_cck, clk_cck0, and clk_cck1 structures?

When a second device calls stm32_mdf_core_register_clock_provider(), it
overwrites clk_cck.priv and passes &clk_cck.hw to devm_clk_hw_register().
__clk_core_init() overwrites hw->core before failing with -EEXIST on the
duplicate name, and __clk_register() then clears hw->clk and releases the
new core.  That leaves the first instance with dangling priv and core
pointers (use-after-free) and a NULL hw->clk that turns clk_hw_unregister()
on unbind into a no-op leak.

Moving clk_cck, clk_cck0, and clk_cck1 into struct stm32_mdf_priv with
per-instance clock names avoids sharing state across probes.

> @@ -529,15 +530,16 @@ static int stm32_mdf_core_register_clock_provider(s=
truct platform_device *pdev,
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to register clk_cck");
> =20
> -	clk_data =3D devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX=
_CCK), GFP_KERNEL);
> +	clk_data =3D devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX=
_CCK + priv->mdf.nbf),
> +				GFP_KERNEL);
>  	if (!clk_data)
>  		return -ENOMEM;
> =20
>  	/*
> -	 * Set num to max number of clock. This allows any clocks indice below =
maximum in
> -	 * of_clk_hw_onecell_get, whatever the actual number of providers.
> +	 * CCKx use fixed IDs 0 and 1, followed by one mux per SITF. IDs of unr=
egistered clocks are
> +	 * allowed in of_clk_hw_onecell_get.
>  	 */
> -	clk_data->num =3D STM32_MDF_MAX_CCK;
> +	clk_data->num =3D STM32_MDF_MAX_CCK + priv->mdf.nbf;

[Severity: Medium]
Should unregistered entries in clk_data->hws[] be initialized to
ERR_PTR(-ENOENT) instead of being left NULL by devm_kzalloc()?

of_clk_hw_onecell_get() returns clk_data->hws[idx] verbatim, and
clk_hw_create_clk() propagates NULL as a NULL struct clk * rather than an
error pointer.  If a board DT omits a CCKx output or disables a SITF child
node while still referencing its clock ID, consumers and assigned-clocks
receive a NULL dummy clock that silently succeeds instead of failing with
-ENOENT, and assigned-clock-parents reparents the target clock to NULL
(orphaning it).

[ ... ]

> @@ -577,6 +581,12 @@ static int stm32_mdf_core_register_clock_provider(st=
ruct platform_device *pdev,
>  		return ret;
>  	}
> =20
> +	/* The SITF mux parents are selected by the provider assigned clocks. */
> +	list_for_each_entry(sitf, &priv->mdf.sitf_list, entry)
> +		if (!clk_hw_get_parent(&sitf->mux))
> +			return dev_err_probe(dev, -EINVAL, "Missing CCKx clock for SITF%u\n",
> +					     sitf->id);
> +

[Severity: Medium]
Does this break valid Devicetree configurations where CCK0 or CCK1 is used
as an external serial clock input?

st,stm32mp25-mdf.yaml documents that CCK0 and CCK1 can operate as inputs
(omitted from optional clock-output-names) while still being selectable by
CLK_SITFn.  Because stm32_mdf_core_register_clock_provider() only registers
CCKx clocks listed in clock-output-names and stm32_mdf_sitf_register_clk()
hardcodes only STM32_MDF_CCK0 and STM32_MDF_CCK1 as parents, any SITF using
an external CCKx input has no registered parent and fails probe here with
-EINVAL.

The commit message also states that this patch selects an external serial
clock or an MDF CCK output and validates the clock requirements of each
mode, neither of which is implemented here.

[ ... ]

> diff --git a/drivers/iio/adc/stm32-mdf-serial.c b/drivers/iio/adc/stm32-m=
df-serial.c
> new file mode 100644
> index 0000000000000..58a1c69169b0d
> --- /dev/null
> +++ b/drivers/iio/adc/stm32-mdf-serial.c

[ ... ]

> +static const char * const stm32_mdf_sitf_modes[] =3D {
> +	[STM32_MDF_MODE_SPI] =3D "spi",
> +	[STM32_MDF_MODE_LF_SPI] =3D "lf_spi",
> +	[STM32_MDF_MODE_MANCHESTER_R] =3D "manchester_r",
> +	[STM32_MDF_MODE_MANCHESTER_F] =3D "manchester_f",
> +};

[Severity: Medium]
Should manchester_r and manchester_f be accepted here when they are not in
the DT binding and Manchester decoding is not implemented?

st,stm32mp25-mdf.yaml restricts st,sitf-mode to spi and lf_spi.  Nothing in
the driver programs MDF_SITFCR_STH_MASK (leaving the Manchester threshold
at 0), and stm32_mdf_core_register_clock_provider() still requires a CCKx
output clock parent even though Manchester mode recovers the clock from the
bitstream.

[ ... ]

> +	sitf->refcnt--;
> +
> +	if (sitf->refcnt)
> +		return 0;
> +
> +	return regmap_clear_bits(sitf->regmap, MDF_SITFCR_REG, MDF_SITFCR_SITFE=
N);
> +}

[Severity: Low]
Should sitf->refcnt be decremented only after regmap_clear_bits() succeeds,
matching stm32_mdf_sitf_start()?

Because sitf->regmap has mdf->kclk attached, regmap_clear_bits() can fail
if clk_enable() fails in regmap_mmio_write().  Leaving refcnt at 0 while
MDF_SITFCR_SITFEN remains set desynchronizes software state from hardware
and causes a retry of stm32_mdf_sitf_stop() to return -EPERM.

[ ... ]

> +static int stm32_mdf_sitf_register_clk(struct device *dev, struct stm32_=
mdf_sitf *sitf)
> +{
> +	static const char *const parents[] =3D { STM32_MDF_CCK0, STM32_MDF_CCK1=
 };
> +
> +	char *name __free(kfree) =3D NULL;
> +	int ret;
> +
> +	name =3D kasprintf(GFP_KERNEL, "%s-sitf%u", dev_name(dev), sitf->id);

[Severity: Low]
This isn't a bug, but name can be initialized directly in the declaration
(char *name __free(kfree) =3D kasprintf(...)) instead of being initialized =
to
NULL and assigned below, following the cleanup API convention.  The same
applies to name in stm32_mdf_sitf_init() right after the of_node_name_eq()
check.

[ ... ]

> +	sitf->id =3D idx;
> +	sitf->node =3D of_fwnode_handle(np);
> +	spin_lock_init(&sitf->lock);

[Severity: Low]
Does sitf->node need a reference via fwnode_handle_get() (paired with a
devm release action)?

stm32_mdf_sitf_init() iterates children with
for_each_available_child_of_node_scoped(), which drops the child reference
at the end of each iteration while sitf persists on mdf->sitf_list.  Under
CONFIG_OF_DYNAMIC, detaching the sitf child node without unbinding the
parent MDF device would leave sitf->node dangling.

[ ... ]

> +		base =3D devm_of_iomap(dev, child, 0, NULL);
> +		if (IS_ERR(base))
> +			return PTR_ERR(base);
> +
> +		sitf->regmap =3D stm32_mdf_sitf_regmap_init(dev, mdf->kclk, base, name=
);
> +		if (IS_ERR(sitf->regmap))
> +			return dev_err_probe(dev, PTR_ERR(sitf->regmap),
> +					     "Failed to init SITF regmap\n");
> +
> +		ret =3D stm32_mdf_sitf_parse(dev, child, sitf);

[Severity: Low]
Should stm32_mdf_sitf_parse() validate the child reg property before
devm_of_iomap() and stm32_mdf_sitf_regmap_init() run?

With REGCACHE_FLAT and num_reg_defaults_raw =3D 1, regcache_hw_init()
performs a 32-bit MMIO read at offset 0 during regmap creation.  A
misaligned or out-of-range reg value in DT would therefore be mapped and
read before stm32_mdf_sitf_parse() rejects it, risking an alignment fault
or bus abort.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D4
