Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABF7606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQ+c7wDj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1ECA10E921;
	Tue, 15 Dec 2026 17:50:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E8D810E921
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:50:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43369625C7;
 Tue, 15 Dec 2026 17:50:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2751F00936;
 Tue, 15 Dec 2026 17:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357018;
 bh=e+wH2BTJ0LYf6M9C3sWbLctXG8WPHrXW4nm8n20WNlU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KQ+c7wDjSFvMhuDkLEr3NFklNog3SaWnwxPuK+yQYIxqqikvVNcj1Je7MzRSBnbon
 vAQ0Zi54ha255LZyqzPXvbV+XSKM3gYCe0d7Jkm6r8nh+ycL00QYsL7bMOAlA9Zo0A
 UpH1VsEDotmAffuj3YkKm3pC6xW2la6o6rVTTkz3CtkH5NZD6+NzCx1cXnxu6qP7/r
 T5PeQdn4F0z6XemLXSNtVnIazNGuXgxKq5IBv/A4s9H9m/vwY8S8hG+qPM9oHir2oj
 FPo8AAzwJy8DWV5tW8bjcUkrX3ejysJQtCw6Ct7YpE8yG2XlSW9f+C4/iYT3Jp1Yrw
 fhq6I8jyaNb2Q==
Message-ID: <sashiko-outbox-271183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/12] iio: adc: stm32-mdf: add digital filter device
 support
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-5-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-5-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:50:17 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: stm32-mdf: unvalidated st,cic-mode causes OOB array
  read
- [Low] iio: adc: stm32-mdf: missing bounds checks on st,sitf stream and
  st,delay
--

commit 14a5ea48ecb568159eb805b0cec8880c6a28dec2
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add digital filter device support

This commit introduces the STM32 MDF digital filter platform driver, its
register map, and Devicetree property parsing for filter configuration and
bitstream matrix (BSMX) routing.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> new file mode 100644
> index 0000000000000..e906bf7272573
> --- /dev/null
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> +static int stm32_mdf_get_filters_config(struct device *dev, struct stm32=
_mdf_adc *adc)
> +{
> +	int i, ret;
> +	u32 val;
> +
> +	ret =3D device_property_read_u32(dev, "st,cic-mode", &val);
> +	if (ret) {
> +		dev_err(dev, "Could not get cic filter mode: %d\n", ret);
> +		return ret;
> +	}
> +	adc->cicmode =3D val;

[Severity: Medium]
Should st,cic-mode be range-checked here before storing it in adc->cicmode?

The binding limits st,cic-mode to 0..5.  Later in commit "iio: adc:
stm32-mdf: configure cic filters and sample rates",
stm32_mdf_adc_get_cic_decim() indexes the 6-element array
stm32_mdf_cic_max_decim_sitf[] with adc->cicmode, reading out of bounds.

[ ... ]

> +	if (device_property_present(dev, "st,delay")) {
> +		ret =3D device_property_read_u32(dev, "st,delay", &val);
> +		if (ret) {
> +			dev_err(dev, "Could not get filter delay: %d\n", ret);
> +			return ret;
> +		}
> +		adc->delay =3D val;
> +	}

[ ... ]

> +	stream =3D args.args[0];
> +
> +	/* Retrieve SITF data from the firmware node. */
> +	ret =3D stm32_mdf_get_sitf(dev, adc, sitf_node);
> +	fwnode_handle_put(sitf_node);
> +	if (ret)
> +		return ret;
> +
> +	bsmx =3D adc->sitf->id * 2 + stream;
> +
> +	dev_dbg(dev, "Digital filter [%d] linked to sitf [%d]\n", adc->fl_id, a=
dc->sitf->id);
> +
> +	/* Only support BSMX filter source right now */
> +	adc->datsrc =3D STM32_MDF_DATSRC_BSMX;
> +
> +	/* Configure BSMXCR */
> +	ret =3D regmap_update_bits(adc->regmap, MDF_BSMXCR_REG, MDF_BSMXCR_BSSE=
L_MASK,
> +				 FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx));

[Severity: Low]
Should the st,sitf stream argument be checked against 0..1 before
computing bsmx?

An out-of-range stream value silently selects a different serial
interface's bitstream in adc->sitf->id * 2 + stream, or truncates in
FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx).

Similarly, st,delay above 127 (FIELD_MAX(MDF_DLYCR_SKPDLY_MASK)) is
accepted here and silently truncated when written to MDF_DLYCR_REG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D5
