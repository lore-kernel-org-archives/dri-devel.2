Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE33606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKXCO4Gz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7702610E2F4;
	Thu, 31 Dec 2026 19:42:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87A4B10E6B7
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 19:42:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EA85436BD;
 Thu, 31 Dec 2026 19:42:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D261F000C4;
 Thu, 31 Dec 2026 19:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798746121;
 bh=xkCwbvWIHRSQkDoQUIaeBxQzA2h8hhkgNnDsNjezmg0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=nKXCO4GzAG3+EeNdcIpmV/VJXVARAicvjoFmpDal6mbyDgpvrLnGGCebvEQRPAdtD
 p+0JKxTzPp0JLDni/XBO0Gsgz4Sh9CugnlOtAuyxAOrKA26/az/8VXqu+7vcX2ag1C
 hQFHXzdVCzGvKuygCfsiw2tsY1AOg5TzimElaVxvVkNv3lifJoixaYdAYFDDqDv6DP
 RYQbHiqntbUemouqMBnexnHIGJZLrDE1J/yLyynBqu0QNr9Yg2LG4hDBWTxNBq4t5K
 IRcBRc84ZgwFiNEl5AA4BCGzq1Zr+SWY0wawMrT9YnTBz5EU3fnGq1qwHwKTCJECAC
 +egW+Ae0G9ABw==
Date: Thu, 31 Dec 2026 19:41:45 +0000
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
Subject: Re: [PATCH v3 07/12] iio: adc: stm32-mdf: add direct iio conversion
 support
Message-ID: <20261231194145.394c6356@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-7-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-7-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:12 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> Add single-conversion acquisition and the IIO accessors for raw samples,
> scale, offset, sampling frequency and channel labels. Obtain analog scale
> and offset information from the associated IIO backend.
> 
> Coordinate the MDF core, serial interface and digital filters when starting
> and stopping conversions.
> 
> Initialize channel and analog IIO backends.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
There is a bit too much churn due to rewriting stuff from earlier in the series.
See how much you can reduce that for the next version.

A 4000+ line series is a huge commitment for anyone to review in detail
so be as nice to reviewers as possible.  I'd also encourage you to help
out with other IIO reviews when time allows as that will help encourage
others to look at your code.

Thanks

Jonathan

> ---
>  drivers/iio/adc/stm32-mdf-adc.c | 749 +++++++++++++++++++++++++++++++++++++---
>  1 file changed, 694 insertions(+), 55 deletions(-)
> 
> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
> index f4435856de1a..75da6742e705 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

> +
> +static bool stm32_mdf_adc_is_sync_master(struct device *dev)
> +{
> +	device_for_each_child_node_scoped(dev->parent, child) {
> +		struct fwnode_handle *ref;
> +		bool match;
> +
> +		ref = fwnode_find_reference(child, "st,sync", 0);

Use a __free for this.

> +		if (IS_ERR(ref))
> +			continue;
> +
> +		match = ref == dev_fwnode(dev);
> +		fwnode_handle_put(ref);
> +		if (match)
> +			return true;
> +	}
> +
> +	return false;
> +}

>  
>  static int stm32_mdf_adc_apply_filters_config(struct stm32_mdf_adc *adc, unsigned int scale)
> @@ -338,19 +454,17 @@ static int stm32_mdf_adc_apply_filters_config(struct stm32_mdf_adc *adc, unsigne
>  	/* Apply conf from filter0 to interleaved filters if any */
>  	if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave) {
>  		list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
> -			if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc_inter)) {
If this was needed before and isn't any more, then do it as
			if (!MDF_IS...)
				continue;

and reduced the churn here.

> -				adc_inter->datsrc = adc->datsrc;
> -				adc_inter->cicmode = adc->cicmode;
> -				adc_inter->decim_cic = adc->decim_cic;
> -				adc_inter->nbdis = adc->nbdis;
> -				adc_inter->hpf_cutoff = adc->hpf_cutoff;
> -				adc_inter->rsflt_bypass = adc->rsflt_bypass;
> -
> -				ret = stm32_mdf_adc_apply_filters_config(adc_inter, scale);
> -				if (ret)
> -					return ret;
> -				cnt++;
> -			}
> +			adc_inter->datsrc = adc->datsrc;
> +			adc_inter->cicmode = adc->cicmode;
> +			adc_inter->decim_cic = adc->decim_cic;
> +			adc_inter->nbdis = adc->nbdis;
> +			adc_inter->hpf_cutoff = adc->hpf_cutoff;
> +			adc_inter->rsflt_bypass = adc->rsflt_bypass;
> +
> +			ret = stm32_mdf_adc_apply_filters_config(adc_inter, scale);
> +			if (ret)
> +				return ret;
> +			cnt++;
>  		}
>  		if (cnt != adc->mdf->nb_interleave - 1) {
>  			dev_err(adc->dev, "Interleaved filter number [%d] / expected [%d]\n", cnt,

> +
> +static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_spec *channels)
> +{
> +	struct fwnode_handle *child;
> +	int chan_idx = 0, ret;
> +
> +	device_for_each_child_node(indio_dev->dev.parent, child) {
> +		/* Skip the child nodes with a compatible. (e.g. DAI node for audio) */
> +		if (fwnode_property_present(child, "compatible"))
> +			continue;
> +
> +		ret = stm32_mdf_adc_chan_init_one(indio_dev, child, &channels[chan_idx], chan_idx);
> +		if (ret < 0) {
> +			fwnode_handle_put(child);
Use  device_for_each_child_node_scoped.

> +			return dev_err_probe(indio_dev->dev.parent, ret,
> +					     "Channels [%d] init failed\n", chan_idx);
> +		}
> +
> +		chan_idx++;
> +	}
> +
> +	return chan_idx;
> +}

> +static int stm32_mdf_adc_write_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
> +				   int val, int val2, long mask)
> +{
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	unsigned long old_rate;
> +	int ret = 0;
> +
> +	if (mask != IIO_CHAN_INFO_SAMP_FREQ || val <= 0 || val2)
> +		return -EINVAL;
> +
> +	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +	if (IIO_DEV_ACQUIRE_FAILED(claim))
> +		return -EBUSY;
> +
> +	old_rate = adc->requested_sample_freq;
> +	/* Set requested_sample_freq right now, as used by mdf_adc_set_samp_freq() */

Could you just pass it in as an additional parameter and avoid the whole value
being updated before it necessarily gets written? Will probably simplify the
code here.


> +	adc->requested_sample_freq = val;
> +
> +	if (adc->dev_data->type == STM32_MDF_IIO) {
> +		ret = stm32_mdf_core_lock_kclk_rate(adc->mdf);

If this pattern ends up turning up a lot, might be worth wrapping it up
in an ACQUIRE()

> +		if (!ret) {
> +			ret = mdf_adc_set_samp_freq(indio_dev);
> +			stm32_mdf_core_unlock_kclk_rate(adc->mdf);
> +		}
> +	}
> +
> +	if (ret)
> +		adc->requested_sample_freq = old_rate;
> +
> +	return ret;
> +}
> +
> +static int stm32_mdf_adc_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
> +				  int *val, int *val2, long mask)
> +{
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int idx = chan->scan_index;
> +	int max = BIT(STM32_MDF_DATA_RES - 1) - 1;
> +	int dflt_max = READ_ONCE(adc->dflt_max);
> +	int scale, offset;
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW: {
> +		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +		if (IIO_DEV_ACQUIRE_FAILED(claim))
> +			return -EBUSY;
> +
> +		if (adc->channels[idx].backend) {
> +			ret = iio_backend_enable(adc->channels[idx].backend);
> +			if (ret)
> +				return ret;
> +		}
> +
> +		ret = stm32_mdf_adc_single_conv(indio_dev, chan, val);
> +
> +		if (adc->channels[idx].backend)
> +			iio_backend_disable(adc->channels[idx].backend);
> +
> +		return ret ? ret : IIO_VAL_INT;
Either
		if (ret)
			return ret;

		return IIO_VAL_INT;
or
		return ret ?: IIO_VAL_INT;

> +	}
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		*val = READ_ONCE(adc->sample_freq);
> +		if (!*val)
> +			return -EAGAIN;
> +
> +		return IIO_VAL_INT;
> +
> +	case IIO_CHAN_INFO_SCALE:
> +		/*
> +		 * Vconv = (raw + offset) * scale.
> +		 * (For direct reads, raw value already includes the right shift).
> +		 * scale = Vref * k / 2^res (denominator is managed through FRACTIONAL_LOG2 type)
> +		 * k correspond to the ratio between max resolution and actual filter maximum
> +		 * k = max / dflt_max
> +		 * max = 2^(res - 1) - 1
> +		 * max_dflt = D^N * gain_lin * gain_rsflt
> +		 * scale = Vref * max / dflt_max
> +		 */
> +		if (adc->channels[idx].backend) {
> +			if (!dflt_max)
> +				return -EAGAIN;
> +
> +			ret = iio_backend_read_scale(adc->channels[idx].backend, chan, &scale,
> +						     NULL);
> +			if (ret < 0)
> +				return ret;
> +
> +			*val = div_u64((u64)scale * max, dflt_max);
> +
> +			*val2 = chan->scan_type.realbits;
> +			if (chan->differential)
> +				*val *= 2;
> +		} else {
> +			return -EPERM;
Even with the comment above, I don't understand this.  If backend isn't there
and we can't provide a scale, then don't expose the interface. 
If you aren't exposing it, add a note here  /* Unreachable */
or similar.

> +		}
> +
> +		return IIO_VAL_FRACTIONAL_LOG2;
> +
> +	case IIO_CHAN_INFO_OFFSET:
> +		if (adc->channels[idx].backend) {
> +			if (!chan->differential && !dflt_max)
> +				return -EAGAIN;
> +
> +			ret = iio_backend_read_offset(adc->channels[idx].backend, chan, &offset,
> +						      NULL);
> +			if (ret < 0)
> +				return ret;
> +
> +			*val = offset;
> +			if (!chan->differential)
> +				*val += dflt_max;
> +		} else {
> +			return -EPERM;
> +		}
> +
> +		return IIO_VAL_INT;
> +	}
> +
> +	return -EINVAL;
> +}

> +
> +static int stm32_mdf_adc_init(struct device *dev, struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	struct iio_chan_spec *ch = NULL;
> +	struct fwnode_handle *child;
> +	unsigned int num_ch = 0;
> +	int ret;
> +
> +	device_for_each_child_node(dev, child) {
> +		if (!fwnode_property_present(child, "compatible"))
> +			num_ch++;
> +	}
> +
> +	if (num_ch) {

How is a zero channel device useful?  Why not just fail the probe?


> +		/* Filter0 may have several channels in interleaved mode */
> +		if (num_ch > 1) {
> +			if (!MDF_IS_FILTER0(adc)) {
> +				dev_err(dev, "Too many channels for filter [%d]\n", adc->fl_id);
> +				return -EINVAL;
> +			} else if (num_ch != adc->mdf->nb_interleave) {
> +				dev_err(dev, "Unexpected channels number for filter0: [%d]\n",
> +					num_ch);
> +				return -EINVAL;
> +			}
> +		}
> +
> +		ch = devm_kcalloc(dev, num_ch, sizeof(*ch), GFP_KERNEL);

devm_kzalloc_obj();

> +		if (!ch)
> +			return -ENOMEM;
> +
> +		adc->channels = devm_kcalloc(dev, num_ch, sizeof(*adc->channels), GFP_KERNEL);

devm_kzalloc_objs()

> +		if (!adc->channels)
> +			return -ENOMEM;
> +
> +		ret = stm32_mdf_adc_chan_init(indio_dev, ch);
> +		if (ret < 0)
> +			return dev_err_probe(dev, ret, "Channels init failed\n");
> +		num_ch = ret;
> +	}
> +
> +	indio_dev->num_channels = num_ch;
> +	indio_dev->channels = ch;
> +
> +	init_completion(&adc->completion);
> +
> +	return 0;
> +}
> +static const struct of_device_id stm32_mdf_adc_match[] = {
> +	{
> +		.compatible = "st,stm32mp25-mdf-adc",
> +		.data = &stm32h7_mdf_adc_data,
> +	},
> +	{}

	{ }

> +};
> +MODULE_DEVICE_TABLE(of, stm32_mdf_adc_match);
> +
>  static int stm32_mdf_get_sitf(struct device *dev, struct stm32_mdf_adc *adc,
>  			      struct fwnode_handle *sitf_node)
>  {
> @@ -697,9 +1316,7 @@ static int stm32_mdf_get_filters_config(struct device *dev, struct stm32_mdf_adc
>  
>  static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_adc *adc)
>  {
> -	struct stm32_mdf_adc *adcm;
>  	struct fwnode_handle *sitf_node;
> -	struct fwnode_handle *filt_node;
>  	struct fwnode_reference_args args;
>  	int ret, stream, buf_size = 1;
>  	u32 idx, bsmx, val;
> @@ -720,24 +1337,12 @@ static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_a
>  		dev_err(dev, "Wrong filter index [%d]\n", adc->fl_id);
>  		return -EINVAL;
>  	}
> -	adc->node = dev_fwnode(dev);
> -
> -	if (device_property_present(dev, "st,sync")) {
> -		filt_node = fwnode_find_reference(dev_fwnode(dev), "st,sync", 0);
> -		if (IS_ERR(filt_node)) {
> -			dev_err(dev, "Failed to get filter sync handle %ld\n", PTR_ERR(filt_node));
> -			return PTR_ERR(filt_node);
> -		}
> -		adc->synced = true;
>  
> -		adcm = stm32_mdf_get_filter_by_handle(adc->mdf, filt_node);
> -		fwnode_handle_put(filt_node);
> -		if (!adcm)
> -			return dev_err_probe(dev, -EPROBE_DEFER, "Failed to get filter synchro\n");
> +	adc->synced = device_property_present(dev, "st,sync");
>  
> -		/* The Synchronized master filter is the TRGO trigger source */
> -		adcm->trgo = true;
> -	}
> +	/* The Synchronized master filter is the TRGO trigger source */
> +	if (stm32_mdf_adc_is_sync_master(dev))
> +		adc->trgo = true;
I'm not liking seeing signficant refactors of code that was only added in this series.

Have another go at pushing stuff back to the earlier patches to minimise churn.
You may end up with pointless look abstractions. If they are really weird put some
comments in that you remove later. /* TODO, make this work... */ or similar.

>  
>  	if (device_property_present(dev, "st,delay")) {
>  		ret = device_property_read_u32(dev, "st,delay", &val);
> @@ -801,25 +1406,21 @@ static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_a
>  	adc->datsrc = STM32_MDF_DATSRC_BSMX;
>  
>  	/* Configure BSMXCR */
> -	ret = regmap_update_bits(adc->regmap, MDF_BSMXCR_REG, MDF_BSMXCR_BSSEL_MASK,
> -				 FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx));
> -	if (ret)
> -		return ret;
> -
> -	list_add(&adc->entry, &adc->mdf->filter_list);
> -
> -	return 0;
> +	return regmap_update_bits(adc->regmap, MDF_BSMXCR_REG, MDF_BSMXCR_BSSEL_MASK,
> +				  FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx));
>  }

