Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2326B606A68D
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCDwbkKE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9189110E69E;
	Thu, 31 Dec 2026 19:22:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 014E010E69E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 19:22:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 296B560CBA;
 Thu, 31 Dec 2026 19:22:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4031F000CA;
 Thu, 31 Dec 2026 19:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744963;
 bh=hszGNk0H5AAooyxfd+s5CkAJDl0vWqp7EV/hBy6/H7w=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=eCDwbkKEOUuYJmdrLfyl3sZXosHfeOmT0K5laGSZ+OGJs/iB2yvKZ0ASLOSRjJpgV
 V2dWUq9DLvZFKoaUAGed6fuxL773Wqja/xjf9XV1rn97fwzpYLidIrDE2bBbw4zH3m
 W0vEEzC+b6PjxUt4REBQQpFR2cVYaHp1poNKTDGy5b7JCcBsbiMZOPg4AxEYBRAhaS
 NIDupTgch/SLzB+WbmBd6fKhpHuyi47t3VmiU2SI3uZ3LBSE6N4W5L82OoFOspZUN/
 Cf3ubITFdcr9KhjyUQY5SyuBpR3spxiR0XcdY6VvXHLP0pQY1//xVkzqZYw4WIvKki
 hwTJI970QHycQ==
Date: Thu, 31 Dec 2026 19:22:28 +0000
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
Subject: Re: [PATCH v3 06/12] iio: adc: stm32-mdf: configure cic filters and
 sample rates
Message-ID: <20261231192228.044e2df1@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-6-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-6-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:11 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> MDF output sample rates depend on the serial clock and the decimation
> applied by the CIC and reshape filters. Add the calculations needed to
> derive these settings from a requested sampling frequency.
> 
> Compute CIC gain and data scaling for the selected filter order and
> decimation to maximize output signal dynamic.
> 
> Check serial and processing clock constraints, and configure the CCK
> rate when needed.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> ---
>  drivers/iio/adc/stm32-mdf-adc.c  | 359 ++++++++++++++++++++++++++++++++++++++-
>  drivers/iio/adc/stm32-mdf-core.c |  17 ++
>  drivers/iio/adc/stm32-mdf.h      |   3 +-
>  3 files changed, 372 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
> index e906bf727257..f4435856de1a 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c
> @@ -21,6 +21,7 @@
>  #include <linux/iio/sysfs.h>
>  #include <linux/iio/trigger_consumer.h>
>  #include <linux/iio/triggered_buffer.h>
> +#include <linux/int_log.h>
>  #include <linux/interrupt.h>
>  #include <linux/jiffies.h>
>  #include <linux/module.h>
> @@ -39,6 +40,7 @@
>  #define STM32_MDF_DATA_RES 24
>  #define STM32_MDF_HPF_BYPASS -1
>  #define STM32_MDF_TIMEOUT_MS msecs_to_jiffies(100)
> +#define MDF_RSFLT_DECIM_RATIO 4
>  /*
>   * Choose a default sampling ratio supported for all filter orders with RSFLT active. 32 is the
>   * maximum decimation ratio for filter order 5, with RSFLT active.
> @@ -149,11 +151,6 @@ struct stm32_mdf_scales {
>  	int gain_lin;
>  };
>  
> -struct stm32_mdf_log10 {
> -	unsigned int raw;
> -	unsigned int log;
> -};

You only just introduced this... Clean it up back there not here.

> -
>  enum stm32_mdf_converter_type {
>  	STM32_MDF_AUDIO,
>  	STM32_MDF_IIO,
> @@ -194,6 +191,55 @@ static const unsigned int stm32_mdf_hpf_cutoff_ratio[] = {
>   * where N is filter order and D the CIC decimation factor.
>   * Following table gives the maximum decimation ratio for filter order [0..5].
>   */
> +static const unsigned int stm32_mdf_cic_max_decim_sitf[] = {
> +512, 512, 512, 322, 76, 32
> +};
> +
> +/* Gain (dB) x 10 according to scale value in hex */
> +static const struct stm32_mdf_scales stm32_mdf_scale_table[] = {
> +	{0x20, -482, -2558},
	{ 0x20, -482, -2558 },

I decided on this style for IIO a while ago. No particular reason but
consistency is good so please use that.

> +	{0x21, -446, -1706},
...

> +static int stm32_mdf_adc_check_clock_config(struct stm32_mdf_adc *adc, unsigned long sck_freq,
> +					    unsigned int decim_cic)
> +{
> +	unsigned long fproc;
> +	int error = 0, ret;

Generally prefer not mixing declarations with initilization on a line with those
without. It isn't easy to read.

> +
> +	ret = stm32_mdf_core_get_fproc(adc->mdf, &fproc);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Mode SPI:    check Fproc >= 4 * Fsck
> +	 * Mode LF SPI: check Fproc >= 2 * Fsck
> +	 */
> +	if ((adc->sitf->mode == STM32_MDF_MODE_SPI && fproc < 4ULL * sck_freq) ||
> +	    (adc->sitf->mode == STM32_MDF_MODE_LF_SPI && fproc < 2ULL * sck_freq)) {
> +		dev_dbg(adc->dev, "Wrong Fproc/Fsck ratio [%lu/%lu]. SITF mode [%u]\n", fproc,
> +			sck_freq, adc->sitf->mode);
> +		error |= STM32_MDF_ERR_MODE_RATIO;
> +	}
> +
> +	/* RSFLT enabled: check Fproc > 24 * Fsck / (MCICD+1) */
> +	if (!adc->rsflt_bypass && (u64)fproc * decim_cic <= 24ULL * sck_freq)
> +		error |= STM32_MDF_ERR_DECIM_RATIO;
> +
> +	return error;
> +}
> +
> +static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_dev)

Flow in here is a little complex. Perhaps some docs for what the function
does and what the restore path is about?

> +{
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	struct device *dev = &indio_dev->dev;
> +	unsigned long decim_ratio;
> +	unsigned long delta, delta_ppm, sck_freq, sample_freq;
> +	unsigned long cck_expected_freq = stm32_mdf_core_get_cck(adc->mdf);
> +	bool restored = false;
> +	u64 nbdis;
> +	int decim_cic, ret;
Where no other strong reason, use reverse xmas tree just to have some
order to put things in.

> +
> +retry:
> +	sck_freq = clk_get_rate(adc->sitf->sck);
> +	if (!sck_freq) {
> +		dev_err(dev, "Unexpected serial clock frequency: 0Hz\n");
> +		ret = -EINVAL;
> +		goto err;

		return -EINVAL;

> +	}
> +
> +	/* A changed CCK can make an otherwise valid sample rate unusable. */
> +	if (cck_expected_freq && sck_freq != cck_expected_freq) {
> +		dev_dbg(dev, "Wrong sck_freq [%lu]Hz. Expected [%lu]Hz.\n",
> +			sck_freq, cck_expected_freq);
> +		ret = STM32_MDF_ERR_SCK_FREQ;
> +		goto restore_cck;
> +	}
> +
> +	/*
> +	 * In analog use cases, the sampling frequency may not be already set in IIO sysfs.
> +	 * (In audio use cases, the sampling frequency is always provided on stream startup)
> +	 * If requested sampling frequency is 0, set a default frequency. The default frequency is
> +	 * computed from the default decimation ratio. This ensures that a filter configuration can
> +	 * be found whatever the selected filter order. (Most constrained case is order 5)

Please keep comments wrapped to 80 chars unless need to go longer for readability.

> +	 */
> +	sample_freq = adc->requested_sample_freq;
> +	if (!sample_freq)
> +		sample_freq = sck_freq / MDF_DEFAULT_DECIM_RATIO;
> +
> +	if (!sample_freq || sample_freq > sck_freq) {
> +		dev_err(dev, "Invalid sample frequency %lu Hz for serial clock %lu Hz\n",
> +			sample_freq, sck_freq);
> +		return -EINVAL;
> +	}
> +
> +	decim_ratio = DIV_ROUND_CLOSEST(sck_freq, sample_freq);
> +	if (decim_ratio > UINT_MAX)
> +		return -EINVAL;
> +
> +	decim_cic = stm32_mdf_adc_get_cic_decim(adc, decim_ratio);
> +	if (decim_cic < 0)
> +		return decim_cic;
> +
> +	ret = stm32_mdf_adc_check_clock_config(adc, sck_freq, decim_cic);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (ret)
> +		goto restore_cck;
> +
> +	delta = abs(sck_freq - (decim_ratio * sample_freq));
> +	delta_ppm = (1000000 * delta) / sck_freq;
> +	if (delta_ppm > 1000)
> +		dev_warn(dev, "Sample rate deviation [%lu] ppm: [%lu] vs [%lu] Hz\n", delta_ppm,
> +			 sck_freq / decim_ratio, sample_freq);
> +	else if (delta)
> +		dev_dbg(dev, "Sample rate deviation [%lu] ppm: [%lu] vs [%lu] Hz\n", delta_ppm,
> +			sck_freq / decim_ratio, sample_freq);
> +
> +	/*
> +	 * Convert settling time into a minimum number of output sample to discard before releasing
> +	 * the data. This allows to drop the samples affected by the impulse response of the filter
> +	 * and wait for stable data.
> +	 */
> +	nbdis = DIV_ROUND_UP_ULL((u64)adc->stu * sample_freq, 1000000);
> +	if (nbdis > MDF_DFLTCR_NBDIS_MAX) {
> +		dev_warn(dev, "NBDIS [%llu] too large. Force to [%lu]\n",
> +			 nbdis, MDF_DFLTCR_NBDIS_MAX);
> +		adc->nbdis = MDF_DFLTCR_NBDIS_MAX;
> +	} else {
> +		adc->nbdis = nbdis;
> +		dev_dbg(dev, "Settling time [%u] us. NBDIS set to [%u] samples\n", adc->stu,
> +			adc->nbdis);
> +	}
> +
> +	ret = stm32_mdf_adc_set_filters_config(indio_dev, decim_cic);
> +	if (ret < 0)
> +		goto err;
> +
> +	adc->sample_freq = DIV_ROUND_CLOSEST(sck_freq, decim_ratio);
> +	adc->decim_ratio = decim_ratio;
> +
> +	return 0;
> +
> +restore_cck:
> +	if (restored) {
> +		dev_err(dev, "Wrong clock configuration after recovery [0x%x]\n", ret);
> +		return -EINVAL;
> +	}
> +
> +	ret = stm32_mdf_core_restore_cck(adc->mdf);
> +	if (!ret) {
> +		restored = true;
> +		goto retry;
> +	}
> +
> +err:
Direct return on error preferred to goto err.

> +	return ret;
> +}

> diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
> index 7371e4227875..511f258bca0d 100644
> --- a/drivers/iio/adc/stm32-mdf.h
> +++ b/drivers/iio/adc/stm32-mdf.h
> @@ -225,7 +225,6 @@ struct stm32_mdf_sitf {
>   * @sitf_list: pointer to serial interfaces list
>   * @filter_list: pointer to filter interfaces list
>   * @kclk: kernel clock shared by the core and its children
> - * @fproc: processing clock frequency
>   * @nbf: total number of digital filters
>   * @nb_interleave: number of interleaved filters
>   */
> @@ -233,7 +232,6 @@ struct stm32_mdf {
>  	struct list_head sitf_list;
>  	struct list_head filter_list;
>  	struct clk *kclk;
> -	unsigned long fproc;

Seems it was never used given you don't drop references to it.
If so drop never introduce it!

>  	unsigned int nbf;
>  	unsigned int nb_interleave;
>  };
> @@ -268,6 +266,7 @@ int stm32_mdf_core_restore_cck(struct stm32_mdf *mdf);
>  int stm32_mdf_core_lock_kclk_rate(struct stm32_mdf *mdf);
>  void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf);
>  unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf);
> +int stm32_mdf_core_get_fproc(struct stm32_mdf *mdf, unsigned long *fproc);
>  
>  int stm32_mdf_sitf_init(struct device *dev, struct stm32_mdf *mdf);
>  int stm32_mdf_sitf_start(struct stm32_mdf_sitf *sitf);
> 

