Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF33606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNpmfEbs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C22B10E501;
	Tue, 22 Dec 2026 15:11:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C22F10E501
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:11:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1CACD42EFF;
 Tue, 22 Dec 2026 15:11:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E325C1F000D9;
 Tue, 22 Dec 2026 15:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797952301;
 bh=E9oMe5FMDhotpAXf+2Tpogaf7ynT6dQ2v7wtF2tRMRM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fNpmfEbsGUBQk7hSJobWyP9DAaqyAbPjY3y4z2c+s1x2UWYHu69QZ5pvECncFBQ6Z
 BdVSQsCkvNQSzWc/89vgjTSAlucrAbW2PGAPrHVyNEnMYz8pHiiaDzIaXm11VUeX5o
 9jHOo4wvpOFdlT6saMyiHD9gWp0b04SDmgtJQCnksdvRnOi9mO7ueAJVr5CUqDJZWL
 Uusl4KfMC6GpfcoAvhHALjoO8Jufd7wdodmBjWR3zrhcEd8RIDJzFcaMTDMkbNTxvG
 A+odk0MqBf35UvL8UQr3JfcrkSloCXWLiQCqW3d2gBjeyE4TxN8i0D6MSh00UnusFB
 5PNtRHKLiiIjg==
Message-ID: <sashiko-outbox-284504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/ssd130x: Parameterize ssd132x family and fix
 SSD1322 support
To: "Fabio Piparo" <holofermes@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222145500.513462-3-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
 <20261222145500.513462-3-holofermes@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:11:40 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/ssd130x: row pitch mismatches SSD1322 4-pixel column
  window
- [Medium] drm/ssd130x: late dclk_div check in ssd1322_init() unbalances
  vcc_reg
- [Medium] drm/ssd130x: missing SSD132x DT properties in
  solomon,ssd132x.yaml
- [Low] drm/ssd130x: missing Fixes trailer for commit fdd591e00a9c
--

commit c63cfd409ef56fe28f9d9c6f9f5124ddaafe647d
Author: Fabio Piparo <holofermes@gmail.com>

> drm/ssd130x: Parameterize ssd132x family and fix SSD1322 support
>
> The SSD1322 has been in the match tables since commit fdd591e00a9c
> ("drm/ssd130x: Add support for the SSD132x OLED controller family") as
> a member of the ssd132x family, which was brought up on an SSD1327. The
> two controllers share the 4-bit grayscale pixel format and many opcodes,
> but the ssd132x path cannot produce an image on an SSD1322:
>
> - Command parameters travel on the data path, as on the SSD1351.
> - Several opcodes differ (display normal, multiplex ratio, contrast,
>   and precharge voltage).
> - Each column address covers four Segments instead of two, pixel data
>   requires a Write RAM command (0x5c), and pixel pairs pack
>   high-nibble first.
>
> Keep the SSD1322 in SSD132X_FAMILY, parameterize the shared ssd132x
> helpers through struct ssd130x_deviceinfo (keeping buffer sizing, pitch,
> and packing at two pixels per byte), apply col_offset to the column
> ranges, and add SSD1322 init and contrast helpers.
>
> The init sequence follows the Newhaven NHD-3.12-25664UCW2 datasheet,
> including its analog settings for the module, with the default display
> clock set in device_info, contrast applied through
> ssd1322_set_contrast(), and dual COM line mode enabled only up to 64
> rows per the datasheet.
>
> Signed-off-by: Fabio Piparo <holofermes@gmail.com>

[Severity: Low]
This fixes broken SSD1322 support originally introduced in commit
fdd591e00a9c ("drm/ssd130x: Add support for the SSD132x OLED controller
family").  Should this include:

  Fixes: fdd591e00a9c ("drm/ssd130x: Add support for the SSD132x OLED contr=
oller family")

> diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/=
ssd130x.c
> index c430146f05c33..7ed9d3bbcae19 100644
> --- a/drivers/gpu/drm/solomon/ssd130x.c
> +++ b/drivers/gpu/drm/solomon/ssd130x.c

[ ... ]

> @@ -579,6 +605,71 @@ static int ssd132x_init(struct ssd130x_device *ssd13=
0x)
>  	return ssd130x_run_cmd_seq(ssd130x, cmds);
>  }
> =20
> +static int ssd1322_set_contrast(struct ssd130x_device *ssd130x, u32 brig=
htness)
> +{
> +	return ssd130x_write_cmd(ssd130x, 2, SSD1322_SET_CONTRAST_CURRENT, brig=
htness);
> +}
> +
> +static int ssd1322_init(struct ssd130x_device *ssd130x)
> +{

[ ... ]

> +	if (!is_power_of_2(ssd130x->dclk_div) ||
> +	    ssd130x->dclk_div > SSD1322_CLOCK_DIV_MAX) {
> +		drm_err(&ssd130x->drm, "Invalid display clock divisor %u\n",
> +			ssd130x->dclk_div);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can validating dclk_div here cause an unbalanced regulator_disable() on
vcc_reg?

ssd130x_encoder_atomic_enable() calls ssd130x_power_on() before
device_info->init().  When ssd1322_init() returns -EINVAL,
ssd130x_encoder_atomic_enable() jumps to power_off and calls
ssd130x_power_off(), disabling vcc_reg while returning void so DRM still
treats the encoder as enabled.

On a later disable, unbind, or shutdown, ssd130x_encoder_atomic_disable()
calls ssd130x_power_off() a second time and triggers an unbalanced
regulator_disable() warning.  Validating dclk_div during ssd130x_probe()
(or tracking powered state in ssd130x_power_on()/ssd130x_power_off())
would avoid both the broken registration and the double disable.

> +	dclk =3D SSD130X_SET_CLOCK_DIV_SET(ilog2(ssd130x->dclk_div)) |
> +	       SSD130X_SET_CLOCK_FREQ_SET(ssd130x->dclk_frq);
> +
> +	cmds =3D (const u8[]) {
> +		/* Unlock the controller */
> +		2, SSD1322_SET_COMMAND_LOCK, 0x12,
> +		1, SSD13XX_DISPLAY_OFF,
> +		3, SSD132X_SET_COL_RANGE, ssd130x->col_offset,
> +		   ssd130x->col_offset + columns - 1,

[Severity: Medium]
Should solomon,col-offset, solomon,dclk-div, and solomon,dclk-frq be
added to Documentation/devicetree/bindings/display/solomon,ssd132x.yaml?

solomon,ssd132x.yaml only references solomon,ssd-common.yaml and sets
unevaluatedProperties: false, so dtbs_check rejects SSD132x nodes that
use these properties (such as a 256x64 Newhaven NHD-3.12-25664UCW2 panel
needing solomon,col-offset).  Their semantics also differ from
solomon,ssd1307fb.yaml: solomon,col-offset is in column-address units (4
pixels on SSD1322, 2 on SSD1325/SSD1327), and solomon,dclk-div on
SSD1322 expects a power of two up to 1024 rather than 1..16.

In addition, ssd130x->dclk_frq is passed to SSD130X_SET_CLOCK_FREQ_SET()
without checking that it fits in the 4-bit field (0..15), so larger
values silently wrap.

[ ... ]

> @@ -907,12 +1006,13 @@ static int ssd132x_update_rect(struct ssd130x_devi=
ce *ssd130x,
>  			       struct drm_rect *rect, u8 *buf,
>  			       u8 *data_array)
>  {
> -	unsigned int segment_width =3D SSD132X_SEGMENT_WIDTH;
> -	unsigned int col =3D rect->x1 / segment_width;
> +	unsigned int segment_width =3D ssd130x->device_info->segment_width;
> +	unsigned int col =3D ssd130x->col_offset + rect->x1 / segment_width;
>  	unsigned int row =3D rect->y1;
>  	unsigned int width =3D drm_rect_width(rect);
>  	unsigned int height =3D drm_rect_height(rect);
>  	unsigned int columns =3D DIV_ROUND_UP(width, segment_width);
> +	unsigned int pitch =3D DIV_ROUND_UP(width, SSD132X_PIXELS_PER_BYTE);

[ ... ]

>  	for (i =3D 0; i < height; i++) {
>  		/* Process pair of pixels and combine them into a single byte */
> -		for (j =3D 0; j < width; j +=3D segment_width) {
> +		for (j =3D 0; j < width; j +=3D SSD132X_PIXELS_PER_BYTE) {
>  			u8 n1 =3D buf[i * width + j];
> -			u8 n2 =3D buf[i * width + j + 1];
> +			u8 n2 =3D j + 1 < width ? buf[i * width + j + 1] : 0;
> =20
> -			data_array[array_idx++] =3D (n2 & 0xf0) | (n1 >> 4);
> +			if (ssd130x->device_info->nibble_hi_first)
> +				data_array[array_idx++] =3D (n1 & 0xf0) | (n2 >> 4);
> +			else
> +				data_array[array_idx++] =3D (n2 & 0xf0) | (n1 >> 4);
>  		}
>  	}
> =20
>  	/* Write out update in one go since horizontal addressing mode is used =
*/
> -	ret =3D ssd130x_write_data(ssd130x, data_array, columns * rows);
> -
> -	return ret;
> +	return ssd130x_write_data(ssd130x, data_array, pitch * rows);
>  }

[Severity: Medium]
Can pitch be one byte shorter than the SSD1322 column window when
width % 4 is 1 or 2?

On SSD1322, segment_width is 4 pixels (2 bytes per column address), so
ssd132x_set_col_range(ssd130x, col, columns) expects columns * 2 bytes
per row in horizontal addressing mode.  When solomon,width is not a
multiple of 4 (for example 258), ssd132x_fb_blit_rect() clamps rect->x2
to ssd130x->width, giving pitch =3D 129 bytes while the window expects 130.

Without padding the trailing 4-pixel column, the first byte of each
subsequent row lands in the second half of the previous row's last
column, shifting every following row left by 2 pixels.
ssd132x_clear_screen() has the same mismatch, leaving the trailing
height bytes of the window uncleared.

Padding each row to columns * (segment_width / SSD132X_PIXELS_PER_BYTE)
bytes would also require matching that row size when allocating
ssd130x_state->data_array in ssd132x_crtc_atomic_check().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222145500.5134=
62-1-holofermes@gmail.com?part=3D2
