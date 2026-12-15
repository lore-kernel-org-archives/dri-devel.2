Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E07606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDXb7Usz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAFFF10E566;
	Tue, 15 Dec 2026 17:54:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E58310E566
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:54:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 02028625B3;
 Tue, 15 Dec 2026 17:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C151F01564;
 Tue, 15 Dec 2026 17:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357244;
 bh=TLK3WzsyM1YAHFFvpZ6225Ul+juA3mh/gifxXVilvPY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NDXb7UszmET+XpSlPpjAw1l+3QRAMTrwdvpJyV2lPHbYUyZxODzjqQRY29JBcPSfy
 TZSuQ++GfEpiHliN24LMuScItECsPNgfkYPGzkAEg1pY+smi+rbAX2lPXAOhe4TPlC
 VAKBd4RTZesq0ldDRdnCrfq71CXF6mdEOg8nsmii3P2ucOvfrnk6fMzBD1UN4kkVYV
 dG5yRGXo6BcVF8m/A1WzmWRUt5Mtjug9ojwVDbr9pzz4GCma4slcPVG8Q3Z+CwA2Dt
 UwR9i74w82+UKZIWRZhhAFWvmLZNyvkL4n1jjV29WAjVX3BoZ0Lwa1NXn0AoN+sheQ
 wfApME7/uAC1g==
Message-ID: <sashiko-outbox-271190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/12] iio: adc: stm32-mdf: add dma buffered
 acquisition support
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:54:04 +0000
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
- [High] iio: adc: stm32-mdf: sync master uses ASYNC_CONT in
  stm32_mdf_adc_filter_set_mode()
- [High] iio: adc: stm32-mdf: secondary interleaved filters lack SITF
  and SCK enable
- [Medium] iio: adc: stm32-mdf: double predisable and refcount
  corruption on resume failure
- [Medium] iio: adc: stm32-mdf: cyclic DMA period exceeds HPDMA limit on
  64K-page kernels
- [Medium] iio: adc: stm32-mdf: missing synchronize_irq() in predisable
  and suspend
- [Medium] iio: adc: stm32-mdf: missing bounds check on st,cic-mode
  property
- [Medium] iio: adc: stm32-mdf: unratelimited dev_warn() in hardirq on
  DOVRF
- [Low] iio: adc: stm32-mdf: use dmaengine_get_dma_device() instead of
  dma_chan->device->dev
--

commit 75af6462b81f1997096fad11c57c9ca5ffe00dc9
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add dma buffered acquisition support

This commit adds cyclic DMA buffered acquisition, buffer watermark
configuration, and system sleep/resume handling for active buffers to the
STM32 MDF ADC driver.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> index 75da6742e7058..ef672e0d797bd 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> @@ -823,6 +824,250 @@ static void stm32_mdf_adc_stop_conv(struct iio_dev =
*indio_dev)

[ ... ]

> +static int stm32_mdf_adc_postenable(struct iio_dev *indio_dev)
> +{

[ ... ]

> +	ret =3D stm32_mdf_adc_start_mdf(indio_dev);
> +	if (ret < 0)
> +		goto err_start;

[Severity: Medium]
Can an out-of-range st,cic-mode property cause an out-of-bounds read of
stm32_mdf_cic_max_decim_sitf[]?

stm32_mdf_get_filters_config() stores the u32 st,cic-mode property
directly into adc->cicmode without checking it against
ARRAY_SIZE(stm32_mdf_cic_max_decim_sitf) (6).  When
stm32_mdf_adc_start_mdf() calls mdf_adc_set_samp_freq() ->
stm32_mdf_adc_get_cic_decim(), a value of 6 or greater indexes past the
end of stm32_mdf_cic_max_decim_sitf[], and stm32_mdf_adc_set_filters_config=
()
also uses adc->cicmode as the loop bound against signed int i.

Validating val < ARRAY_SIZE(stm32_mdf_cic_max_decim_sitf) in
stm32_mdf_get_filters_config() would prevent this.

> +
> +	ret =3D stm32_mdf_adc_filter_set_mode(adc, true);
> +	if (ret)
> +		goto err_dma;

[Severity: High]
Does stm32_mdf_adc_filter_set_mode() put a non-interleaved sync master
filter into ASYNC_CONT instead of SYNC_CONT?

In stm32_mdf_adc_parse_properties(), a non-interleaved sync master has
adc->trgo set to true while adc->synced and adc->interleaved remain false:

drivers/iio/adc/stm32-mdf-adc.c:stm32_mdf_adc_filter_set_mode() {
	...
	if (adc->synced || MDF_IS_INTERLEAVED_FILT(adc)) {
		if (cont)
			mode =3D STM32_MDF_ACQ_MODE_SYNC_CONT;
		else
			mode =3D STM32_MDF_ACQ_MODE_SYNC_SINGLE_SHOT;
	} else {
		if (cont)
			mode =3D STM32_MDF_ACQ_MODE_ASYNC_CONT;
	...
}

Because adc->trgo is omitted from that condition, continuous mode selects
ASYNC_CONT, so the master starts converting as soon as DFLTEN is set
instead of waiting for TRGO.  That desynchronizes it from its synced slave
filters on buffer enable and defeats adc->resume_trgo on system resume.

Checking adc->synced || adc->trgo || MDF_IS_INTERLEAVED_FILT(adc) would
keep sync masters armed for TRGO.

[ ... ]

> +	ret =3D regmap_set_bits(adc->regmap, MDF_DFLTIER_REG,
> +			      MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
> +	if (ret)
> +		goto err_irq;

[Severity: Medium]
Can enabling MDF_DFLTIER_DOVRIE_MASK trigger an unratelimited dev_warn()
storm in hardirq context?

stm32_mdf_irq() is registered as a primary hardirq handler, and its
MDF_DFLTISR_DOVRF_MASK branch emits dev_warn() without ratelimiting and
without clearing MDF_DFLTIER_DOVRIE_MASK (unlike the SATF branch below it,
which masks SATIE to notify only once).  Under sustained DMA overflow, the
interrupt can re-fire on every sample, flooding the console and starving
the DMA completion callback.

Using dev_warn_ratelimited() or masking MDF_DFLTIER_DOVRIE_MASK on the
first overflow would avoid the storm.

[ ... ]

> +	ret =3D stm32_mdf_adc_start_conv(indio_dev);
> +	if (ret) {
> +		dev_err(&indio_dev->dev, "Can't start conversion\n");
> +		goto err_conv;
> +	}

[Severity: High]
Are the serial interface and SCK clock ever enabled for secondary
interleaved filters?

Interleaving supports 2 to 8 filters, while each SITF only carries 2
bitstreams, so secondary filters on adc->mdf->filter_list can use a
different SITF and sitf->sck clock than filter 0.  Secondary filters do
not register their own IIO device, yet stm32_mdf_adc_start_mdf() only
enables filter 0's adc->sitf->sck and stm32_mdf_adc_start_conv() only
starts filter 0's adc->sitf (and similarly in the stop paths).

Any secondary interleaved filter attached to another SITF will therefore
never receive bitstream input.  Walking adc->mdf->filter_list in the
start/stop paths to enable and disable each filter's sitf->sck and SITF
would handle multi-SITF interleaving.

[ ... ]

> +static int stm32_mdf_adc_predisable(struct iio_dev *indio_dev)
> +{

[ ... ]

> +	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
> +			  MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
> +
> +	stm32_mdf_adc_stop_mdf(indio_dev);

[Severity: Medium]
Can an in-flight stm32_mdf_irq() race with buffer disable/re-enable or
system suspend because predisable() never calls synchronize_irq()?

stm32_mdf_irq() logs with dev_warn() before writing MDF_DFLTISR_REG and
clearing MDF_DFLTIER_SATIE_MASK, while stm32_mdf_adc_predisable() (and the
err_irq unwind path in stm32_mdf_adc_postenable()) immediately drops
runtime PM via stm32_mdf_adc_stop_mdf() without waiting for the handler:

CPU0                              CPU1 (<hardirq>)
                                  stm32_mdf_irq()
                                    dev_warn(..., "Saturation detected\n")
stm32_mdf_adc_predisable()
  regmap_clear_bits(...SATIE...)
stm32_mdf_adc_postenable()
  regmap_set_bits(...SATIE...)
                                    regmap_clear_bits(...SATIE...)
                                      <-- disables SATIE for new session

During stm32_mdf_adc_suspend(), the same race allows stm32_mdf_irq() to
write volatile MDF_DFLTISR_REG and MDF_DFLTIER_REG after
regcache_cache_only(adc->regmap, true) is set.  Saving the IRQ number in
struct stm32_mdf_adc and calling synchronize_irq() after clearing
MDF_DFLTIER_REG would close both windows.

[ ... ]

> +static int stm32_mdf_dma_request(struct device *dev, struct iio_dev *ind=
io_dev)
> +{

[ ... ]

> +	adc->rx_buf =3D dma_alloc_coherent(adc->dma_chan->device->dev, MDF_DMA_=
BUFFER_SIZE,
> +					 &adc->dma_buf, GFP_KERNEL);

[Severity: Low]
Should this call dmaengine_get_dma_device(adc->dma_chan) instead of
dereferencing adc->dma_chan->device->dev (and likewise in
stm32_mdf_dma_release())?

dmaengine_get_dma_device() handles DMA controllers with per-channel IOMMU
devices and matches what stm32-adc and stm32-dfsdm-adc do.

[ ... ]

> @@ -934,6 +1179,27 @@ static int stm32_mdf_adc_chan_init(struct iio_dev *=
indio_dev, struct iio_chan_sp
>  	return chan_idx;
>  }
> =20
> +static int stm32_mdf_set_watermark(struct iio_dev *indio_dev, unsigned i=
nt val)
> +{

[ ... ]

> +	watermark =3D min(val, MDF_DMA_BUFFER_SIZE / (2 * scan_bytes));
> +	adc->buf_sz =3D 2 * watermark * scan_bytes;

[Severity: Medium]
Can stm32_mdf_set_watermark() compute a cyclic DMA period larger than the
STM32MP25 HPDMA block limit on 64K-page kernels?

MDF_DMA_BUFFER_SIZE is defined as (4 * PAGE_SIZE), so on ARM64 kernels
with CONFIG_ARM64_64K_PAGES half the buffer is 128 KiB.  Because
stm32_dma3_prep_dma_cyclic() rejects any period_len above
STM32_DMA3_MAX_BLOCK_SIZE (65472 bytes), enabling the buffer with a large
watermark fails with -EBUSY in stm32_mdf_adc_dma_start().

Using a page-size-independent buffer size (such as SZ_16K) or capping the
period length against the DMA maximum block size would avoid this.

[ ... ]

> @@ -1499,10 +1805,64 @@ static void stm32_mdf_adc_remove(struct platform_=
device *pdev)
>  	}
>  }
> =20
> +static int stm32_mdf_adc_suspend(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D dev_get_drvdata(dev);
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +	int ret =3D 0;
> +
> +	if (iio_buffer_enabled(indio_dev))
> +		ret =3D stm32_mdf_adc_predisable(indio_dev);
> +
> +	regcache_cache_only(adc->regmap, true);
> +	regcache_mark_dirty(adc->regmap);
> +
> +	return ret;
> +}
> +
> +static int stm32_mdf_adc_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D dev_get_drvdata(dev);
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	regcache_cache_only(adc->regmap, false);
> +	ret =3D regcache_sync(adc->regmap);
> +
> +	if (!ret && iio_buffer_enabled(indio_dev)) {
> +		/* Issue TRGO once all filters have resumed and are armed */
> +		adc->resume_trgo =3D true;
> +		ret =3D stm32_mdf_adc_postenable(indio_dev);
> +		if (ret)
> +			adc->resume_trgo =3D false;
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
If regcache_sync() or stm32_mdf_adc_postenable() fails during resume, can
stm32_mdf_adc_predisable() run a second time without a matching enable?

stm32_mdf_adc_suspend() calls stm32_mdf_adc_predisable() while
iio_buffer_enabled(indio_dev) stays true.  If resume fails, the PM core
continues resuming with the buffer still marked enabled, so a later buffer
disable, device unbind, or re-suspend runs stm32_mdf_adc_predisable()
again.

That second teardown decrements the shared MDF core n_active_ch below zero
(or to zero while a sibling filter is active, disabling clocks and runtime
PM), unbalances sitf->refcnt and clk_disable_unprepare(adc->sitf->sck),
and calls iio_backend_disable() an extra time.  Tracking whether
acquisition is currently active in struct stm32_mdf_adc would guard
against duplicate teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D8
