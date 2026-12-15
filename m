Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219A1606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD63zH9F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E57C10E919;
	Tue, 15 Dec 2026 17:53:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71D2610E2F3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:53:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E8E7E625B3;
 Tue, 15 Dec 2026 17:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533B21F00936;
 Tue, 15 Dec 2026 17:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357231;
 bh=FR2DbEXWsdzSSta7gIRCHeSen0CTraud6gHCvGdNH0U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LD63zH9FMBBkTZKlHCMrtxUuZgYj/j0AcdA0FsaeOKIBrRZs9MHua4b98ZvZB/p1W
 6IxGiOT0WN/w3NIKLsR9kONqzbuZSJriSb7MHQLb1pfrE2W5yQM0RMvRO0Ybfa1EOW
 LlGqI7C+jHV3SAQH+ETVcHDQ0vf2xMbCTF7fumivI/rQRiZO0Y4k9pfxZhKoSL+CGm
 6wOzocUbvLYm6eT2GtwgRCMjzSKn6eYjj+LQA6dMkEsq0NnYz1n1i3SxwTJuiYkECF
 uJrzXliFQH8jfzYX7wMP9qFA967oJkGM0RgAhRgHI3t8pDZYBa9byOIuDJdkZrM6H/
 R/7M0u3QSNYdw==
Message-ID: <sashiko-outbox-271188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/12] iio: adc: stm32-mdf: configure cic filters and
 sample rates
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-6-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-6-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:53:50 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iio: adc: stm32-mdf: external CCK input rejected in
  mdf_adc_set_samp_freq()
- [Medium] iio: adc: stm32-mdf: restore_cck bypasses kclk exclusivity
  for active channels
- [Medium] iio: adc: stm32-mdf: OOB read from unvalidated st,cic-mode in
  get_cic_decim()
- [Medium] iio: adc: stm32-mdf: unsynchronized clock reads in
  get_fproc() and get_cck()
- [Low] iio: adc: stm32-mdf: 32-bit overflow in delta_ppm in
  mdf_adc_set_samp_freq()
--

commit 28fd8890dc733bd5083997a2404440981bfbabee
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: configure cic filters and sample rates

This commit adds CIC and reshape filter configuration, gain scaling, and
sample-rate calculation to the STM32 MDF ADC driver, along with a core
helper to compute the processing clock frequency.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> index e906bf7272573..f4435856de1a3 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> @@ -283,6 +329,309 @@ static struct stm32_mdf_adc *stm32_mdf_get_filter_b=
y_handle(struct stm32_mdf *md

[ ... ]

> +static int stm32_mdf_adc_get_cic_decim(struct stm32_mdf_adc *adc, unsign=
ed int decim)
> +{
> +	unsigned int decim_cic =3D decim;
> +
> +	if (!adc->rsflt_bypass) {
> +		/* Check if total decimation factor is a multiple of reshape filter de=
cimation */
> +		if (decim % MDF_RSFLT_DECIM_RATIO) {
> +			dev_err(adc->dev, "Total decimation factor [%u] not a multiple of %u\=
n",
> +				decim, MDF_RSFLT_DECIM_RATIO);
> +			return -EINVAL;
> +		}
> +		decim_cic =3D decim / MDF_RSFLT_DECIM_RATIO;
> +	}
> +
> +	if (decim_cic < MDF_DFLTCICR_MCICD_MIN ||
> +	    decim_cic > stm32_mdf_cic_max_decim_sitf[adc->cicmode]) {
> +		dev_err(adc->dev, "Decimation factor [%u] out of range for CIC filter =
order [%u]\n",
> +			decim_cic, adc->cicmode);
> +		return -EINVAL;
> +	}
> +
> +	return decim_cic;
> +}

[Severity: Medium]
Can adc->cicmode index past the end of stm32_mdf_cic_max_decim_sitf[]?

stm32_mdf_get_filters_config() stores the raw u32 "st,cic-mode" DT property
into adc->cicmode without checking that it is less than
ARRAY_SIZE(stm32_mdf_cic_max_decim_sitf).  A malformed DT with
st,cic-mode >=3D 6 causes an out-of-bounds read here, and if that value is =
at
least decim_cic, stm32_mdf_adc_set_filters_config() then runs while
(i < order) with signed int i, risking integer overflow and a soft lockup.
Range-checking "st,cic-mode" in stm32_mdf_get_filters_config() would
prevent both.

[ ... ]

> +static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_de=
v)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev);
> +	struct device *dev =3D &indio_dev->dev;
> +	unsigned long decim_ratio;
> +	unsigned long delta, delta_ppm, sck_freq, sample_freq;
> +	unsigned long cck_expected_freq =3D stm32_mdf_core_get_cck(adc->mdf);
> +	bool restored =3D false;
> +	u64 nbdis;
> +	int decim_cic, ret;
> +
> +retry:
> +	sck_freq =3D clk_get_rate(adc->sitf->sck);
> +	if (!sck_freq) {
> +		dev_err(dev, "Unexpected serial clock frequency: 0Hz\n");
> +		ret =3D -EINVAL;
> +		goto err;
> +	}
> +
> +	/* A changed CCK can make an otherwise valid sample rate unusable. */
> +	if (cck_expected_freq && sck_freq !=3D cck_expected_freq) {
> +		dev_dbg(dev, "Wrong sck_freq [%lu]Hz. Expected [%lu]Hz.\n",
> +			sck_freq, cck_expected_freq);
> +		ret =3D STM32_MDF_ERR_SCK_FREQ;
> +		goto restore_cck;
> +	}

[Severity: Medium]
Does this reject filters clocked by an external CCK input when the other
CCK pin is configured as an internal output at a different rate?

stm32_mdf_core_register_clock_provider() configures CCK0 and CCK1
directions independently, while stm32_mdf_core_get_cck() returns a single
MDF-wide priv->cck_freq_actual without checking whether adc->sitf->sck is
parented to an internal CCK output.  For a filter driven by an external CCK
input at a different frequency, sck_freq !=3D cck_expected_freq jumps to
restore_cck, retries once (since stm32_mdf_core_restore_cck() cannot change
the external clock), and fails with -EINVAL.

[ ... ]

> +	delta =3D abs(sck_freq - (decim_ratio * sample_freq));
> +	delta_ppm =3D (1000000 * delta) / sck_freq;

[Severity: Low]
Can 1000000 * delta overflow on 32-bit architectures?

Since delta is an unsigned long, multiplying by 1000000 wraps modulo 2^32
for any delta >=3D 4295 Hz, reporting a wrong ppm value and potentially
suppressing the > 1000 ppm warning.  stm32_mdf_core_cck_dividers() already
avoids this with div64_ul(1000000ULL * delta, ...).

[ ... ]

> +restore_cck:
> +	if (restored) {
> +		dev_err(dev, "Wrong clock configuration after recovery [0x%x]\n", ret);
> +		return -EINVAL;
> +	}
> +
> +	ret =3D stm32_mdf_core_restore_cck(adc->mdf);
> +	if (!ret) {
> +		restored =3D true;
> +		goto retry;
> +	}

[Severity: Medium]
Can stm32_mdf_core_restore_cck() change priv->kclk while another filter
channel is actively capturing?

stm32_mdf_core_start_mdf() acquires clk_rate_exclusive_get(priv->kclk) once
when ++priv->n_active_ch =3D=3D 1.  stm32_mdf_core_restore_cck() does not h=
old
priv->state_lock or check priv->n_active_ch, and calls clk_set_rate() on
the same priv->kclk handle:

CPU0 (filter A)                   CPU1 (filter B)
stm32_mdf_core_start_mdf()
  mutex_lock(&priv->state_lock)
  ++priv->n_active_ch =3D=3D 1
  clk_rate_exclusive_get(kclk)
  mutex_unlock(&priv->state_lock)
  /* filter A capturing */
                                  mdf_adc_set_samp_freq()
                                    stm32_mdf_core_restore_cck()
                                      clk_set_rate(priv->kclk, ...)
                                        clk_core_rate_unprotect()
                                        clk_core_set_rate_nolock()
                                          <-- changes active kclk

Because clk_set_rate() temporarily unprotects clk->core when called through
the handle holding exclusive_count, it bypasses the active channel's rate
exclusivity and changes fproc and internal CCK mid-capture, corrupting
filter A's sample rate.  This also races with stm32_mdf_core_start_mdf()
and stm32_mdf_core_stop_mdf() without priv->state_lock, and because kclk
exclusivity is not held across mdf_adc_set_samp_freq(), another consumer
can alter kclk between validation and channel startup.

> diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf=
-core.c
> index 19d93e44634ff..d3f5ea01dc8c7 100644
> --- a/drivers/iio/adc/stm32-mdf-core.c
> +++ b/drivers/iio/adc/stm32-mdf-core.c
> @@ -230,6 +230,23 @@ unsigned long stm32_mdf_core_get_cck(struct stm32_md=
f *mdf)
>  }
>  EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_get_cck, "stm32-mdf-adc");
> =20
> +int stm32_mdf_core_get_fproc(struct stm32_mdf *mdf, unsigned long *fproc)
> +{
> +	struct stm32_mdf_priv *priv =3D to_stm32_mdf_priv(mdf);
> +	unsigned int val, procdiv;
> +	int ret;
> +
> +	ret =3D regmap_read(priv->regmap, MDF_CKGCR_REG, &val);
> +	if (ret)
> +		return ret;
> +
> +	procdiv =3D FIELD_GET(MDF_CKG_PROCDIV_MASK, val) + 1;
> +	*fproc =3D DIV_ROUND_CLOSEST(clk_get_rate(priv->kclk), procdiv);
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_get_fproc, "stm32-mdf-adc");

[Severity: Medium]
Can stm32_mdf_core_get_fproc() compute a torn fproc when kclk or PROCDIV
changes concurrently?

regmap_read() and clk_get_rate(priv->kclk) run as two unsynchronized steps,
while stm32_mdf_core_cck_divider_set_rate() updates PROCDIV in
MDF_CKGCR_REG under CCF prepare_lock without a lock shared with readers:

CPU0                              CPU1
stm32_mdf_core_get_fproc()
  regmap_read(..., MDF_CKGCR_REG)
  /* reads old PROCDIV */
                                  clk_set_rate(kclk, ...)
                                    /* updates kclk rate */
                                    stm32_mdf_core_cck_divider_set_rate()
                                      regmap_update_bits(MDF_CKGCR_REG)
  clk_get_rate(priv->kclk)
  /* reads new kclk */
  *fproc =3D DIV_ROUND_CLOSEST(...) <-- torn fproc value

In mdf_adc_set_samp_freq(), sck_freq and fproc are also sampled in separate
unlocked steps, so stm32_mdf_adc_check_clock_config() can compare clock
rates from different configurations and accept an out-of-spec Fproc/Fsck
ratio or spuriously reject setup.  Separately, stm32_mdf_core_get_cck()
reads priv->cck_freq_actual without synchronization against writes in
stm32_mdf_core_cck_divider_set_rate(), and mdf_adc_set_samp_freq() caches
cck_expected_freq once before retry so a concurrent update is not re-read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D6
