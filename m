Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE92606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mnr4gkBa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE69E10E6B7;
	Thu, 31 Dec 2026 19:54:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A943110E6B7
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 19:54:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 34E91413E6;
 Thu, 31 Dec 2026 19:54:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE901F000D2;
 Thu, 31 Dec 2026 19:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798746880;
 bh=TPRCQWiDqsPxaCIC2Tl6i0epMtJvD6RG6kFJRazJjas=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=Mnr4gkBa8ppajpILC1Ljl5mzLw45kF06o5mtN+qKuqVIPWEELGfNE1eFSVgFt+l3p
 XtgXmR3yo6j8iS/KwrHWyFSS0CITD5R0Q72R5Sf+uGCQ6ji0eGh7heNE/mJQTKgCQG
 iEH7yExgxzGwwqZWXzAHzQeVMg7WmpfB0jFTBR1eZYCE+UBkIZfUCMTr+HJXXldjbS
 1/ROsxrzaY8CLZnfKJb/OLmzJrlcJK3uUbikS2+o+dHo3rYfHlIfsv0/5cbWCipzC1
 K5FMkEzxQ3g8uvLxCov8rlJRKfLfnPRZQMiUxT0MM6wBByCirG83zanxaB1CoU5NHL
 OkIkZc7c74CeA==
Date: Thu, 31 Dec 2026 19:54:24 +0000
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
Subject: Re: [PATCH v3 10/12] iio: adc: stm32-mdf: add dmic audio filter
 support
Message-ID: <20261231195424.4bfc66c4@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:15 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> Extend the MDF filter driver to support digital microphones and provide
> the interface required by an audio consumer.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> ---
>  drivers/iio/adc/stm32-mdf-adc.c       | 205 ++++++++++++++++++++++++++++++++--
>  include/linux/iio/adc/stm32-mdf-adc.h |  19 ++++
>  2 files changed, 216 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
> index 5add4ae8edf2..dcb4ddfb06b1 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c
> @@ -7,33 +7,45 @@
>  
>  #include <linux/array_size.h>
>  #include <linux/bitfield.h>
> +#include <linux/bits.h>
>  #include <linux/cleanup.h>
>  #include <linux/clk.h>
>  #include <linux/clk-provider.h>
> +#include <linux/completion.h>
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/device-id/of.h>
>  #include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/errno.h>
> +#include <linux/export.h>
> +#include <linux/fwnode.h>
> +#include <linux/iio/adc/stm32-mdf-adc.h>
>  #include <linux/iio/backend.h>
>  #include <linux/iio/buffer.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/kfifo_buf.h>
> -#include <linux/iio/sysfs.h>
As below. Seems likely this should never have been here.

>  #include <linux/iio/timer/stm32-lptim-trigger.h>
>  #include <linux/iio/timer/stm32-timer-trigger.h>
>  #include <linux/iio/trigger.h>
>  #include <linux/int_log.h>
>  #include <linux/interrupt.h>
> +#include <linux/ioport.h>
>  #include <linux/jiffies.h>
> +#include <linux/limits.h>
> +#include <linux/list.h>
> +#include <linux/math.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> -#include <linux/of.h>
That seems unlikely to be a result of changes to remove things.
>  #include <linux/of_platform.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm.h>
>  #include <linux/property.h>
>  #include <linux/regmap.h>
> -#include <linux/slab.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
>  #include <linux/types.h>

> +
> +/*
> + * IIO channel extended info used by the audio device IIO channel consumer.
> + * sub_channels_nb: provides the number of audio channels associated to the IIO channel.
> + */
> +static const struct iio_chan_spec_ext_info stm32_mdf_adc_audio_ext_info[] = {
> +	{
> +		.name = "sub_channels_nb",

Custom ABI must be accompanied by docs additions in Documentation/ABI/testing/...

> +		.shared = IIO_SHARED_BY_TYPE,
> +		.read = stm32_mdf_adc_audio_get_channels,
> +	},
> +	{},
> +};


