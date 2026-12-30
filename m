Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0321606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SOWPlp35
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30DEF10E0EF;
	Wed, 30 Dec 2026 15:56:40 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 477F310E0EF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:56:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E273F4E400AD;
 Wed, 30 Dec 2026 15:56:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9877A604C9;
 Wed, 30 Dec 2026 15:56:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 463F011550051; Wed, 30 Dec 2026 16:56:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798646185; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=ueb1fqQWZeUVFOVVG5Ezty+gIdvOB59jn51CpqSh2Dw=;
 b=SOWPlp35kFh1+i0LvYehC169uVkc9/KPTrCfgtJWC5LyR9qsmsJpWcElHU3ORMY1u1Atwn
 ccHsK0q2bAQlNK/VZ4dSgzT4qq2Fr6ZLjZdaEtvUEnp7wCocZpjtoGf4VzGoYJJ6l/NYqY
 40fNZ6x7cAtcjB8CTRkwG+zKME7TLVctCY98BELPQRlhHGeW0905Y/r0/HWLL1qrGN1773
 DVq6pIhAvWda1yZxKhipCs5LiRMFpinskhU6fILMIgxkbfBu1RIbFvpfT/fBln5f881AiP
 30b1JT89TDd3Z3i/6qEu49Yvx6Gnt80pLXdd2StCS9KmRF0xG2Nh/OoALbCjSw==
Message-ID: <5936f141-20f4-4bd0-a667-31bb92bf73b6@bootlin.com>
Date: Wed, 30 Dec 2026 16:56:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] drm/vkms: Add KUnit tests for packed RGB writeback
 conversions
To: ssaha2000@gmail.com, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
 <20261225-rgb565-test-v3-1-9415d61c3173@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261225-rgb565-test-v3-1-9415d61c3173@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 26/12/2026 à 00:16, Sidharth Saha via B4 Relay a écrit :
> From: Sidharth Saha <ssaha2000@gmail.com>
> 
> Add a table-driven test for the RGB565, BGR565, RGB332 and BGR233
> writeback conversions. Each row names the converter, its input and the
> expected packed value, so a new format only needs new rows.
> 
> The RGB565 rounding fixed in commit ab87f558dcfb ("drm/vkms: Fix RGB565
> pixel conversion") was lost once in a refactor and restored by
> commit 13d8b253a899 ("drm/vkms: make argb_u16_to_RGB565 round
> resulting values"). The below-step and above-step rows guard it.
> 
> Make the four converters visible to KUnit.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
> ---
>   drivers/gpu/drm/vkms/tests/vkms_format_test.c | 89 +++++++++++++++++++++++++++
>   drivers/gpu/drm/vkms/vkms_formats.c           | 12 ++--
>   drivers/gpu/drm/vkms/vkms_formats.h           |  4 ++
>   3 files changed, 101 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> index bbb1ad18c99f..0cbd524711c2 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> @@ -265,8 +265,97 @@ KUNIT_ARRAY_PARAM(yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_cases,
>   		  vkms_format_test_yuv_u16_to_argb_u16_case_desc
>   );
>   
> +struct packed_write_case {
> +	const char *name;
> +	void (*write)(u8 *out, const struct pixel_argb_u16 *in);

Why not pixel_write_t type?

> +	struct pixel_argb_u16 in;
> +	u16 expected;
> +	size_t width;
> +};
> +
> +static const struct packed_write_case packed_write_cases[] = {
> +	{ "RGB565/zero", argb_u16_to_RGB565,
> +	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x0000, 2 },
> +	{ "RGB565/max", argb_u16_to_RGB565,
> +	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xffff, 2 },
> +	{ "RGB565/midpoint", argb_u16_to_RGB565,	/* r=16, g=32, b=16 */
> +	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x8410, 2 },
> +	{ "RGB565/below-step", argb_u16_to_RGB565,	/* r=0, g=0, b=0 */
> +	  { .a = 0xffff, .r = 1057, .g = 0, .b = 0 }, 0x0000, 2 },
> +	{ "RGB565/above-step", argb_u16_to_RGB565,	/* r=1, g=0, b=0 */
> +	  { .a = 0xffff, .r = 1058, .g = 0, .b = 0 }, 0x0800, 2 },
> +	{ "RGB565/distinct", argb_u16_to_RGB565,	/* r=31, g=32, b=0 */
> +	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0xfc00, 2 },
> +	{ "BGR565/zero", argb_u16_to_BGR565,
> +	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x0000, 2 },
> +	{ "BGR565/max", argb_u16_to_BGR565,
> +	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xffff, 2 },
> +	{ "BGR565/midpoint", argb_u16_to_BGR565,	/* r=16, g=32, b=16 */
> +	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x8410, 2 },
> +	{ "BGR565/below-step", argb_u16_to_BGR565,	/* r=0, g=0, b=0 */
> +	  { .a = 0xffff, .r = 1057, .g = 0, .b = 0 }, 0x0000, 2 },
> +	{ "BGR565/above-step", argb_u16_to_BGR565,	/* r=1, g=0, b=0 */
> +	  { .a = 0xffff, .r = 1058, .g = 0, .b = 0 }, 0x0001, 2 },
> +	{ "BGR565/distinct", argb_u16_to_BGR565,	/* r=31, g=32, b=0 */
> +	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0x041f, 2 },
> +	{ "RGB332/zero", argb_u16_to_RGB332,
> +	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x00, 1 },
> +	{ "RGB332/max", argb_u16_to_RGB332,
> +	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xff, 1 },
> +	{ "RGB332/red-only", argb_u16_to_RGB332,
> +	  { .a = 0xffff, .r = 0xffff, .g = 0, .b = 0 }, 0xe0, 1 },
> +	{ "RGB332/green-only", argb_u16_to_RGB332,
> +	  { .a = 0xffff, .r = 0, .g = 0xffff, .b = 0 }, 0x1c, 1 },
> +	{ "RGB332/blue-only", argb_u16_to_RGB332,
> +	  { .a = 0xffff, .r = 0, .g = 0, .b = 0xffff }, 0x03, 1 },
> +	{ "RGB332/midpoint", argb_u16_to_RGB332,	/* r=4, g=4, b=2 */
> +	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x92, 1 },
> +	{ "RGB332/steps-1", argb_u16_to_RGB332,	/* r=1, g=0, b=0 */
> +	  { .a = 0xffff, .r = 4682, .g = 4681, .b = 10922 }, 0x20, 1 },
> +	{ "RGB332/steps-2", argb_u16_to_RGB332,	/* r=0, g=1, b=1 */
> +	  { .a = 0xffff, .r = 4681, .g = 4682, .b = 10923 }, 0x05, 1 },
> +	{ "RGB332/round-trip", argb_u16_to_RGB332,	/* r=4, g=5, b=2 */
> +	  { .a = 0xffff, .r = 37449, .g = 46811, .b = 43690 }, 0x96, 1 },
> +	{ "RGB332/distinct", argb_u16_to_RGB332,	/* r=7, g=4, b=0 */
> +	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0xf0, 1 },
> +	{ "BGR233/zero", argb_u16_to_BGR233,
> +	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x00, 1 },
> +	{ "BGR233/max", argb_u16_to_BGR233,
> +	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xff, 1 },
> +	{ "BGR233/red-only", argb_u16_to_BGR233,
> +	  { .a = 0xffff, .r = 0xffff, .g = 0, .b = 0 }, 0x07, 1 },
> +	{ "BGR233/green-only", argb_u16_to_BGR233,
> +	  { .a = 0xffff, .r = 0, .g = 0xffff, .b = 0 }, 0x38, 1 },
> +	{ "BGR233/blue-only", argb_u16_to_BGR233,
> +	  { .a = 0xffff, .r = 0, .g = 0, .b = 0xffff }, 0xc0, 1 },
> +	{ "BGR233/midpoint", argb_u16_to_BGR233,	/* r=4, g=4, b=2 */
> +	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0xa4, 1 },
> +	{ "BGR233/steps-1", argb_u16_to_BGR233,	/* r=1, g=0, b=0 */
> +	  { .a = 0xffff, .r = 4682, .g = 4681, .b = 10922 }, 0x01, 1 },
> +	{ "BGR233/steps-2", argb_u16_to_BGR233,	/* r=0, g=1, b=1 */
> +	  { .a = 0xffff, .r = 4681, .g = 4682, .b = 10923 }, 0x48, 1 },
> +	{ "BGR233/round-trip", argb_u16_to_BGR233,	/* r=4, g=5, b=2 */
> +	  { .a = 0xffff, .r = 37449, .g = 46811, .b = 43690 }, 0xac, 1 },
> +	{ "BGR233/distinct", argb_u16_to_BGR233,	/* r=7, g=4, b=0 */
> +	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0x27, 1 },
> +};
> +
> +KUNIT_ARRAY_PARAM_DESC(packed_write, packed_write_cases, name);
> +
> +static void vkms_format_test_argb_u16_to_packed(struct kunit *test)
> +{
> +	const struct packed_write_case *c = test->param_value;
> +	__le16 expected = cpu_to_le16(c->expected);
> +	u8 out[2] = {};

Sashiko is right here, can you cange it to u16 out[1] = {}?

With this change:

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

This also raise the question about alignment in other callers of the 
argb_u16_to* functions, at first glance it seems that nothing grantee 
any alignment for the output buffer.

If you are looking for an other contribution, you can take a look at this :)

> +
> +	c->write(out, &c->in);
> +
> +	KUNIT_EXPECT_MEMEQ(test, out, &expected, c->width);
> +}
> +
>   static struct kunit_case vkms_format_test_cases[] = {
>   	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
> +	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_packed, packed_write_gen_params),
>   	{}
>   };
>   
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index 9baf88d209b2..79e99c330533 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -693,7 +693,7 @@ static void argb_u16_to_channels(u16 *out_r, u16 *out_g, u16 *out_b, u16 *out_a,
>   		*out_a = u16_to_channel(a_size, in_pixel->a);
>   }
>   
> -static void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
> +VISIBLE_IF_KUNIT void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
>   {
>   	__le16 *pixel = (__le16 *)out_pixel;
>   	u16 r, g, b;
> @@ -702,8 +702,9 @@ static void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
>   
>   	*pixel = cpu_to_le16(r << 11 | g << 5 | b);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_RGB565);
>   
> -static void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
> +VISIBLE_IF_KUNIT void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
>   {
>   	__le16 *pixel = (__le16 *)out_pixel;
>   	u16 r, g, b;
> @@ -712,8 +713,9 @@ static void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
>   
>   	*pixel = cpu_to_le16(b << 11 | g << 5 | r);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR565);
>   
> -static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
> +VISIBLE_IF_KUNIT void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
>   {
>   	u16 r, g, b;
>   
> @@ -721,8 +723,9 @@ static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
>   
>   	*out_pixel = r << 5 | g << 2 | b;
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_RGB332);
>   
> -static void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
> +VISIBLE_IF_KUNIT void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
>   {
>   	u16 r, g, b;
>   
> @@ -730,6 +733,7 @@ static void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
>   
>   	*out_pixel = b << 6 | g << 3 | r;
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR233);
>   
>   /**
>    * vkms_writeback_row() - Generic loop for all supported writeback format. It is executed just
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
> index d969cc669a5e..dda4604c95b5 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.h
> +++ b/drivers/gpu/drm/vkms/vkms_formats.h
> @@ -16,6 +16,10 @@ void get_conversion_matrix_to_argb_u16(u32 format, enum drm_color_encoding encod
>   #if IS_ENABLED(CONFIG_KUNIT)
>   struct pixel_argb_u16 argb_u16_from_yuv161616(const struct conversion_matrix *matrix,
>   					      u16 y, u16 channel_1, u16 channel_2);
> +void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
> +void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
> +void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
> +void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
>   #endif
>   
>   #endif /* _VKMS_FORMATS_H_ */
> 

