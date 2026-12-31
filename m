Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4FE606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjR/fyMW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B451810E4A5;
	Thu, 31 Dec 2026 19:03:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02C3610E4A5
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 19:03:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 27E4560E3B;
 Thu, 31 Dec 2026 19:03:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4A91F000CA;
 Thu, 31 Dec 2026 19:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798743790;
 bh=KjHdYL1JUMDmGbuZFzJkH9N8uIRp6nHSmnL+S81NTdU=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=VjR/fyMWfMb1VibFKffZqSe4S4JcZJSWu6qI6hrnFh9nLcBoUjWxyE/IMaL7ddVYr
 QyBxR/p+aukhsg2JIyJVu43T12NJiTcLt++O030lz5lvn51p/uC3fQikNDkJlUTp6E
 VMBF/KsQs71av91ufyf8gVI4AACAT1kpYRUSmhDGNsKkYco1GTR3AbkQ5cnBoacs6u
 y8hHtT+rCg6lo2WbBoWGTHvDlhANxeasnBbWG3MpJKeQzr2N5BHHvmHb5+Jt8xNUQA
 V990AtaW0bnKTZOBGWfreLNu6OeFncxc9uo7AXsFYy+ezVO9cdOVEXDCPcS+NQKI5r
 UTS/bkhr2h+TA==
Date: Thu, 31 Dec 2026 19:02:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sumit
 Semwal <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, Arnaud
 Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam Girdwood"
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav Kysela"
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
Subject: Re: [PATCH v3 03/12] iio: adc: stm32-mdf: provide cck clocks
Message-ID: <20261231190254.2d2ed62c@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-3-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-3-62589170d6fd@foss.st.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 18:38:08 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> MDF clock outputs can supply the serial interfaces and their external
> converters. Register CCK0 and CCK1 with the common clock framework so that
> consumers can configure and gate these outputs through the clock API.
> 
> Implement rate selection using the processing and CCK dividers, checking
> the hardware limits and clock accuracy.
> 
> Expose helpers for child drivers to retrieve the CCK rate and restore its
> configuration.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> ---
>  drivers/iio/adc/stm32-mdf-core.c | 334 ++++++++++++++++++++++++++++++++++++++-
>  drivers/iio/adc/stm32-mdf.h      |   5 +
>  2 files changed, 336 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf-core.c
> index 3a66a86f0aef..766ed5780c40 100644
> --- a/drivers/iio/adc/stm32-mdf-core.c
> +++ b/drivers/iio/adc/stm32-mdf-core.c
> @@ -9,18 +9,25 @@
>  #include <linux/bitfield.h>
>  #include <linux/cleanup.h>
>  #include <linux/clk.h>
> +#include <linux/clk-provider.h>
>  #include <linux/container_of.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
> +#include <linux/device-id/of.h>

Shouldn't need this as bus header should be enough.

>  #include <linux/err.h>
>  #include <linux/errno.h>
>  #include <linux/export.h>
> +#include <linux/gfp_types.h>
>  #include <linux/io.h>
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>

How to get Uwe to be really grumpy with you ;)

> +#include <linux/math.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>

>  /**
>   * stm32_mdf_core_stop_mdf() - Stop an MDF channel
>   * @mdf: MDF instance
> @@ -261,6 +323,265 @@ int stm32_mdf_core_stop_mdf(struct stm32_mdf *mdf)
>  }
>  EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_stop_mdf, "stm32-mdf-adc");
>  
> +static int stm32_mdf_core_cck_dividers(struct device *dev, unsigned long rate,
> +				       unsigned long parent_rate, unsigned long *procdiv,
> +				       unsigned int *cckdiv)
> +{
> +	unsigned long ratio, delta, delta_ppm;
> +
> +	if (!rate || rate > STM32_MDF_MAX_CCK_RATE || !parent_rate)
> +		return -EINVAL;
> +
> +	ratio = DIV_ROUND_CLOSEST(parent_rate, rate);
> +	if (!ratio) {
> +		dev_err(dev, "CCK frequency above kernel frequency\n");
> +		return -EINVAL;
> +	}
> +
> +	delta = abs(parent_rate - (ratio * rate));
> +
> +	delta_ppm = div64_ul(1000000ULL * delta, parent_rate);
> +	if (delta_ppm > 1000) {
> +		/* If frequency deviation is higher than 1000 ppm return error */
> +		dev_dbg(dev, "CCK clock deviation [%lu] ppm too large: [%lu] vs [%lu] Hz\n",
> +			delta_ppm, DIV_ROUND_CLOSEST(parent_rate, ratio), rate);
> +		return -EINVAL;
> +	} else if (delta_ppm) {
	if (delta_ppm)

given returned.

> +		dev_dbg(dev, "CCK clock frequency not accurate: [%lu] ppm deviation\n", delta_ppm);
> +	}
> +
> +	/*
> +	 * The total divider ratio must be split between proc divider and cck divider. Try to
> +	 * maximize cck divider first, to help fulfilling frequency ratio requirements between fproc
> +	 * and fcck.
> +	 */
> +	*cckdiv = min_t(unsigned long, ratio, MDF_CKG_CCKDIV_MAX);

min() doesn't work? 

> +	while (ratio % *cckdiv)
> +		(*cckdiv)--;
> +	*procdiv = ratio / *cckdiv;
> +
> +	if (*procdiv > MDF_PROCDIV_MAX) {
> +		dev_err(dev, "Proc divider out of range: %lu > %lu\n", *procdiv, MDF_PROCDIV_MAX);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +struct clk_cckx_gate {
> +	struct clk_hw hw;
> +	struct regmap	*map;
> +	u32		map_offset;
> +	u8		bit_idx;
> +	u8		flags;
> +};
> +
> +#define to_clk_cckx_gate(_hw) container_of(_hw, struct clk_cckx_gate, hw)

> +
> +static struct clk_cckx_gate clk_cck0 = {
> +	.map_offset = MDF_CKGCR_REG,
> +	.bit_idx = 1,
> +};
> +
> +static struct clk_cckx_gate clk_cck1 = {
> +	.map_offset = MDF_CKGCR_REG,
> +	.bit_idx = 2,
> +};

This is the non const static data I'm moaning about below

> +
> +static int stm32_mdf_core_register_clock_provider(struct platform_device *pdev,
> +						  struct stm32_mdf_priv *priv)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct device_node *node = dev_of_node(dev);
> +	struct clk_hw_onecell_data *clk_data;
> +	struct property *prop;
> +	const char *clk_name;
> +	u32 ckgcr = 0;
> +	int index = 0, ret, clk_id;
> +	struct clk_hw *mdf_hw[] = { &clk_cck0.hw, &clk_cck1.hw };
> +	struct clk_cckx_gate *gate;
> +
> +	clk_cck.hw.init = CLK_HW_INIT_PARENTS_DATA("clk_cck", clk_cck_parent_data, &clk_cck_ops, 0);
> +	clk_cck0.hw.init = CLK_HW_INIT_HW(STM32_MDF_CCK0, &clk_cck.hw, &clk_cckx_gate_ops,
> +					  CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);
> +	clk_cck1.hw.init = CLK_HW_INIT_HW(STM32_MDF_CCK1, &clk_cck.hw, &clk_cckx_gate_ops,
> +					  CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

I'd rather we avoided the static data. Sure we may be guaranteed there is only one
instance of this today, but maybe that'll change in future? It's too hard to reason
about whether we are safe it that happens so best to avoid it.

> +
> +	clk_cck.priv = priv;
> +
> +	ret = devm_clk_hw_register(dev, &clk_cck.hw);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to register clk_cck");
> +
> +	clk_data = devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX_CCK), GFP_KERNEL);

devm_kzalloc_flex() IIRC.

> +	if (!clk_data)
> +		return -ENOMEM;
> +
> +	/*
> +	 * Set num to max number of clock. This allows any clocks indice below maximum in
> +	 * of_clk_hw_onecell_get, whatever the actual number of providers.
> +	 */
> +	clk_data->num = STM32_MDF_MAX_CCK;
> +
> +	of_property_for_each_string(node, "clock-output-names", prop, clk_name) {
> +		if (index >= STM32_MDF_MAX_CCK) {
> +			dev_err(dev, "Too many cck providers defined\n");
> +			return -EINVAL;

I'd use dev_err_probe() even for fixed return values just because
it saves needing {}


> +		}
> +
> +		if (!strncmp(clk_name, "cck0", 4)) {
> +			clk_id = 0;
> +		} else if (!strncmp(clk_name, "cck1", 4)) {
> +			clk_id = 1;
> +		} else {
> +			dev_err(dev, "Unexpected cck clock provider name [%s]\n", clk_name);
> +			return -EINVAL;
> +		}
> +
> +		gate = to_clk_cckx_gate(mdf_hw[clk_id]);
> +		gate->map = priv->regmap;
> +
> +		ret = devm_clk_hw_register(dev, mdf_hw[clk_id]);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to register %s clock provider",
> +					     clk_name);
> +
> +		clk_data->hws[clk_id] = mdf_hw[clk_id];
> +
> +		/* Configure the CCKx clock as output */
> +		ckgcr |= clk_id ? MDF_CKG_CCK1DIR : MDF_CKG_CCK0DIR;
> +
> +		index++;
> +	}
> +
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_data);
> +	if (ret) {
> +		dev_err(dev, "Failed to add %s clock provider: %d\n",
> +			clk_name ? clk_name : "", ret);
> +		return ret;
> +	}
> +
> +	/* Configure CKGCR register */

Seems like an overly obvious comment. I'd drop it.

> +	return regmap_update_bits(priv->regmap, MDF_CKGCR_REG,
> +				  MDF_CKG_CCK1DIR | MDF_CKG_CCK0DIR, ckgcr);
> +}


