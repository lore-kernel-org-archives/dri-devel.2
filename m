Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35056606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz3j58dT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99B1E112175;
	Tue, 15 Dec 2026 18:06:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88FFD112181
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:06:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 432D243097;
 Tue, 15 Dec 2026 18:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C951F01564;
 Tue, 15 Dec 2026 18:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357967;
 bh=+p4rBnIWVKAiIc5G/FW01eVdJzwSuru/MShGegIDFQA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fz3j58dTiP+0Wyoqa09zz87QMBOcsp9qctrYhobKPh6a/W14Z4wcToXh1F7HEXmxz
 GoUQhlsEYSFc+ZVspmVEeq2rg/2HdF/06jG2k1ahlNAhi+/NZR57B5IpEL1Dmwoq4R
 0Y7ehv2JnGc1d8WNOytQvK1RPh8ia818C4Uh7fVA4eFvTvCH4E/RnMewyVpeUXq34U
 SSymeiOj+0/oUbV+6MEinEqxZ3VU3zti0lPxJh3LreURIrmkohUyuJ54uVqGoaKaOO
 6u5+9GwY8JMS/4AThmbQ505W0zdTNlCeTlBdlg9idTz0q9DE6izEpxCWhUS4DIHafO
 Ur+/JU+rZwhzQ==
Message-ID: <sashiko-outbox-271206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/12] iio: adc: stm32-mdf: add dmic audio filter
 support
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:06:06 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] iio: adc: stm32-mdf: UAF of channels allocated on
  indio_dev->dev
- [High] iio: adc: stm32-mdf: data race on adc->cb and cb_priv with DMA
  callback
- [High] iio: adc: stm32-mdf: secondary interleaved SITFs and clocks
  never enabled
- [High] iio: adc: stm32-mdf: MMIO and rate setup run before runtime PM
  resume
- [Medium] iio: adc: stm32-mdf: write_raw() skips rate check for
  STM32_MDF_AUDIO
- [Medium] iio: adc: stm32-mdf: missing bounds check on st,cic-mode DT
  property
- [Low] iio: adc: stm32-mdf: undocumented sub_channels_nb sysfs ABI
  duplicates export
--

commit ad796ff1cc411717c7561b3a10da0ec536590058
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add dmic audio filter support

This commit adds digital microphone audio filter support to the STM32 MDF
ADC driver, introducing an audio device type, DMA buffer callback
registration helpers, and child DAI platform device population.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> index 5add4ae8edf23..dcb4ddfb06b1d 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> @@ -1156,6 +1168,42 @@ static const struct iio_buffer_setup_ops stm32_mdf=
_buffer_setup_ops =3D {
>  	.predisable =3D &stm32_mdf_adc_predisable,
>  };
> =20
> +/**
> + * stm32_mdf_get_sub_channels_nb() - Get the number of MDF sub-channels
> + * @indio_dev: MDF IIO device
> + *
> + * Return: Number of interleaved filters for filter 0 in interleaved mod=
e, otherwise 1.
> + */
> +unsigned int stm32_mdf_get_sub_channels_nb(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +
> +	if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave)
> +		return adc->mdf->nb_interleave;
> +
> +	return 1;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_get_sub_channels_nb, "stm32_amdf");
> +
> +static ssize_t stm32_mdf_adc_audio_get_channels(struct iio_dev *indio_de=
v, uintptr_t priv,
> +						const struct iio_chan_spec *chan, char *buf)
> +{
> +	return sysfs_emit(buf, "%u\n", stm32_mdf_get_sub_channels_nb(indio_dev)=
);
> +}
> +
> +/*
> + * IIO channel extended info used by the audio device IIO channel consum=
er.
> + * sub_channels_nb: provides the number of audio channels associated to =
the IIO channel.
> + */
> +static const struct iio_chan_spec_ext_info stm32_mdf_adc_audio_ext_info[=
] =3D {
> +	{
> +		.name =3D "sub_channels_nb",
> +		.shared =3D IIO_SHARED_BY_TYPE,
> +		.read =3D stm32_mdf_adc_audio_get_channels,
> +	},
> +	{},
> +};

[Severity: Low]
Does stm32_mdf_adc_audio_ext_info need to expose in_voltage_sub_channels_nb
to userspace when stm32_mdf_get_sub_channels_nb() is already exported
directly to stm32_amdf?

The comment states that sub_channels_nb is used by the audio device IIO
channel consumer, but the audio DAI driver calls
stm32_mdf_get_sub_channels_nb() directly and never reads the sysfs
attribute.  Keeping this ext_info entry publishes an undocumented custom
userspace ABI with no corresponding entry under Documentation/ABI/testing/.

[ ... ]

> @@ -1516,6 +1577,13 @@ static int stm32_mdf_adc_read_label(struct iio_dev=
 *indio_dev, const struct iio_
>  	return sysfs_emit(label, "%s\n", name);
>  }
> =20
> +static const struct iio_info stm32_mdf_info_audio =3D {
> +	.hwfifo_set_watermark =3D stm32_mdf_set_watermark,
> +	.write_raw =3D stm32_mdf_adc_write_raw,
> +	.read_raw =3D stm32_mdf_adc_read_raw,
> +	.read_label =3D stm32_mdf_adc_read_label,
> +};

[Severity: Medium]
Does wiring stm32_mdf_adc_write_raw() into stm32_mdf_info_audio let invalid
sampling_frequency writes succeed silently on STM32_MDF_AUDIO devices?

drivers/iio/adc/stm32-mdf-adc.c:stm32_mdf_adc_write_raw() {
    ...
	adc->requested_sample_freq =3D val;

	if (adc->dev_data->type =3D=3D STM32_MDF_IIO) {
		ret =3D stm32_mdf_core_lock_kclk_rate(adc->mdf);
		if (!ret) {
			ret =3D mdf_adc_set_samp_freq(indio_dev);
			stm32_mdf_core_unlock_kclk_rate(adc->mdf);
		}
	}
    ...
}

For STM32_MDF_AUDIO, mdf_adc_set_samp_freq() is skipped, so any positive
rate returns 0 without validating clock dividers or updating
adc->sample_freq.  Reading sampling_frequency via stm32_mdf_adc_read_raw()
then returns -EAGAIN before the first capture or a stale rate afterward,
and if mdf_adc_set_samp_freq() later fails during stm32_mdf_adc_postenable(=
),
adc->requested_sample_freq is not rolled back.

[ ... ]

> @@ -1579,6 +1647,42 @@ static irqreturn_t stm32_mdf_irq(int irq, void *ar=
g)
>  	return IRQ_HANDLED;
>  }
> =20
> +static int stm32_mdf_audio_init(struct device *dev, struct iio_dev *indi=
o_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +	struct iio_chan_spec *ch;
> +	int ret;
> +
> +	/* Secondary filters feed filter 0 and expose no IIO channel. */
> +	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
> +		return 0;
> +
> +	ch =3D devm_kzalloc(&indio_dev->dev, sizeof(*ch), GFP_KERNEL);
> +	if (!ch)
> +		return -ENOMEM;
> +
> +	adc->channels =3D devm_kzalloc(&indio_dev->dev, sizeof(*adc->channels),=
 GFP_KERNEL);
> +	if (!adc->channels)
> +		return -ENOMEM;

[Severity: High]
Can allocating ch and adc->channels on &indio_dev->dev cause a
use-after-free during iio_device_unregister()?

iio_device_unregister() calls cdev_device_del(), which invokes
device_del(&indio_dev->dev) -> devres_release_all() and frees both
allocations before iio_disable_all_buffers() runs stm32_mdf_adc_predisable()
and before indio_dev->info is cleared.  Unbinding the driver while an audio
capture buffer is active will dereference freed adc->channels[i].backend in
stm32_mdf_adc_predisable().  Allocating both on dev instead of
&indio_dev->dev, matching stm32_mdf_adc_init(), keeps them live until after
iio_device_unregister() returns.

> +	ret =3D stm32_mdf_adc_chan_init(indio_dev, ch, 1);
> +	if (ret < 0)
> +		return ret;
> +
> +	indio_dev->num_channels =3D 1;
> +	indio_dev->channels =3D ch;
> +
> +	ret =3D stm32_mdf_dma_request(dev, indio_dev);

[Severity: High]
In stm32_mdf_adc_start_mdf() (invoked via stm32_mdf_buffer_setup_ops), do
MMIO accesses and sample rate setup run before runtime PM is resumed?

drivers/iio/adc/stm32-mdf-adc.c:stm32_mdf_adc_start_mdf() {
    ...
	ret =3D clk_prepare_enable(adc->sitf->sck);
	...
	ret =3D mdf_adc_set_samp_freq(indio_dev);
	if (ret < 0)
		goto err;

	ret =3D stm32_mdf_core_start_mdf(adc->mdf);
    ...
}

stm32_mdf_core_start_mdf() is where pm_runtime_resume_and_get() and
clk_rate_exclusive_get() are called.  Because STM32_MDF_AUDIO defers
mdf_adc_set_samp_freq() until buffer enable, starting capture after the MDF
core has runtime-suspended writes MDF_CKGCR_REG and filter registers while
the power domain is off and computes dividers without locking kclk.  Calling
stm32_mdf_core_start_mdf() first would ensure the power domain is active and
kclk is rate-locked before hardware access.

[Severity: High]
In interleaved mode across multiple serial interfaces, are the secondary
filters' SITFs and serial clocks ever enabled?

Each SITF carries at most two bitstreams, so configurations with 3 to 8
interleaved filters (or 2 filters on separate SITFs) bind secondary filters
to different SITFs than filter 0.  While stm32_mdf_adc_start_filter()
iterates adc->mdf->filter_list to start secondary filters,
stm32_mdf_adc_start_mdf() only calls clk_prepare_enable(adc->sitf->sck) and
stm32_mdf_adc_start_conv() only calls stm32_mdf_sitf_start(adc->sitf) for
filter 0 (and symmetrically on stop).  Any SITF used only by secondary
filters stays disabled in hardware, starving those filters of bitstream
input.

[ ... ]

> +int stm32_mdf_get_buff_cb(struct iio_dev *iio_dev,
> +			  int (*cb)(const void *data, size_t size, void *private), void *priv=
ate)
> +{
> +	struct stm32_mdf_adc *adc;
> +
> +	if (!iio_dev)
> +		return -EINVAL;
> +	adc =3D iio_priv(iio_dev);
> +
> +	if (!adc)
> +		return -EINVAL;
> +
> +	adc->cb =3D cb;
> +	adc->cb_priv =3D private;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_get_buff_cb, "stm32_amdf");
> +
> +/**
> + * stm32_mdf_release_buff_cb() - Unregister the buffer callback
> + *
> + * @iio_dev: Handle to IIO device.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int stm32_mdf_release_buff_cb(struct iio_dev *iio_dev)
> +{
> +	struct stm32_mdf_adc *adc;
> +
> +	if (!iio_dev)
> +		return -EINVAL;
> +	adc =3D iio_priv(iio_dev);
> +
> +	if (!adc)
> +		return -EINVAL;
> +
> +	adc->cb =3D NULL;
> +	adc->cb_priv =3D NULL;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_release_buff_cb, "stm32_amdf");

[Severity: High]
Can stm32_mdf_get_buff_cb() and stm32_mdf_release_buff_cb() race with
stm32_mdf_adc_dma_buffer_done() on adc->cb and adc->cb_priv?

Cyclic DMA is already active when the audio consumer calls these helpers
from PCM trigger START and STOP.  stm32_mdf_get_buff_cb() writes adc->cb
before adc->cb_priv without locking or memory barriers, while
stm32_mdf_adc_dma_buffer_done() reads both without locking:

CPU0 (PCM trigger)                CPU1 (DMA completion)
stm32_mdf_get_buff_cb()
  adc->cb =3D cb
                                  stm32_mdf_adc_dma_buffer_done()
                                    if (adc->cb)
                                      adc->cb(..., adc->cb_priv)
                                        <-- NULL cb_priv dereference
  adc->cb_priv =3D private

On stop, stm32_mdf_release_buff_cb() clears adc->cb and adc->cb_priv without
synchronizing against an in-flight DMA completion callback, which can cause
a NULL pointer dereference or a use-after-free once the consumer tears down
the PCM stream.  Serializing adc->cb and adc->cb_priv accesses and callback
invocation with a spinlock would prevent both races.

>  static const struct of_device_id stm32_mdf_adc_match[] =3D {
>  	{
>  		.compatible =3D "st,stm32mp25-mdf-adc",
>  		.data =3D &stm32h7_mdf_adc_data,
>  	},
> -	{}
> +	{
> +		.compatible =3D "st,stm32mp25-mdf-dmic",
> +		.data =3D &stm32_mdf_audio_data,
> +	},
> +	{ }
>  };

[Severity: Medium]
Does stm32_mdf_get_filters_config() validate the st,cic-mode property before
storing it in adc->cicmode?

stm32_mdf_get_filters_config() assigns the u32 value from Device Tree
directly without checking val < ARRAY_SIZE(stm32_mdf_cic_max_decim_sitf).
If a Device Tree passes a value of 6 or greater,
stm32_mdf_adc_get_cic_decim() reads out of bounds on the 6-element
stm32_mdf_cic_max_decim_sitf[] array, and
stm32_mdf_adc_set_filters_config() then loops adc->cicmode times,
overflowing max.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D10
