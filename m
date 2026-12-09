Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0240F606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cM5gmtwZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 652D810EC13;
	Wed,  9 Dec 2026 16:09:04 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1C3910EC13
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:08:58 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so8462175e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 08:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796832537; x=1797437337; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0gp7s6UgPbCQ7CoWjzoKJyicQW253dMQPS2hK034w2U=;
 b=cM5gmtwZOt+fNSftb2P/iDXQ30bIE0Il6VvGtkhIUxuTpkZxOUWuK+By5W1O78+5jS
 clTMT1vT+oBlFiDTc9DHYF9Behel65BxMm0qtRw0j6E0uv+EhzFEp+M7kqunkZ3QNBRR
 XfY8mlPvvKtK6kSmqKJgD9/9DCbQjvbFSZE5pYZfIvIccR09nYzHoGC4HFG22+l9I57m
 UVlFiFpLS6E7Uc88hGsah2f6ZcAmQuHxvdML0QRFKXwpoXZCueVqzp1vqblEo0BQcv5c
 yw1OBVZUG+n6yxu3vuMEou/AwW+LCd/AjQDeTI/5wUNby/9kqoaXDDrieGRfAuvSZs0E
 9qZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832537; x=1797437337;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0gp7s6UgPbCQ7CoWjzoKJyicQW253dMQPS2hK034w2U=;
 b=BZLcffKQWnQlS6TD5zBCW7lNutukHZpDx+ep2dklWNu/kb4CU7XtVhig7SYTxFYT0q
 YPJHJP0Mr/+yIN5paD08ee6vWBEv91jODY1xW+V+B133YR0RE34ZeCzW6rMeeG9JIrZ9
 CYeVlrrHirkl8OiqjcMqsSaLmP+AH1H4iUqkySlag4ftAQNXCDkzxwTHiEKC3Uh2B0Jm
 hj+FoAum2MjNPxSRUShHTCm8VNsxz1Io8EevwgrGPXbMlYP9AktlCU2t2+jgGsM4Sjes
 3sR3UdO+7hoxS405vKCJOSL0+Gq/HY73HU3bJH6yquB/sMkxkZR3Gie6yxZmwsYYX7ah
 h7fA==
X-Gm-Message-State: APuU4Z+b6VWH8W8cFnTOXf/5lm2Tob0dDB81Y4TwkgGhSKw6I7SCMhAk
 tz0UzR5X5VTKZSNTEeN6mB52mk7GmqqXhYuVpfWThgKJAGwOGgYODyE/
X-Gm-Gg: AZFdTZdnqXTfo0QfGJ6+FN6VKt9b4xfAMxyJ4mL5QdiR32Ixt1JVsEACh3IhkGD+2I6
 ++8i/olhblAtpvsxF0iYbnUP+53NheP08xGg5A6aUydisbIwmiSQFGIhqziTRGcfd9CcyeDQMg0
 xtub5xd+/BL35GvAukC+S/TzdFSNQGmylk2m+opioHs1IFekDiDL7YWdiCZ64MqNHQ+liIqbcBu
 MmDymRzL2hcH6jet6vvmOgNsUIW/ukkkrXcVMzKXxCIXoeqgK9Z+Gt9Ek2oIQt/LIoLfN1tRpC4
 2CXN1KfwJnPdBvmxEKfyFtsv/XX77BATZ8DnOVRZYa2p6PcWug/I/HRhZRHBa7TT8SGVB/iOdhm
 EuRyskPc8zRpl1SizLbIiuVbdSjEXRzZ7XDj0xjc+FVU1QUPHMrKzMmQ0JY4tSLV6Tzs0EzxsY8
 /wpV1FuxAD64vVgt9OiykD2WuZYm854Y7QDNtZw3yD0iVyNm1BLU1sRTSpo7kNopk/LDu4RHHFX
 kHzisK2xYBWkCbVidzNyBcoi6lEU6p34hZOiovmLOzvO63h5LMAdRGGHUUYPSVDQRqxP7Jxp1qS
 d1+dWdvrwXGvkLD+2LAiFfrnZwTJdmk=
X-Received: by 2002:a05:600c:a20d:b0:4a1:811c:8078 with SMTP id
 5b1f17b1804b1-4bc0ed39bcbmr41719365e9.26.1796832536948; 
 Wed, 09 Dec 2026 08:08:56 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11da44e0sm46801985e9.10.2026.12.09.08.08.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:08:56 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?utf-8?B?TWHDrXJh?= Canal <mairacanal@riseup.net>,
 Harry Wentland <harry.wentland@amd.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Arthur Grillo <arthurgrillo@riseup.net>,
 Helen Koike <helen.fornazier@gmail.com>,
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] drm/vkms: add a KUnit test for the precomputed LUT
 table
Date: Wed,  9 Dec 2026 17:08:49 +0100
Message-ID: <axl9CHPtTQtVtSJl@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
 <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:21:04AM +0100, Oarora Etimis wrote:
> build_lut_table() turns a per-pixel interpolation into a table lookup, so
> a wrong entry changes the composed output with no other symptom.
> 
> Compare every entry against apply_lut_to_channel_value() for the same
> channel and value, for a 4-entry uniform LUT whose channels differ and
> for the non-uniform sRGB LUT. The check stops at the first mismatch and
> prints its channel, value and both results.
> 
> The tables are built with apply_lut_to_channel_value(), so this proves the
> lookup matches the interpolation, not that the LUT arithmetic is right;
> vkms_color_srgb_inv_srgb() covers the latter.
> 
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_color_test.c | 54 ++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> index c3c61037cb71..b2151b92b278 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> @@ -86,6 +86,21 @@ static const struct vkms_color_lut test_linear_lut = {
>  	.channel_value2index_ratio = 0xf000fll
>  };
>  
> +/* Channels differ, so a table built with the wrong channel does not match. */
> +static struct drm_color_lut test_distinct_array[] = {
> +	{ 0x0000, 0x0000, 0x0000, 0 },
> +	{ 0x1000, 0x6000, 0xb000, 0 },
> +	{ 0x2000, 0x4000, 0x9000, 0 },
> +	{ 0xffff, 0xffff, 0xffff, 0 },
> +};
> +
> +static const struct vkms_color_lut test_distinct_lut = {
> +	.y = test_distinct_array,
> +	.lut_length = ARRAY_SIZE(test_distinct_array),
> +	/* drm_fixp_div(drm_int2fixp(lut_length - 1), drm_int2fixp(0xffff)) */
> +	.channel_value2index_ratio = 0x30003ll
> +};
> +
>  static void vkms_color_test_get_uniform_lut_index(struct kunit *test)
>  {
>  	s64 lut_index;
> @@ -381,6 +396,44 @@ static void vkms_color_ctm_3x4_bt709(struct kunit *test)
>  	KUNIT_EXPECT_LT(test, out.b, 0x100);
>  }
>  
> +static void vkms_color_test_check_lut_table(struct kunit *test,
> +					    const struct vkms_color_lut *lut,
> +					    const u16 *table)
> +{
> +	int i;
> +
> +	for (i = 0; i < LUT_RESERVED * LUT_TABLE_ENTRIES; i++) {
> +		enum lut_channel channel = i / LUT_TABLE_ENTRIES;
> +		u16 value = i % LUT_TABLE_ENTRIES;
> +		u16 expected = apply_lut_to_channel_value(lut, value, channel);
> +
> +		if (table[i] != expected) {
> +			KUNIT_FAIL(test, "channel %d, value %#06x: 0x%04x != 0x%04x",
> +				   channel, value, table[i], expected);
> +			return;
> +		}
> +	}
> +}
> +
> +static void vkms_color_test_build_lut_table(struct kunit *test)
> +{
> +	const struct vkms_color_lut *luts[] = {
> +		&test_distinct_lut,
> +		&srgb_eotf,
> +	};
> +	u16 *table;
> +	int l;
> +
> +	table = kunit_kzalloc(test, LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof(*table),
> +			      GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, table);
> +
> +	for (l = 0; l < ARRAY_SIZE(luts); l++) {
> +		build_lut_table(luts[l], table);
> +		vkms_color_test_check_lut_table(test, luts[l], table);
> +	}
> +}
> +
>  static struct kunit_case vkms_color_test_cases[] = {
>  	KUNIT_CASE(vkms_color_test_get_uniform_lut_index),
>  	KUNIT_CASE(vkms_color_test_lerp),
> @@ -388,6 +441,7 @@ static struct kunit_case vkms_color_test_cases[] = {
>  	KUNIT_CASE(vkms_color_srgb_inv_srgb),
>  	KUNIT_CASE(vkms_color_ctm_3x4_50_desat),
>  	KUNIT_CASE(vkms_color_ctm_3x4_bt709),
> +	KUNIT_CASE(vkms_color_test_build_lut_table),
>  	{}
>  };
>  
> 
> -- 
> 2.56.1
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
