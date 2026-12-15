Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02ABA606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDt6AojA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64F6310ED62;
	Tue, 15 Dec 2026 17:51:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 278DC10ED6A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:51:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A0436625C7;
 Tue, 15 Dec 2026 17:51:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D1D1F00936;
 Tue, 15 Dec 2026 17:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357060;
 bh=/cSCxBtkW8fd9FnRvRw7MGkCyTOTUqB3eRwvPsMoTuI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HDt6AojAlGdPpNrjq6wQbHo3vGl7fNqnHcax7oZ+1K3iiibBEsMPzWAsQIToIlDOR
 3D5t1U8GZhRZy5w6nvaPJfI2dPxpWKrwj4jZT4xTHIXO5tXVDY977LjC/H7QM1A6SS
 lGbrcGl9Ln8ECeFefClWzCslHtU0InQFpOPFBjUXdItEH89HplRVMrw4/8nMVK++QL
 5DazbY74L8Sy8Cw/YPoDfEKVBYRG5XQv6ixsMhxsNV1/vIYL1dbZ3qr55co0JB7kVG
 K73BNg9yUsW8kJf95en3OYaPukznMupnNuwQFZCTt6O8pYwm4S/otOdHcIm9o8kqJ+
 UjEA5T2uDiVPA==
Message-ID: <sashiko-outbox-271184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:50:59 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iio: adc: stm32-mdf: unused static
  stm32_mdf_core_configure_interleave()
- [Medium] iio: adc: stm32-mdf: bad resume order and rollback in
  stm32_mdf_core_resume()
- [Medium] iio: adc: stm32-mdf: no poll on MDF_CKG_ACTIVE in
  stm32_mdf_core_start_mdf()
- [Low] iio: adc: stm32-mdf: mix guard(mutex) and goto in
  stm32_mdf_core_start_mdf()
--

commit 8fa69cd3bcdb9b0ea488f5d62c006376e7705201
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add core registration

This commit adds the STM32 MDF core platform driver to manage the shared
register bank, kernel clock, reset, and power management resources on
STM32MP2, and populates its child filter devices.

> diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf=
-core.c
> new file mode 100644
> index 0000000000000..3a66a86f0aef3
> --- /dev/null
> +++ b/drivers/iio/adc/stm32-mdf-core.c

[ ... ]

> +int stm32_mdf_core_start_mdf(struct stm32_mdf *mdf)
> +{
> +	struct stm32_mdf_priv *priv =3D to_stm32_mdf_priv(mdf);
> +	struct device *dev =3D priv->dev;
> +	unsigned int val;
> +	int ret;
> +
> +	guard(mutex)(&priv->state_lock);
> +	if (++priv->n_active_ch =3D=3D 1) {
> +		ret =3D pm_runtime_resume_and_get(dev);
> +		if (ret < 0)
> +			goto err;
> +
> +		/* Enable PROCDIV and CCKDIV clock dividers */
> +		ret =3D regmap_set_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
> +		if (ret < 0)
> +			goto pm_put;
> +
> +		/* Read the live CKGACTIVE bit without changing the cached configurati=
on. */
> +		ret =3D regmap_read_bypassed(priv->regmap, MDF_CKGCR_REG, &val);
> +		if (ret)
> +			goto disable_ckg;
> +		if (!(val & MDF_CKG_ACTIVE)) {
> +			ret =3D -EINVAL;
> +			dev_err(dev, "MDF clock not active\n");
> +			goto disable_ckg;
> +		}

[Severity: Medium]
Can this single readback of MDF_CKG_ACTIVE race with clock-domain
synchronization and fail spuriously with -EINVAL?

In drivers/clk/stm32/clk-stm32mp25.c, the bus clock (ck_icn_p_mdf1) and
kernel clock (ck_ker_mdf1) come from separate domains (ICN_LS_MCU and
FLEXGEN_23).  If MDF_CKG_ACTIVE has not synchronized back to the APB
domain by the first read, channel startup fails.

Polling MDF_CKG_ACTIVE with a bounded timeout (for example via
read_poll_timeout() around regmap_read_bypassed()) would avoid this.

> +
> +		ret =3D clk_rate_exclusive_get(priv->kclk);
> +		if (ret)
> +			goto disable_ckg;
> +	}
> +
> +	return 0;
> +
> +disable_ckg:
> +	regmap_clear_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
> +pm_put:
> +	pm_runtime_put_sync(dev);
> +err:
> +	priv->n_active_ch--;
> +
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but stm32_mdf_core_start_mdf() mixes guard(mutex) with
goto-based error unwinding.  Either using explicit mutex_lock() and
mutex_unlock() here or moving the inner startup sequence into a helper
would follow the Cleanup API convention against mixing the two.

[ ... ]

> +static int stm32_mdf_core_configure_interleave(struct stm32_mdf_priv *pr=
iv)
> +{
> +	struct device *dev =3D priv->dev;
> +	u32 count;
> +	int ret;
> +
> +	if (!device_property_present(dev, "st,interleave"))
> +		return 0;

[Severity: Medium]
Does defining static stm32_mdf_core_configure_interleave() with no callers
in this commit break -Werror builds (-Wunused-function) and bisectability?

stm32_mdf_core_probe() does not call it here, leaving st,interleave
unparsed until commit "iio: adc: stm32-mdf: provide cck clocks" adds the
call.  Calling it in this commit or deferring the helper until that patch
would keep this commit building cleanly on its own.

[ ... ]

> +static int stm32_mdf_core_resume(struct device *dev)
> +{
> +	struct stm32_mdf *mdf =3D dev_get_drvdata(dev);
> +	struct stm32_mdf_priv *priv =3D to_stm32_mdf_priv(mdf);
> +	int ret;
> +
> +	ret =3D pinctrl_pm_select_default_state(dev);
> +	if (ret) {
> +		dev_err(dev, "Failed to set pins default state: %d\n", ret);
> +		goto out_runtime;
> +	}
> +
> +	regcache_cache_only(priv->regmap, false);
> +	ret =3D regcache_sync(priv->regmap);
> +	if (ret) {
> +		dev_err(dev, "Failed to sync cache: %d\n", ret);
> +		goto err_cache;
> +	}
> +
> +	return pm_runtime_force_resume(dev);
> +
> +err_cache:
> +	regcache_cache_only(priv->regmap, true);
> +	regcache_mark_dirty(priv->regmap);
> +	pinctrl_pm_select_sleep_state(dev);
> +out_runtime:
> +	pm_runtime_force_resume(dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Should stm32_mdf_core_resume() call pm_runtime_force_resume() before
regcache_sync() and avoid calling it on the error paths?

stm32_mdf_core_suspend() calls pm_runtime_force_suspend() first, then sets
sleep pinctrl and cache-only regmap, but resume does not invert that
order.  With a genpd power domain attached, genpd_finish_resume() skips
genpd_start_dev() while runtime-suspended, so MMIO writes happen too early.

On failure in pinctrl_pm_select_default_state() or regcache_sync(),
out_runtime still calls pm_runtime_force_resume() while leaving regmap
cache-only.  Later stm32_mdf_core_start_mdf() calls then write
MDF_CKG_CKGDEN only to cache and fail with -EINVAL on MDF_CKG_ACTIVE.

Conversely, if pm_runtime_force_resume() fails on the normal path,
regcache and pinctrl are left active with no rollback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D2
