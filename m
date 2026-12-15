Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D1A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DURiGIP1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66140112199;
	Tue, 15 Dec 2026 18:10:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50BC31121AE
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:10:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 26D6A625EC;
 Tue, 15 Dec 2026 18:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2AF1F00936;
 Tue, 15 Dec 2026 18:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797358235;
 bh=9gWqPBzyHVDmlmrVuobHoRou1SE6dCl/B9He1O/PLRA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DURiGIP1irOaPMrujPGoZNHhBRkzjpCN3DMJHyK9ABI0Dkj+iXYdKXaF7EY2b5jYk
 qdQ/luNT5KqrU4n+tMQ0u39WvOc4ek0uYyt7+qcY+r5wXCCJwXxO/0x1hsR2BqAmgj
 MeMHjvrl4oSJNq5qjtrFcRcEs86a3fdZHCj4j/xGLcxT5yMAqpJV0f8zqjhPMoa56I
 2LS85I3DIaccYfsdWEvSk4fBd34Ta8vAGi6F6BjmErKa+FiRGKatz53TO/fF1zgr+H
 QKu3OwzIrgZCkt0jNCiuemm2JvEo3HrYgwgvS/4OVlRlK0hjujaUGMoJ2tdlGgDFTy
 oS68O0/CwyI5g==
Message-ID: <sashiko-outbox-271210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/12] ASoC: stm32: add mdf dai support
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-11-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-11-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:10:35 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] iio: adc: stm32-mdf: secondary interleaved SITFs and clocks
  never enabled
- [High] iio: adc: stm32-mdf: MMIO accesses outside runtime PM resume
  window
- [High] ASoC: stm32: register DAI before platform component breaks card
  rebinding
- [High] ASoC: stm32: unsynchronized adc->cb and adc->cb_priv race in
  trigger and DMA
- [High] ASoC: stm32: missing sync_stop allows UAF and OOB writes in
  stm32_afsdm_pcm_cb()
- [Medium] ASoC: stm32: mono-sized period and buffer limits bottleneck
  multi-channel MDF
- [Medium] ASoC: stm32: cyclic DMA and MDF stay running after
  TRIGGER_STOP until close
- [Medium] ASoC: stm32: PAGE_SIZE-scaled period exceeds stm32-dma3 max
  block on 64K pages
- [Low] ASoC: stm32: undisclosed IIO driver changes bundled in ASoC
  commit
- [Low] ASoC: stm32: SND_SOC_STM32_MDF selects unused
  SND_SOC_GENERIC_DMAENGINE_PCM
- [Low] ASoC: stm32: amdf uses uncached SNDRV_DMA_TYPE_DEV for
  CPU-copied PCM buffer
--

commit 99de79cc778318ee6a29ce223c046cb9344b951f
Author: Olivier Moysan <olivier.moysan@foss.st.com>

> ASoC: stm32: add mdf dai support
>
> Add driver to handle DAI interface for PDM microphones connected
> to MDF STM32 IP.
>
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>

[Severity: Low]
Should the commit message document the changes made to
drivers/iio/adc/stm32-mdf-adc.c, or should those IIO changes be split out
into the IIO patch?

This commit also changes stm32_mdf_adc_dma_buffer_done() to scale
scan_bytes by the sub-channel count for STM32_MDF_AUDIO and changes
stm32_mdf_set_watermark() to round the watermark down and return -EINVAL
when it becomes zero, neither of which is mentioned in the description.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> index dcb4ddfb06b1d..a496aa1b2762b 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> @@ -1378,6 +1383,11 @@ static int stm32_mdf_set_watermark(struct iio_dev =
*indio_dev, unsigned int val)
>  		return -EINVAL;
> =20
>  	watermark =3D min(val, MDF_DMA_BUFFER_SIZE / (2 * scan_bytes));
> +	if (adc->dev_data->type =3D=3D STM32_MDF_AUDIO)
> +		watermark =3D rounddown(watermark, stm32_mdf_get_sub_channels_nb(indio=
_dev));
> +	if (!watermark)
> +		return -EINVAL;
> +
>  	adc->buf_sz =3D 2 * watermark * scan_bytes;
> =20
>  	return 0;

[Severity: Medium]
Can adc->buf_sz / 2 exceed stm32-dma3's maximum cyclic block size on
64 KiB page kernels?

On CONFIG_ARM64_64K_PAGES, MDF_MAX_PERIOD_SIZE (PAGE_SIZE / 2) allows a
32768-byte S16_LE period (16384 samples) and MDF_DMA_BUFFER_SIZE is
4 * PAGE_SIZE, so stm32_mdf_set_watermark() computes adc->buf_sz =3D 131072.
stm32_mdf_adc_dma_start() then passes period_len =3D 65536 to
stm32_dma3_prep_dma_cyclic(), which rejects anything above
STM32_DMA3_MAX_BLOCK_SIZE (65472) and fails stm32_amdf_dai_prepare() with
-EBUSY.

> diff --git a/sound/soc/stm/Kconfig b/sound/soc/stm/Kconfig
> index 2753d6c2a8266..6661b3a8e4f87 100644
> --- a/sound/soc/stm/Kconfig
> +++ b/sound/soc/stm/Kconfig
> @@ -44,4 +44,19 @@ config SND_SOC_STM32_DFSDM
>  	  Select this option to enable the STM32 Digital Filter
>  	  for Sigma Delta Modulators (DFSDM) driver used
>  	  in various STM32 series for digital microphone capture.
> +
> +config SND_SOC_STM32_MDF
> +	tristate "SoC Audio support for STM32 MDF"
> +	depends on ARCH_STM32 || COMPILE_TEST
> +	depends on SND_SOC
> +	depends on STM32_MDF_ADC
> +	select SND_SOC_GENERIC_DMAENGINE_PCM

[Severity: Low]
Does SND_SOC_STM32_MDF need to select SND_SOC_GENERIC_DMAENGINE_PCM?
stm32_amdf.c implements its own PCM platform component and never calls any
generic dmaengine PCM helpers.

> diff --git a/sound/soc/stm/stm32_amdf.c b/sound/soc/stm/stm32_amdf.c
> new file mode 100644
> index 0000000000000..4646d904e8518
> --- /dev/null
> +++ b/sound/soc/stm/stm32_amdf.c

[ ... ]

> +#define MDF_MIN_PERIOD_SIZE	256
> +#define MDF_MAX_PERIOD_SIZE	(PAGE_SIZE / 2)
> +#define MDF_MAX_PERIODS	6

[Severity: Medium]
Are MDF_MAX_PERIOD_SIZE and MDF_MAX_PERIODS too small for multi-channel
interleaved capture?

Unlike DFSDM, stm32_amdf_probe() exposes up to 8 interleaved channels.  At
8 channels, 48 kHz, S32_LE on 4 KiB pages, a 2048-byte max period is only
64 frames (1.33 ms, forcing at least 750 DMA interrupts per second), and
the 12288-byte max buffer holds only 8.0 ms total, making overruns likely
under normal scheduling jitter.

[ ... ]

> +	if (!priv->iio_active) {
> +		ret =3D iio_channel_start_all_cb(priv->iio_cb);
> +		if (!ret)
> +			priv->iio_active =3D true;
> +		else
> +			dev_err(dai->dev, "%s: IIO channel start failed (%d)\n", __func__, re=
t);
> +	}

[Severity: High]
Does starting and stopping the IIO buffer here access MDF core and filter
MMIO registers while the MDF core device is runtime-suspended?

stm32_mdf_core_probe() drops its initial runtime PM reference so the MDF
core power domain can suspend when idle, and stm32-mdf-adc does not enable
runtime PM to propagate resumes from stm32-amdf.  In
stm32_mdf_adc_start_mdf(), both clk_prepare_enable(adc->sitf->sck) (which
writes MDF_CKGCR_REG in clk_cckx_gate_endisable()) and
mdf_adc_set_samp_freq() run before stm32_mdf_core_start_mdf() calls
pm_runtime_resume_and_get():

drivers/iio/adc/stm32-mdf-adc.c:stm32_mdf_adc_start_mdf() {
	ret =3D clk_prepare_enable(adc->sitf->sck);
	...
	ret =3D mdf_adc_set_samp_freq(indio_dev);
	...
	ret =3D stm32_mdf_core_start_mdf(adc->mdf);
}

Symmetrically, stm32_mdf_adc_stop_mdf() calls stm32_mdf_core_stop_mdf()
before clk_disable_unprepare(adc->sitf->sck).  On platforms that power-gate
the MDF domain during runtime suspend, these register accesses can fault or
be silently dropped.

[ ... ]

> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +		WRITE_ONCE(priv->pos, 0);
> +		fallthrough;
> +	case SNDRV_PCM_TRIGGER_RESUME:
> +		return stm32_mdf_get_buff_cb(priv->iio_ch->indio_dev, stm32_afsdm_pcm_=
cb, priv);
> +	case SNDRV_PCM_TRIGGER_SUSPEND:
> +	case SNDRV_PCM_TRIGGER_STOP:
> +		return stm32_mdf_release_buff_cb(priv->iio_ch->indio_dev);
> +	}

[Severity: High]
Can stm32_amdf_trigger() race with stm32_mdf_adc_dma_buffer_done() on
adc->cb and adc->cb_priv and cause a NULL pointer dereference?

Because stm32_amdf_dai_prepare() starts cyclic DMA before
SNDRV_PCM_TRIGGER_START and leaves it running across SNDRV_PCM_TRIGGER_STOP,
stm32_mdf_get_buff_cb() and stm32_mdf_release_buff_cb() modify adc->cb and
adc->cb_priv without locking or barriers while DMA callbacks are active:

CPU0                              CPU1 (<softirq>)
stm32_amdf_trigger(START)
  stm32_mdf_get_buff_cb()
    adc->cb =3D stm32_afsdm_pcm_cb
                                  stm32_mdf_adc_dma_buffer_done()
                                    if (adc->cb)
                                      adc->cb(..., adc->cb_priv)
                                        priv->substream  <-- NULL deref
    adc->cb_priv =3D priv

The same unlocked reads in stm32_mdf_adc_dma_buffer_done() race with
stm32_mdf_release_buff_cb() on stop, where CPU1 can pass the if (adc->cb)
check and then invoke a NULL pointer or pass a NULL adc->cb_priv.  Note
that holding a spinlock across adc->cb() would invert with the ALSA stream
lock, since stm32_amdf_trigger() holds the stream lock while
stm32_afsdm_pcm_cb() acquires it inside snd_pcm_period_elapsed().

[ ... ]

> +static int stm32_amdf_pcm_new(struct snd_soc_component *component, struc=
t snd_soc_pcm_runtime *rtd)
> +{
> +	struct snd_pcm *pcm =3D rtd->pcm;
> +	struct stm32_amdf_priv *priv =3D snd_soc_dai_get_drvdata(snd_soc_rtd_to=
_cpu(rtd, 0));
> +	unsigned int size =3D MDF_MAX_PERIODS * MDF_MAX_PERIOD_SIZE;
> +
> +	snd_pcm_set_managed_buffer_all(pcm, SNDRV_DMA_TYPE_DEV, priv->dev, size=
, size);
> +
> +	return 0;
> +}

[Severity: Low]
Should this use SNDRV_DMA_TYPE_CONTINUOUS (or SNDRV_DMA_TYPE_VMALLOC)
instead of SNDRV_DMA_TYPE_DEV?

priv->pcm_buff is only written by the CPU in stm32_afsdm_pcm_cb() and never
passed to hardware DMA.  Using SNDRV_DMA_TYPE_DEV allocates non-cacheable
coherent memory on non-coherent ARM64 systems, forcing uncached accesses
for every captured sample copy and userspace read.

[ ... ]

> +static const struct snd_soc_component_driver stm32_amdf_soc_platform =3D=
 {
> +	.open		=3D stm32_amdf_pcm_open,
> +	.close		=3D stm32_amdf_pcm_close,
> +	.hw_params	=3D stm32_amdf_pcm_hw_params,
> +	.trigger	=3D stm32_amdf_trigger,
> +	.pointer	=3D stm32_amdf_pcm_pointer,
> +	.pcm_new	=3D stm32_amdf_pcm_new,
> +	.debugfs_prefix	=3D "pcm",
> +};

[Severity: High]
Can omitting .sync_stop here allow a use-after-free or out-of-bounds write
in stm32_afsdm_pcm_cb() after SNDRV_PCM_TRIGGER_STOP?

stm32_amdf_trigger() returns immediately on SNDRV_PCM_TRIGGER_STOP without
waiting for an already-running stm32_afsdm_pcm_cb() to finish.  Without
.sync_stop, ALSA's snd_pcm_sync_stop() in do_hw_free() and
snd_pcm_hw_params() is a no-op:

CPU0                              CPU1 (<softirq>)
                                  stm32_afsdm_pcm_cb()
                                    old_pos =3D READ_ONCE(priv->pos)
snd_pcm_drop()
  stm32_amdf_trigger(STOP)
  snd_pcm_sync_stop() (no-op)
do_hw_free()
  snd_pcm_lib_free_pages()
                                    memcpy(&pcm_buff[pos], ...)
                                      <-- use-after-free

Even when the preallocated buffer is reused, a concurrent
snd_pcm_hw_params() can shrink runtime->buffer_size below old_pos while
stm32_afsdm_pcm_cb() is running, causing buff_size - pos to underflow and
corrupt memory.  Implementing .sync_stop to call iio_channel_stop_all_cb()
under priv->lock would ensure cyclic DMA and its callbacks are drained
before hw_free or hw_params proceeds.

[Severity: Medium]
Without .sync_stop (or .hw_free), does cyclic DMA keep running and firing
period interrupts after SNDRV_PCM_TRIGGER_STOP until the PCM device is
closed?

Because stm32_amdf_trigger() only clears adc->cb and
iio_channel_stop_all_cb() is only called in stm32_amdf_shutdown(), any
client that stops or drops a stream while keeping the PCM handle open
leaves the MDF filter and DMA running continuously just to discard every
sample.

[ ... ]

> +	channels_max =3D stm32_mdf_get_sub_channels_nb(priv->iio_ch->indio_dev);
> +	priv->dai_drv.capture.channels_min =3D channels_max;
> +	priv->dai_drv.capture.channels_max =3D channels_max;

[Severity: High]
Are secondary interleaved filters' serial interfaces and clocks ever
enabled when channels_max is greater than 2 (or when filters use distinct
SITFs)?

stm32_mdf_adc_start_conv() only calls stm32_mdf_sitf_start(adc->sitf) for
filter 0, and stm32_mdf_adc_start_mdf() only calls
clk_prepare_enable(adc->sitf->sck) for filter 0, rather than iterating
adc->mdf->filter_list as the filter start/stop helpers do.  Any secondary
interleaved filter routed to a different SITF or serial clock gate will
never have MDF_SITFCR_SITFEN or its clock enabled (and the symmetric stop
paths omit them as well).

> +
> +	ret =3D devm_snd_soc_register_component(dev, &stm32_amdf_dai_component,=
 &priv->dai_drv, 1);
> +	if (ret) {
> +		dev_err(dev, "Failed to register %s\n", stm32_amdf_dai_component.name);
> +		return ret;
> +	}
> +
> +	ret =3D devm_snd_soc_register_component(dev, &stm32_amdf_soc_platform, =
NULL, 0);

[Severity: High]
Does registering stm32_amdf_dai_component before stm32_amdf_soc_platform
break sound card binding when the card is already on unbind_card_list?

snd_soc_component_register() immediately runs call_soc_bind_card() for
cards on unbind_card_list (which happens on deferred probe or after
unbind/rebind).  Once stm32_amdf_dai_component is registered,
snd_soc_add_pcm_runtime() finds the CPU DAI and instantiates the card
without stm32_amdf_soc_platform, leaving the PCM device without its
.pcm_new, .open, .hw_params, .trigger, and .pointer callbacks (and with
pm_runtime_enable() still not called yet).  Merging the DAI and PCM
callbacks into a single component, or enabling runtime PM and registering
stm32_amdf_soc_platform first, avoids premature card binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D11
