Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD6F606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV+mHG+R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 565E810E142;
	Thu, 31 Dec 2026 19:50:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F33A10E142
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 19:50:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D2F0B414F7;
 Thu, 31 Dec 2026 19:50:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFAEB1F000D0;
 Thu, 31 Dec 2026 19:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798746625;
 bh=/h7z2YXVTYdyKcfooRqGjT439ze25awQ8/bIBXb765k=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=AV+mHG+RrPtrdog9gWIsC82Os5rEYLwI7gvkis7cu/BP7CWCyWtV2JhuJBPOcY6tk
 e98mRl09M+DWqxr53r689/fA8gY0ei4bMRXQJIGTtu1xdir+wICI1OkdyBQ3kpVnV0
 s5fWf/UVw2dkWPOUmTbmwBOZcW4lLqi3Bg8XJqasVcV1iob0QnBngtsUQc6kwY9a+U
 B1aaNsXUwyXUDoThANd3pcEwKwaYhGNoITobv9fI0cudCPrQM2ozlixi/gthausulE
 vkgCGKLlieuM1LYJdXQnAzKwDprrHsVUDNdDOktQ1cKlQhr9bjzRPumYuxMBMJgSHk
 85kxsYvIl/FqQ==
Date: Thu, 31 Dec 2026 19:50:10 +0000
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
Subject: Re: [PATCH v3 08/12] iio: adc: stm32-mdf: add dma buffered
 acquisition support
Message-ID: <20261231195010.73d232cd@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:13 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> Add optional cyclic DMA acquisition with buffer enable and disable
> operations. Push completed DMA scans to the IIO buffer or deliver periods
> to a registered consumer callback.
> 
> Add the buffer watermark callback to size a cyclic DMA buffer with two
> periods. Limit the requested watermark to the available buffer capacity
> and reject invalid scan sizes.
> 
> Set up analog IIO buffers when DMA is available, retaining direct-only
> operation without DMA. Keep internal TRGO triggering for synchronized
> and interleaved acquisition.
> 
> Stop active buffers during system suspend and restore their configuration
> and acquisition on resume. External timer trigger support follows in a
> separate commit.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
A couple of quick comments as I'm running out time for 2026 ;)

> +
> +static int stm32_mdf_adc_predisable(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int i = 0;
> +
> +	stm32_mdf_adc_stop_conv(indio_dev);
> +
> +	stm32_mdf_adc_dma_stop(indio_dev);
> +
> +	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
> +			  MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
> +
> +	stm32_mdf_adc_stop_mdf(indio_dev);
> +
> +	while (i < indio_dev->num_channels && adc->channels[i].backend) {
> +		iio_backend_disable(adc->channels[i].backend);
> +		i++;

Smells more like a for loop with early exit.  Brings i to local scope.

	for (int i = 0; i < indio_dev->num_channels; i++) {
		if (!adc->channels[i].backend)
			break;

Same applies in other locations.

> +	}
> +
> +	return 0;
> +}

> @@ -1499,10 +1805,64 @@ static void stm32_mdf_adc_remove(struct platform_device *pdev)
>  	}
>  }
>  
> +static int stm32_mdf_adc_suspend(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int ret = 0;
> +
> +	if (iio_buffer_enabled(indio_dev))
> +		ret = stm32_mdf_adc_predisable(indio_dev);
> +
> +	regcache_cache_only(adc->regmap, true);
> +	regcache_mark_dirty(adc->regmap);
> +
> +	return ret;
> +}
> +
> +static int stm32_mdf_adc_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +	int ret;
> +
> +	regcache_cache_only(adc->regmap, false);
> +	ret = regcache_sync(adc->regmap);

This stuff feels independent of dma buffered support.
perhaps introduce it earlier.

> +
> +	if (!ret && iio_buffer_enabled(indio_dev)) {
This might make sense in later patches but for now

	if (ret)
		return ret;

	if (iio_buffer_enabled()...

> +		/* Issue TRGO once all filters have resumed and are armed */
> +		adc->resume_trgo = true;
> +		ret = stm32_mdf_adc_postenable(indio_dev);
> +		if (ret)
> +			adc->resume_trgo = false;
> +	}
> +
> +	return ret;
> +}


