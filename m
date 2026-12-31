Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1EB606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbPvtuop
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 787F010E719;
	Thu, 31 Dec 2026 20:05:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3965410E6B0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:04:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9394641E96;
 Thu, 31 Dec 2026 20:04:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E431F000C4;
 Thu, 31 Dec 2026 20:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798747493;
 bh=KLj43OvrPNqFfAz/EpIgHBnspRrsqO4cKAvwk1utJH0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=KbPvtuopgQCRo1bepO9ahyI3gJabuLHzPXdLfRjCSl/3yoVinDhHdXE/p4lUgLUqc
 CoCyada0vHP+F6Gc4GaYSAXB31WUUlp3hfMKaaznP5vnK28U0+jmyGzTtlz2m0pcOm
 V+spk8xkITarb6OFcurjt0TVua15Gd+CJ/fhte/VU7fmL/1hvWdWDz8MT8o9+7jVYd
 dAZcDW4SeBJZw2hS65yDd5cDk7TLNS+jgz7hgt8FHJW9YI9WKeTlHZrauP6s0zgGcR
 qFqy8t2HfE0NxDsE11mZ+fZE36s0M6A2iCkhSLlfrA82WMzrDET2WOqpxUN8ZLbGvs
 NFPfYJX54xSWg==
Date: Thu, 31 Dec 2026 20:04:37 +0000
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
Subject: Re: [PATCH v3 11/12] ASoC: stm32: add mdf dai support
Message-ID: <20261231200437.66367411@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-11-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-11-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:16 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> Add driver to handle DAI interface for PDM microphones connected
> to MDF STM32 IP.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> ---
>  drivers/iio/adc/stm32-mdf-adc.c |  16 +-
>  sound/soc/stm/Kconfig           |  15 ++
>  sound/soc/stm/Makefile          |   3 +
>  sound/soc/stm/stm32_amdf.c      | 374 ++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 405 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
> index dcb4ddfb06b1..a496aa1b2762 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c
> @@ -979,15 +979,20 @@ static void stm32_mdf_adc_dma_buffer_done(void *data)
>  	struct iio_dev *indio_dev = data;
>  	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
>  	int available = stm32_mdf_adc_dma_residue(adc);
> +	unsigned int scan_bytes = indio_dev->scan_bytes;

Push this back to where the code is introduced.  Won't harm things there
and reduce churn here.


>  	size_t old_pos;
>  
> +	/* The audio consumer must always start on the first channel of a frame. */
> +	if (adc->dev_data->type == STM32_MDF_AUDIO)
> +		scan_bytes *= stm32_mdf_get_sub_channels_nb(indio_dev);
> +
>  	dev_dbg(&indio_dev->dev, "pos = %d, available = %d\n", adc->bufi, available);
>  	old_pos = adc->bufi;
>  
> -	while (available >= indio_dev->scan_bytes) {
> +	while (available >= scan_bytes) {
>  		s32 *buffer = (s32 *)&adc->rx_buf[adc->bufi];
>  
> -		adc->bufi += indio_dev->scan_bytes;
> +		adc->bufi += scan_bytes;
>  		if (adc->bufi >= adc->buf_sz) {
>  			if (adc->cb)
>  				adc->cb(&adc->rx_buf[old_pos], adc->buf_sz - old_pos, adc->cb_priv);
> @@ -996,7 +1001,7 @@ static void stm32_mdf_adc_dma_buffer_done(void *data)
>  		}
>  		if (adc->dev_data->type == STM32_MDF_IIO)
>  			iio_push_to_buffers(indio_dev, buffer);
> -		available -= indio_dev->scan_bytes;
> +		available -= scan_bytes;
>  	}
>  	if (adc->cb && adc->bufi != old_pos)
>  		adc->cb(&adc->rx_buf[old_pos], adc->bufi - old_pos, adc->cb_priv);
> @@ -1378,6 +1383,11 @@ static int stm32_mdf_set_watermark(struct iio_dev *indio_dev, unsigned int val)
>  		return -EINVAL;
>  
>  	watermark = min(val, MDF_DMA_BUFFER_SIZE / (2 * scan_bytes));
> +	if (adc->dev_data->type == STM32_MDF_AUDIO)
> +		watermark = rounddown(watermark, stm32_mdf_get_sub_channels_nb(indio_dev));
> +	if (!watermark)
> +		return -EINVAL;
> +
>  	adc->buf_sz = 2 * watermark * scan_bytes;
>  
>  	return 0;

> diff --git a/sound/soc/stm/stm32_amdf.c b/sound/soc/stm/stm32_amdf.c
> new file mode 100644
> index 000000000000..4646d904e851
> --- /dev/null
> +++ b/sound/soc/stm/stm32_amdf.c
> @@ -0,0 +1,374 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * STM32 MDF ASoC DAI driver for digital microphone capture
> + *
> + * Copyright (C) 2023, STMicroelectronics.
> + * Author: Olivier Moysan <olivier.moysan@foss.st.com>.
> + */
> +
> +#include <linux/device.h>
> +#include <linux/device-id/of.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/iio/adc/stm32-mdf-adc.h>
> +#include <linux/iio/consumer.h>
> +#include <linux/iio/iio.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/string.h>
> +#include <linux/types.h>
> +
> +#include <sound/pcm.h>
> +#include <sound/soc.h>
> +
> +#define STM32_AMDF_DRV_NAME "stm32-amdf"

I'd put it inline. Only used once and we know where to find it.

> +
> +static void stm32_amdf_shutdown(struct snd_pcm_substream *substream, struct snd_soc_dai *dai)
> +{
> +	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(dai);
> +
> +	mutex_lock(&priv->lock);

guard().

> +	if (priv->iio_active) {
> +		iio_channel_stop_all_cb(priv->iio_cb);
> +		priv->iio_active = false;
> +	}
> +	mutex_unlock(&priv->lock);
> +}
> +
> +static int stm32_amdf_dai_prepare(struct snd_pcm_substream *substream, struct snd_soc_dai *dai)
> +{
> +	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(dai);
> +	int ret;
> +
> +	mutex_lock(&priv->lock);

guard() and early returns on error.


> +	if (priv->iio_active) {
> +		iio_channel_stop_all_cb(priv->iio_cb);
> +		priv->iio_active = false;
> +	}
> +
> +	ret = iio_write_channel_attribute(priv->iio_ch, substream->runtime->rate, 0,
> +					  IIO_CHAN_INFO_SAMP_FREQ);
> +	if (ret < 0) {
> +		dev_err(dai->dev, "%s: Failed to set %d sampling rate\n",
> +			__func__, substream->runtime->rate);
> +		goto out;
> +	}
> +
> +	if (!priv->iio_active) {
> +		ret = iio_channel_start_all_cb(priv->iio_cb);
> +		if (!ret)
> +			priv->iio_active = true;
> +		else
> +			dev_err(dai->dev, "%s: IIO channel start failed (%d)\n", __func__, ret);
> +	}
> +
> +out:
> +	mutex_unlock(&priv->lock);
> +
> +	return ret;
> +}

> +
> +static int stm32_afsdm_pcm_cb(const void *data, size_t size, void *private)
> +{
> +	struct stm32_amdf_priv *priv = private;
> +	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(priv->substream);
> +	u8 *pcm_buff = priv->pcm_buff;
> +	u8 *src_buff = (u8 *)data;

Casting away the const is normally not the best sign. Why?

> +	unsigned int old_pos = READ_ONCE(priv->pos);
> +	unsigned int pos = old_pos;
> +	size_t buff_size = snd_pcm_lib_buffer_bytes(priv->substream);
> +	size_t period_size = snd_pcm_lib_period_bytes(priv->substream);
> +	size_t cur_size, src_size = size;
> +	snd_pcm_format_t format = priv->substream->runtime->format;
> +
> +	if (format == SNDRV_PCM_FORMAT_S16_LE)
> +		src_size >>= 1;
> +	cur_size = src_size;
> +
> +	dev_dbg(rtd->dev, "%s: buff_add :%p, pos = %u, size = %zu\n",
> +		__func__, &pcm_buff[pos], pos, src_size);
> +
> +	if (pos + src_size > buff_size) {
> +		if (format == SNDRV_PCM_FORMAT_S16_LE)
> +			stm32_memcpy_32to16(&pcm_buff[pos], src_buff, buff_size - pos);
> +		else
> +			memcpy(&pcm_buff[pos], src_buff, buff_size - pos);
> +		cur_size -= buff_size - pos;
> +		pos = 0;
> +	}
> +
> +	if (format == SNDRV_PCM_FORMAT_S16_LE)
> +		stm32_memcpy_32to16(&pcm_buff[pos], &src_buff[2 * (src_size - cur_size)], cur_size);
> +	else
> +		memcpy(&pcm_buff[pos], &src_buff[src_size - cur_size], cur_size);
> +
> +	/* Publish the PCM data before advancing the pointer. */
> +	smp_store_release(&priv->pos, (pos + cur_size) % buff_size);
> +
> +	if (old_pos % period_size + src_size >= period_size)
> +		snd_pcm_period_elapsed(priv->substream);
> +
> +	return 0;
> +}
>
> +
> +static int stm32_amdf_dummy_cb(const void *data, void *private)
> +{
> +	/*
> +	 * This dummy callback is requested by iio_channel_get_all_cb() API, but the
> +	 * stm32_mdf_get_buff_cb() API is used instead, to optimize DMA transfers.

I missed that.. Will take a closer look on v4.

> +	 */
> +	return 0;
> +}
> +
> +static void stm32_amdf_cleanup(void *data)
> +{
> +	iio_channel_release_all_cb(data);
> +}

> +static int stm32_amdf_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct stm32_amdf_priv *priv;
> +	unsigned int channels_max;
> +	int ret;
> +
> +	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);

devm_kzalloc_obj()

> +	if (!priv)
> +		return -ENOMEM;
> +
> +	priv->dev = dev;
> +	priv->dai_drv = stm32_amdf_dai;
> +	priv->dai_drv.name = dev_name(dev);
> +	mutex_init(&priv->lock);
devm_mutex_init()
> +
> +	dev_set_drvdata(dev, priv);

Not checked carefully but might not needed with change suggested below.

> +
> +	/* Associate iio channel */
> +	priv->iio_ch = devm_iio_channel_get_all(dev);
> +	if (IS_ERR(priv->iio_ch)) {
> +		dev_err(dev, "Failed to get IIO channels %ld\n", PTR_ERR(priv->iio_ch));
> +		return PTR_ERR(priv->iio_ch);
> +	}
> +
> +	priv->iio_cb = iio_channel_get_all_cb(dev, &stm32_amdf_dummy_cb, NULL);

Add a devm version of this as a precursor patch. Guess it hasn't been useful until now or
everyone is spinning their own.

> +	if (IS_ERR(priv->iio_cb)) {
> +		dev_err(dev, "Failed to get IIO callbacks %ld\n", PTR_ERR(priv->iio_cb));
> +		return PTR_ERR(priv->iio_cb);

return dev_err_probe() for this

> +	}
> +
> +	ret = devm_add_action_or_reset(dev, stm32_amdf_cleanup, priv->iio_cb);
> +	if (ret) {
> +		dev_err(dev, "Unable to add action\n");
> +		return ret;
and this. etc...


> +	}
> +
> +	channels_max = stm32_mdf_get_sub_channels_nb(priv->iio_ch->indio_dev);
> +	priv->dai_drv.capture.channels_min = channels_max;
> +	priv->dai_drv.capture.channels_max = channels_max;
> +
> +	ret = devm_snd_soc_register_component(dev, &stm32_amdf_dai_component, &priv->dai_drv, 1);
> +	if (ret) {
> +		dev_err(dev, "Failed to register %s\n", stm32_amdf_dai_component.name);
> +		return ret;
> +	}
> +
> +	ret = devm_snd_soc_register_component(dev, &stm32_amdf_soc_platform, NULL, 0);
> +	if (ret) {
> +		dev_err(dev, "Failed to register PCM platform\n");
> +		return ret;
> +	}
> +
> +	pm_runtime_enable(dev);

devm_pm_runtime_enable();

> +
> +	return 0;
> +}
> +
> +static void stm32_amdf_remove(struct platform_device *pdev)
> +{
> +	pm_runtime_disable(&pdev->dev);
and drop remove.

> +}
> +
> +static struct platform_driver stm32_amdf_driver = {
> +	.driver = {
> +		   .name = STM32_AMDF_DRV_NAME,
> +		   .of_match_table = stm32_amdf_of_match,
> +		   },
> +	.probe = stm32_amdf_probe,
> +	.remove = stm32_amdf_remove,
> +};
> +module_platform_driver(stm32_amdf_driver);
> +
> +MODULE_DESCRIPTION("stm32 MDF DAI driver");
> +MODULE_AUTHOR("Olivier Moysan <olivier.moysan@foss.st.com>");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("IIO_CONSUMER");
> 

