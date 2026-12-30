Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A4B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pG0IKy+X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0C6810E6A5;
	Wed, 30 Dec 2026 15:58:30 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75D5E10EB15
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:58:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3FB9D1A00AF;
 Wed, 30 Dec 2026 15:58:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 14C2C604C9;
 Wed, 30 Dec 2026 15:58:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 92D481155006D; Wed, 30 Dec 2026 16:58:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798646298; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=GakbGwLiadZjf0v+zc33zLWL+43Ffg2AOnp/QmJ+cTo=;
 b=pG0IKy+X2ixzsBBCBjq6jUkCKqOwHhMXOTnixZkTOuhsTPySZMBWMI6sJGZJUk0W8kg6Cw
 P20sNFO+7swFQRY73RujD76DViNrfTKcb0K0t7sdEnfV/Mwlqb3MFiyalOaeRKl3f0IwEZ
 MCRSoXmwnuTF1j3ZvsZo1mWFxEl0Ca1EGJvcGCbVY+Tek2209FioVmonY7GhQa9BNF3BLS
 hZjE1iWvpZQ8LTq2wGTQtRMKPF0gxrApuXQl76oir0beRAZ7ShjcVkWffqa/jMn0VNlcq2
 7vF78wPhGw75osYV1kaHxo/0caS/W8JBKgmbwCJG3nqbP+6pdfydHtM+vsR0VA==
Message-ID: <c2ba4f0f-4253-4500-ac97-bcbe19a79136@bootlin.com>
Date: Wed, 30 Dec 2026 16:58:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] drm/vkms: Add KUnit tests for RGB565 and BGR565
 read conversions
To: ssaha2000@gmail.com, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
 <20261225-rgb565-test-v3-3-9415d61c3173@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261225-rgb565-test-v3-3-9415d61c3173@gmail.com>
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
> argb_u16_from_RGB565() and argb_u16_from_BGR565() now use the
> channels_to_argb_u16() helper added in commit 3d50b0358bb1 ("drm/vkms:
> add a helper for channel to argb_u16 conversion"). Test them against
> hand-computed values, using the same table-driven layout.
> 
> Make both functions visible to KUnit.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/tests/vkms_format_test.c | 41 +++++++++++++++++++++++++++
>   drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
>   drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
>   3 files changed, 47 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> index 4364d292b265..e5a4c1d8f4ef 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> @@ -392,10 +392,51 @@ static void vkms_format_test_argb_u16_from_u8(struct kunit *test)
>   	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
>   }
>   
> +struct u16_565_read_case {
> +	const char *name;
> +	struct pixel_argb_u16 (*read)(const __le16 *pixel);
> +	u16 in;
> +	u16 r, g, b;
> +};
> +
> +static const struct u16_565_read_case u16_565_read_cases[] = {
> +	{ "RGB565/zero",       argb_u16_from_RGB565, 0x0000,     0,     0,     0 },
> +	{ "RGB565/max",        argb_u16_from_RGB565, 0xffff, 65535, 65535, 65535 },
> +	{ "RGB565/red-only",   argb_u16_from_RGB565, 0xf800, 65535,     0,     0 },
> +	{ "RGB565/green-only", argb_u16_from_RGB565, 0x07e0,     0, 65535,     0 },
> +	{ "RGB565/blue-only",  argb_u16_from_RGB565, 0x001f,     0,     0, 65535 },
> +	{ "RGB565/low",        argb_u16_from_RGB565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
> +	{ "RGB565/mid",        argb_u16_from_RGB565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
> +	{ "RGB565/distinct",   argb_u16_from_RGB565, 0xfc00, 65535, 33288,     0 }, /* 31,32,0 */
> +	{ "BGR565/zero",       argb_u16_from_BGR565, 0x0000,     0,     0,     0 },
> +	{ "BGR565/max",        argb_u16_from_BGR565, 0xffff, 65535, 65535, 65535 },
> +	{ "BGR565/red-only",   argb_u16_from_BGR565, 0x001f, 65535,     0,     0 },
> +	{ "BGR565/green-only", argb_u16_from_BGR565, 0x07e0,     0, 65535,     0 },
> +	{ "BGR565/blue-only",  argb_u16_from_BGR565, 0xf800,     0,     0, 65535 },
> +	{ "BGR565/low",        argb_u16_from_BGR565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
> +	{ "BGR565/mid",        argb_u16_from_BGR565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
> +	{ "BGR565/distinct",   argb_u16_from_BGR565, 0x041f, 65535, 33288,     0 }, /* 31,32,0 */
> +};
> +
> +KUNIT_ARRAY_PARAM_DESC(u16_565_read, u16_565_read_cases, name);
> +
> +static void vkms_format_test_argb_u16_from_le16(struct kunit *test)
> +{
> +	const struct u16_565_read_case *c = test->param_value;
> +	__le16 px = cpu_to_le16(c->in);
> +	struct pixel_argb_u16 out = c->read(&px);
> +
> +	KUNIT_EXPECT_EQ(test, out.r, c->r);
> +	KUNIT_EXPECT_EQ(test, out.g, c->g);
> +	KUNIT_EXPECT_EQ(test, out.b, c->b);
> +	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
> +}
> +
>   static struct kunit_case vkms_format_test_cases[] = {
>   	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
>   	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_packed, packed_write_gen_params),
>   	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_u8, u8_read_gen_params),
> +	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_le16, u16_565_read_gen_params),
>   	{}
>   };
>   
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index ed76d926bb88..6adff4b87b26 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -251,21 +251,23 @@ static struct pixel_argb_u16 channels_to_argb_u16(u16 in_r, u16 in_g, u16 in_b,
>   	return out_pixel;
>   }
>   
> -static struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
> +VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
>   {
>   	u16 rgb_565 = le16_to_cpu(*pixel);
>   
>   	return channels_to_argb_u16((rgb_565 >> 11) & 0x1f, (rgb_565 >> 5) & 0x3f,
>   				    rgb_565 & 0x1f, 0xffff, 5, 6, 5, 0);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB565);
>   
> -static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
> +VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
>   {
>   	u16 bgr_565 = le16_to_cpu(*pixel);
>   
>   	return channels_to_argb_u16(bgr_565 & 0x1f, (bgr_565 >> 5) & 0x3f,
>   				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR565);
>   
>   VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
>   {
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
> index 368b778592d4..32d6f8f12bf5 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.h
> +++ b/drivers/gpu/drm/vkms/vkms_formats.h
> @@ -22,6 +22,8 @@ struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
>   struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
>   void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
>   void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
> +struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel);
> +struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel);
>   #endif
>   
>   #endif /* _VKMS_FORMATS_H_ */
> 

