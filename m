Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF54606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht/OGD0R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AAE110E1B9;
	Tue, 15 Dec 2026 18:02:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BB3310E1B9
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:02:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1074F43CAF;
 Tue, 15 Dec 2026 18:02:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3681F00936;
 Tue, 15 Dec 2026 18:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357729;
 bh=W8PJ5jH3MxwpJYaPenN1vQskDkXEjkhqmkm3pMj5yZI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ht/OGD0Rr5T25wdt7d3XOW/8vsF7BacBoak5wvrbh4XW7HnOMwpB/ABeNRUhPSLGs
 RaHfS2Luko6BWymqO8Fpr2COCbqO/A9E6Yc7d7dIRKNqg3zHT/Np3tcuLtSOuT6HWH
 loNs0TnwHAnRG4NZsheBv9P5FRzgnIa5tJahDdxxXJaGB6G5LYFWsE4xe33K8ws8nZ
 q2IJ3QCTfP0Zt77aM6OHtDhZGHSzXwTqP09g0p62wJuNIkpmAJUROFn4oEXXBEEbNN
 LVE0AxZED5wEp+Tcd2uBHf2IU2ZYImdXsvxqD2K+dFHea0OaRUl6yGqY+BXPFrE2nW
 iyZHyiequ/iEw==
Message-ID: <sashiko-outbox-271204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/12] iio: adc: stm32-mdf: add direct iio conversion
 support
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-7-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-7-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:02:08 +0000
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

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] iio: adc: stm32-mdf: interleaved filters 1..n SITFs and clocks
  never enabled
- [High] iio: adc: stm32-mdf: missing synchronize_irq() in
  stm32_mdf_adc_single_conv()
- [High] iio: adc: stm32-mdf: MMIO writes while parent MDF is
  runtime-suspended
- [Medium] iio: adc: stm32-mdf: stm32_mdf_adc_is_sync_master() visits
  disabled DT nodes
- [Medium] iio: adc: stm32-mdf: stm32_mdf_adc_read_raw() returns -EAGAIN
  after probe
- [Medium] iio: adc: stm32-mdf: fixed 100 ms timeout in
  stm32_mdf_adc_single_conv()
- [Medium] iio: adc: stm32-mdf: interleaved channel count skipped in
  stm32_mdf_adc_init()
- [Medium] iio: adc: stm32-mdf: DT-order buffer indexing in
  stm32_mdf_adc_single_conv()
- [Medium] iio: adc: stm32-mdf: kclk rate TOCTOU and exclusive_count
  race on MDF start
- [Medium] iio: adc: stm32-mdf: unsynchronized MDF_GCR_TRGO race across
  sibling filters
- [Medium] iio: adc: stm32-mdf: unchecked st,cic-mode causes OOB read in
  get_cic_decim()
- [Medium] iio: adc: stm32-mdf: multi-sample FIFO read on single-word
  FTHF in irq
- [Medium] iio: adc: stm32-mdf: stm32_mdf_adc_stop_filter() skips
  DFLTACTIVE wait
- [Medium] iio: adc: stm32-mdf: stm32_mdf_adc_link_interleave() races
  with unbind
- [Low] iio: adc: stm32-mdf: 32-bit overflow in mdf_adc_set_samp_freq()
  delta_ppm
--

commit 7008be0c91c737cfea4bc92477cc175a96f814d7
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add direct iio conversion support

This commit adds single-shot IIO conversion support, channel and backend
initialization, and IIO raw, scale, offset, sampling frequency, and label
accessors to the STM32 MDF ADC driver.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> index f4435856de1a3..75da6742e7058 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> @@ -316,17 +315,134 @@ static const struct regmap_config stm32_mdf_regmap=
_cfg =3D {
>  	.fast_io =3D true,
>  };
> =20
> -static struct stm32_mdf_adc *stm32_mdf_get_filter_by_handle(struct stm32=
_mdf *mdf,
> -							    struct fwnode_handle *node)
> +/*
> + * The filter list only holds the probed interleaved filters [1..n]. Fil=
ter 0 probes once they are
> + * all listed, and links to them. The links unbind filter 0 first, so th=
e list does not change while
> + * filter 0 is bound, and filter 0 walks it without locking. The lock se=
rializes the list updates
> + * and filter 0 probe.
> + */
> +static DEFINE_MUTEX(stm32_mdf_filter_lock);
> +
> +static int stm32_mdf_adc_link_interleave(struct stm32_mdf_adc *adc)
>  {
> -	struct stm32_mdf_adc *adc;
> +	struct stm32_mdf_adc *adc_inter;
> +	struct device_link *link;
> +	unsigned int cnt =3D 0;
> +
> +	if (!MDF_IS_FILTER0(adc) || !adc->mdf->nb_interleave)
> +		return 0;
> +
> +	guard(mutex)(&stm32_mdf_filter_lock);
> +	list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
> +		link =3D device_link_add(adc->dev, adc_inter->dev, DL_FLAG_AUTOREMOVE_=
CONSUMER);
> +		if (!link)
> +			return -EINVAL;
> +
> +		/* The filter may already be unbinding, before its remove callback. */
> +		if (READ_ONCE(link->status) !=3D DL_STATE_CONSUMER_PROBE)
> +			return -EPROBE_DEFER;
> +		cnt++;
> +	}

[Severity: Medium]
Can stm32_mdf_adc_link_interleave() race with an unbinding sibling filter a=
nd
trigger WARN_ON(device_link_test(link, DL_FLAG_AUTOREMOVE_CONSUMER)) in
device_links_driver_cleanup()?

CPU0 (adc_inter unbind)           CPU1 (filter 0 probe)
__device_release_driver()
  device_links_busy()
    links.status =3D DL_DEV_UNBINDING
                                  stm32_mdf_adc_link_interleave()
                                    mutex_lock(&stm32_mdf_filter_lock)
                                    device_link_add(...,
                                      DL_FLAG_AUTOREMOVE_CONSUMER)
                                      link->status =3D DL_STATE_SUPPLIER_UN=
BIND
                                    return -EPROBE_DEFER
                                    mutex_unlock(&stm32_mdf_filter_lock)
  stm32_mdf_adc_remove()
    mutex_lock(&stm32_mdf_filter_lock)
    list_del(&adc_inter->entry)
    mutex_unlock(&stm32_mdf_filter_lock)
  device_links_driver_cleanup()
    WARN_ON(DL_FLAG_AUTOREMOVE_CONSUMER)  <-- link still on consumers list
                                  really_probe() unwind
                                    device_links_no_driver()

When stm32_mdf_adc_link_interleave() drops stm32_mdf_filter_lock on
-EPROBE_DEFER, the new link remains attached to adc_inter until really_prob=
e()
finishes unwinding, allowing CPU0 to reach device_links_driver_cleanup() fi=
rst
and hit the WARN_ON().

Also, device_link_add() documents that callers of managed links must not
inspect internal fields such as link->status, using the return value only to
check whether the link is present.

[ ... ]

> +static bool stm32_mdf_adc_is_sync_master(struct device *dev)
> +{
> +	device_for_each_child_node_scoped(dev->parent, child) {
> +		struct fwnode_handle *ref;
> +		bool match;
> +
> +		ref =3D fwnode_find_reference(child, "st,sync", 0);
> +		if (IS_ERR(ref))
> +			continue;
> +
> +		match =3D ref =3D=3D dev_fwnode(dev);
> +		fwnode_handle_put(ref);
> +		if (match)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Should this loop skip disabled sibling nodes?

device_for_each_child_node_scoped() visits unavailable firmware nodes, so a
disabled sibling with st,sync marks this filter as adc->trgo =3D true and c=
auses
stm32_mdf_adc_start_conv() to assert the MDF-wide MDF_GCR_TRGO trigger on
every conversion.  Checking fwnode_device_is_available(child) (or using
fwnode_for_each_available_child_node_scoped()) would avoid spurious trigger=
s.

[ ... ]

> +static void stm32_mdf_adc_stop_filter(struct stm32_mdf_adc *adc)
> +{
> +	struct stm32_mdf_adc *adc_inter;
> +	struct stm32_mdf *mdf =3D adc->mdf;
> +
> +	regmap_clear_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_DFLTEN);
> +
> +	if (MDF_IS_FILTER0(adc))
> +		list_for_each_entry(adc_inter, &mdf->filter_list, entry)
> +			stm32_mdf_adc_stop_filter(adc_inter);
> +}

[Severity: Medium]
Does stm32_mdf_adc_stop_filter() need to wait for MDF_DFLTCR_ACTIVE to clear
before returning?

stm32_mdf_adc_single_conv() immediately follows stm32_mdf_adc_stop_conv() w=
ith
stm32_mdf_adc_stop_mdf() -> stm32_mdf_core_stop_mdf(), which clears
MDF_CKG_CKGDEN and disables fproc.  If the filter has not finished shutting
down before its clock is gated, subsequent configuration writes can be igno=
red
and stm32_mdf_adc_start_filter() will fail with -EBUSY.

[ ... ]

> @@ -523,7 +640,7 @@ static int stm32_mdf_adc_check_clock_config(struct st=
m32_mdf_adc *adc, unsigned
>  	return error;
>  }
> =20
> -static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_de=
v)
> +static int mdf_adc_set_samp_freq(struct iio_dev *indio_dev)

[Severity: Low]
Now that mdf_adc_set_samp_freq() is wired up, can its delta_ppm calculation
overflow on 32-bit targets?  On 32-bit ARCH_STM32 builds, 1000000 * delta
overflows unsigned long whenever delta >=3D 4295 Hz, corrupting the logged =
ppm
value and potentially suppressing the > 1000 ppm warning.  Using
div64_ul(1000000ULL * delta, sck_freq) (as in stm32-mdf-core.c) avoids this.

[Severity: Medium]
With mdf_adc_set_samp_freq() now reachable from sysfs, can an out-of-range
st,cic-mode devicetree property cause an out-of-bounds read in
stm32_mdf_adc_get_cic_decim()?

stm32_mdf_get_filters_config() stores st,cic-mode in adc->cicmode without
bounds-checking against ARRAY_SIZE(stm32_mdf_cic_max_decim_sitf) (6).  A va=
lue
>=3D 6 reads past stm32_mdf_cic_max_decim_sitf[] and can also drive the
while (i < order) loop in stm32_mdf_adc_set_filters_config() for up to U32_=
MAX
iterations.

[ ... ]

> +static int stm32_mdf_adc_start_mdf(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	ret =3D clk_prepare_enable(adc->sitf->sck);
> +	if (ret < 0) {
> +		dev_err(&indio_dev->dev, "Failed to enable clock %s\n",
> +			__clk_get_name(adc->sitf->sck));
> +		return ret;
> +	}
> +
> +	ret =3D mdf_adc_set_samp_freq(indio_dev);
> +	if (ret < 0)
> +		goto err;
> +
> +	ret =3D stm32_mdf_core_start_mdf(adc->mdf);
> +	if (ret < 0)
> +		goto err;
> +
> +	return 0;
> +
> +err:
> +	clk_disable_unprepare(adc->sitf->sck);
> +
> +	return ret;
> +}
> +
> +static void stm32_mdf_adc_stop_mdf(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +
> +	stm32_mdf_core_stop_mdf(adc->mdf);
> +
> +	clk_disable_unprepare(adc->sitf->sck);
> +}

[Severity: High]
Can these functions access MDF MMIO registers while the parent MDF device is
runtime-suspended?

stm32_mdf_core_probe() registers the MDF clocks before calling
pm_runtime_enable(), so CCF leaves core->rpm_enabled false and
clk_prepare_enable()/clk_disable_unprepare() do not runtime-resume priv->de=
v.
As a result, clk_prepare_enable(adc->sitf->sck) and mdf_adc_set_samp_freq()
write MDF registers before stm32_mdf_core_start_mdf() calls
pm_runtime_resume_and_get(), and stm32_mdf_adc_stop_mdf() calls
clk_disable_unprepare() after stm32_mdf_core_stop_mdf() calls
pm_runtime_put_sync().

The same issue occurs in stm32_mdf_adc_write_raw(), which calls
mdf_adc_set_samp_freq() without resuming parent runtime PM at all.  On a
switchable power domain, these MMIO accesses can lose writes or trigger an
external bus abort.

[Severity: Medium]
Is kclk rate protection racy across concurrent starts on sibling filters?

First, mdf_adc_set_samp_freq() runs before stm32_mdf_core_start_mdf() calls
clk_rate_exclusive_get(priv->kclk), leaving a TOCTOU window where another
consumer can change the parent clock after Fproc/Fsck validation.

Second, stm32_mdf_core_start_mdf() only calls clk_rate_exclusive_get() when
++priv->n_active_ch =3D=3D 1, so priv->kclk->exclusive_count and
core->protect_count stay at 1:

CPU0 (Filter A)                   CPU1 (Filter B)
stm32_mdf_core_start_mdf()
  n_active_ch =3D 1
  clk_rate_exclusive_get(kclk)
    protect_count =3D 1
                                  mdf_adc_set_samp_freq()
                                    stm32_mdf_core_restore_cck()
                                      clk_set_rate(priv->kclk, ...)
                                        clk_core_rate_unprotect()
                                          protect_count =3D 0
                                        clk_core_set_rate_nolock()
                                          <-- changes kclk under Filter A

Because both filters share priv->kclk, clk_set_rate() temporarily unprotects
it and drops core->protect_count to 0, corrupting Filter A's active sampling
rate.

> +static int stm32_mdf_adc_start_conv(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	ret =3D stm32_mdf_sitf_start(adc->sitf);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret =3D stm32_mdf_adc_start_filter(adc);
> +	if (ret < 0)
> +		goto stop_filter;
> +
> +	if (adc->trgo) {
> +		ret =3D stm32_mdf_core_trigger(adc->mdf);
> +		if (ret < 0)
> +			goto stop_filter;
> +	}
> +
> +	return 0;
> +
> +stop_filter:
> +	stm32_mdf_adc_stop_filter(adc);
> +	stm32_mdf_sitf_stop(adc->sitf);
> +
> +	return ret;
> +}
> +
> +static void stm32_mdf_adc_stop_conv(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +
> +	stm32_mdf_adc_stop_filter(adc);
> +
> +	stm32_mdf_sitf_stop(adc->sitf);
> +}

[Severity: High]
In interleaved mode, are the serial interfaces and clocks for filters 1..n
ever enabled?

stm32_mdf_adc_start_mdf()/stm32_mdf_adc_stop_mdf() only enable/disable filt=
er
0's adc->sitf->sck, and stm32_mdf_adc_start_conv()/stm32_mdf_adc_stop_conv()
only start/stop filter 0's adc->sitf.  Since each SITF has only 2 bitstream
edges while st,interleave allows up to 8 filters, configurations with more
than 2 interleaved channels necessarily use distinct SITFs whose
MDF_SITFCR_SITFEN bit and serial clock remain disabled, leaving those filte=
rs
without bitstream data.  mdf_adc_set_samp_freq() also skips clock-ratio che=
cks
for those sibling SITFs.

[ ... ]

> +	/* Force trgo as a workaround for STM32_MDF_ACQ_MODE_ASYNC_SINGLE_SHOT =
mode */
> +	adc->trgo =3D true;
> +
> +	ret =3D stm32_mdf_adc_start_conv(indio_dev);
> +	if (ret < 0) {
> +		regmap_update_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_FTHIE_MAS=
K, 0);
> +		goto err_conv;
> +	}

[Severity: Medium]
What serializes MDF_GCR_TRGO across sibling filters during concurrent
single-shot reads?

Each non-interleaved filter registers its own iio_dev with an independent
direct-mode lock, yet stm32_mdf_adc_single_conv() puts every filter into
STM32_MDF_ACQ_MODE_SYNC_SINGLE_SHOT and pulses the shared MDF_GCR_TRGO bit =
in
stm32_mdf_core_trigger().  Concurrent in_voltageX_raw reads on sibling filt=
ers
can return spurious -EBUSY when MDF_GCR_TRGO is still set or prematurely
trigger a sibling filter armed in synchronized mode.

> +	timeout =3D wait_for_completion_interruptible_timeout(&adc->completion,=
 STM32_MDF_TIMEOUT_MS);

[Severity: Medium]
Can valid single-shot conversions time out against the fixed 100 ms
STM32_MDF_TIMEOUT_MS?  With settling-time-us (up to 255 discarded samples in
adc->nbdis), st,delay (up to 127 samples), or low sampling frequencies (for
example 1000 Hz with settling-time-us =3D 150000), the first sample legitim=
ately
takes longer than 100 ms.  Computing the timeout from adc->sample_freq,
adc->nbdis, and adc->delay would avoid spurious -ETIMEDOUT failures.

> +	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_FTHIE_MASK);
> +
> +	if (timeout =3D=3D 0) {
> +		dev_err(&indio_dev->dev, "Timeout reached on channel [%d]", chan->chan=
nel);
> +		ret =3D -ETIMEDOUT;
> +		goto stop_conv;
> +	} else if (timeout < 0) {
> +		ret =3D timeout;
> +		goto stop_conv;
> +	} else {
> +		ret =3D IIO_VAL_INT;
> +	}
> +
> +	if (MDF_IS_INTERLEAVED_FILT(adc))
> +		*res =3D adc->buffer[chan->scan_index];
> +	else
> +		*res =3D adc->buffer[0];
> +	*res >>=3D chan->scan_type.shift;

[Severity: Medium]
Should interleaved reads index adc->buffer[] by chan->channel instead of
chan->scan_index?

Filter 0's RXFIFO delivers samples in hardware filter order [0..nb_interlea=
ve
- 1], whereas chan->scan_index is the devicetree child traversal order.
Because stm32_mdf_channel_parse_properties() only checks channel >=3D nbf
without checking channel < nb_interleave, duplicates, or ascending order,
listing channel@1 before channel@0 silently returns another filter's sample
and reads settling-time-us from the wrong node.

> +stop_conv:
> +	stm32_mdf_adc_stop_conv(indio_dev);
> +
> +err_conv:
> +	adc->trgo =3D save_trgo;
> +
> +	stm32_mdf_adc_stop_mdf(indio_dev);
> +
> +	return ret;
> +}

[Severity: High]
Is a synchronize_irq() missing before stopping the MDF here?

CPU0 (in_voltageX_raw)            CPU1 (hardirq)
wait_for_completion_interruptible_timeout()
  <-- signal or timeout
regmap_clear_bits(..., FTHIE)
                                  stm32_mdf_irq()
                                    regmap_read(MDF_DFLTISR_REG)
stm32_mdf_adc_stop_conv()
stm32_mdf_adc_stop_mdf()
  stm32_mdf_core_stop_mdf()
    pm_runtime_put_sync()
      <-- MDF powers off
                                  regmap_read(MDF_DFLTDR_REG) <-- bus abort
                                  complete(&adc->completion)

Because stm32_mdf_adc_single_conv() does not drain an in-flight
stm32_mdf_irq() after clearing MDF_DFLTIER_FTHIE_MASK (including on
start_conv failure, timeout, signal interruption, or when handle_errors runs
after complete()), CPU1 can perform MMIO accesses after pm_runtime_put_sync=
()
powers down the MDF domain.  An unprivileged user can also interrupt a read
and start a new one, allowing the stale IRQ to overwrite adc->buffer[] and
prematurely signal adc->completion.

[ ... ]

> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		*val =3D READ_ONCE(adc->sample_freq);
> +		if (!*val)
> +			return -EAGAIN;
> +
> +		return IIO_VAL_INT;

[Severity: Medium]
Will reading sampling_frequency, in_voltageX_scale, or single-ended
in_voltageX_offset always fail with -EAGAIN right after probe?

Neither stm32_mdf_adc_probe() nor stm32_mdf_adc_init() initializes
adc->sample_freq or adc->dflt_max before iio_device_register(), so retrying
the read will never succeed until userspace writes sampling_frequency or
triggers an in_voltageX_raw read.  This breaks IIO tools such as iio_info
that query scale, offset, and rate before reading samples; initializing the
default filter configuration during probe would avoid this.

[ ... ]

> +	if (flags & MDF_DFLTISR_FTHF_MASK) {
> +		unsigned int i, num_samples =3D 1;
> +
> +		if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave)
> +			num_samples =3D adc->mdf->nb_interleave;
> +
> +		/*
> +		 * Filter 0's FIFO holds the full scan in interleaved mode. Reading th=
e data
> +		 * register clears the IRQ status.
> +		 */
> +		for (i =3D 0; i < num_samples; i++)
> +			if (regmap_read(regmap, MDF_DFLTDR_REG, &adc->buffer[i]))
> +				goto handle_errors;
> +
> +		complete(&adc->completion);
> +	}

[Severity: Medium]
Can this loop pop from an empty RXFIFO in interleaved mode?

MDF_DFLTCR_FTH is never programmed, so MDF_DFLTISR_FTHF_MASK fires as soon =
as
the first word enters Filter 0's RXFIFO.  When interleaved filters have
different st,delay values (programmed per filter in
stm32_mdf_adc_apply_filters_config()) or sample different clock edges,
secondary filters can lag Filter 0, causing stm32_mdf_irq() to read
nb_interleave words before they arrive and fill adc->buffer[1..n] with stale
data.

[ ... ]

> +	if (num_ch) {
> +		/* Filter0 may have several channels in interleaved mode */
> +		if (num_ch > 1) {
> +			if (!MDF_IS_FILTER0(adc)) {
> +				dev_err(dev, "Too many channels for filter [%d]\n", adc->fl_id);
> +				return -EINVAL;
> +			} else if (num_ch !=3D adc->mdf->nb_interleave) {
> +				dev_err(dev, "Unexpected channels number for filter0: [%d]\n",
> +					num_ch);
> +				return -EINVAL;
> +			}
> +		}

[Severity: Medium]
Does nesting the num_ch !=3D adc->mdf->nb_interleave check inside if (num_c=
h)
and if (num_ch > 1) skip validation when interleaved Filter 0 has 0 or 1
channel nodes in devicetree?  Probe then succeeds with fewer channels than
the hardware interleaves into Filter 0's RXFIFO, hiding secondary channels =
in
direct mode and breaking scan alignment in buffered mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D7
