Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E80606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBm/hceP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7F3E1123ED;
	Wed,  9 Dec 2026 16:07:38 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EB1C10EC13
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:07:32 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so8849615e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 08:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796832451; x=1797437251; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WhszBrvSm8DKUcOvWIHIFcPETlNFlV/1VXi0DRbi6K4=;
 b=bBm/hceP49RSb+xDfarjoUwFirozUpyFf9TAPbwpB1mYP8xnVeDy3R4wDAK2bGxaIz
 m1srTsqFC+Imn0tUNvNr1aFJv6+6q1TxmD+hd2RFPwt2KXAe/eN7/40IDmPhk50O1vAE
 obVGiL+qmiNPIPoqlFj5pc0WSp/MASS5IUsbHmOHa9VAOYtIXcFLxlWmwPKRR/6Vrvtv
 PK3A/CC1CDCTJq6fqMFhtlCa8Cc/kjf+i9HnDcj+E5Oog6kUQ8kzWlRnOBiQjAz4soL0
 fUTxYK5pCTTQEVPown04/m0fx53HpnidD+/NmpiC6ReFIpyRLZYDOVxMX5e7Pmz9jzay
 Na+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832451; x=1797437251;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WhszBrvSm8DKUcOvWIHIFcPETlNFlV/1VXi0DRbi6K4=;
 b=WEY7q1KlAkGGSGtzdnk+LzNknQ2ZTL2UbcPqDH0FmeKG58mb2oBCIOWymU3Vz2cfYD
 1lj8AWPZV2QfzN3PRe146Y70sObmTM8atqBLJigeQXxVAQdl6n0jZMw6vcoJ4Jk00tfo
 20rlE0n6MN4TTGX23Gu1oN03Wyg3XyCgY6VdDUq9s1UT2CJSEEq2MoLKhQ0MTxweLLYr
 /k5MLMEj3mUhuAn+m/Sztmo4P7ROGmQn+6koBS9uC2bqv8Kuqh3xh7/Q/c2wquiL01Bh
 rdvekix+4TKNU53or2AMZ6SnAWlhOm27CIkcVKQ3yXAP8wQjbS4Mh8weRqQAWHBAEcxL
 cgDw==
X-Gm-Message-State: APuU4Z/DiJw6QHk0wQ/JZRB/+VLyLs+NERF1bXHb0ZDAdWCr1WWxbfy6
 u5Wf/hlMbqtJiZa0FNr3NaQ33+2DGEBac5UBZTKQXHlw8Gn9mMkh1TxH
X-Gm-Gg: AZFdTZct671I0v2yG72VJuZwxPx80OfugTYGT4v925uk6s2gJMQAY/QpgeBuI8cxrMe
 Drlu2hUlvjZ2mwqwHqhg2ZuD1GRSgqj0DQmXJ2Zvs/roE5P77f5ad8BdILZwh1rUFccfhmKEXqG
 1yvVGvEqngIFAV5/T0N81vAxCOTiBAb2MvjuXnBu8M7D6qjx01na63pd3IE3zCRy4LU9nCpW4tZ
 HTaUrAPc0n1dLhmtmnhlibZPmwzcE1n7Rx00cqYCOXXXUmeEO27D5oNzodwOIA80czqf4r3WKtP
 LnSEZiJ/65Hy1mFt8bVa8N+LCEmLPqqTLVJCOxhR9BKeaQicLWb7K8caj9fEebvxWtZsiTgN/PJ
 eggYVVvA0xwifB30/APltBhA68EbGArsCD09Ch5lyPvCXOMFL2i/qAm/yvw2YbJREUclj4q3JNu
 kqU8IAzhylRw588mV6DSEBRr5+h/NmW8sJUo4w5jTf7V7fmET35WOegH4UxU0giWum38MZ4HZYq
 mDsMo1xVmOjriSsOnPvh2phKtX5pntCCEBokQfnIUzrMzykQ9TB+0tDM4civnMqWnt06ucBtTu1
 ppx5OioKVd3mvReSNvW3JaC78bJWPRs=
X-Received: by 2002:a05:600c:19d0:b0:4b7:6942:39bf with SMTP id
 5b1f17b1804b1-4bc0ed48d1fmr57239435e9.28.1796832450531; 
 Wed, 09 Dec 2026 08:07:30 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02867144csm7295481f8f.22.2026.12.09.08.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:07:30 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Robert Mader <robert.mader@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] drm/vkms: Make LUT test reusable
Date: Wed,  9 Dec 2026 17:07:20 +0100
Message-ID: <axl8rdWp9y2aVKi8@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-3-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com>
 <20261204145427.221618-3-robert.mader@collabora.com>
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

On Fri, Dec 04, 2026 at 03:53:41PM +0100, Robert Mader wrote:
> Factor out the logic so we can reuse it for other LUTs and, While on it,
> add an average error which will become useful in follow-up commits.
> 
> Signed-off-by: Robert Mader <robert.mader@collabora.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_color_test.c | 32 +++++++++++++++-----
>  1 file changed, 24 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> index c3c61037cb71..c031718b0a41 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> @@ -120,20 +120,36 @@ static void vkms_color_test_linear(struct kunit *test)
>  	}
>  }
>  
> -static void vkms_color_srgb_inv_srgb(struct kunit *test)
> +static void vkms_color_test_inv_lut(struct kunit *test,
> +				    const struct vkms_color_lut *lut,
> +				    const struct vkms_color_lut *inv_lut,
> +				    u16 tolerance_max,
> +				    u16 tolerance_avg)
>  {
> -	u16 srgb, final;
> -	u16 tolerance = 11;
> -	u32 x;
> +	u32 sum = 0;
> +	u16 count = 0;
>  
>  	for (u32 i = 0; i <= 4095; i++) {
> +		u16 tmp, final;
> +		u32 x;
> +
>  		x = i * U16_MAX / 4095;
> -		srgb = apply_lut_to_channel_value(&srgb_eotf, x, LUT_RED);
> -		final = apply_lut_to_channel_value(&srgb_inv_eotf, srgb, LUT_RED);
> +		tmp = apply_lut_to_channel_value(lut, x, LUT_RED);
> +		final = apply_lut_to_channel_value(inv_lut, tmp, LUT_RED);
>  
> -		KUNIT_EXPECT_GE(test, final, (int)x - tolerance);
> -		KUNIT_EXPECT_LE(test, final, (int)x + tolerance);
> +		KUNIT_EXPECT_GE(test, final, (int)x - tolerance_max);
> +		KUNIT_EXPECT_LE(test, final, (int)x + tolerance_max);
> +
> +		sum += abs((int)x - final);
> +		count++;
>  	}
> +
> +	KUNIT_EXPECT_LE(test, sum / count, tolerance_avg);
> +}
> +
> +static void vkms_color_srgb_inv_srgb(struct kunit *test)
> +{
> +	vkms_color_test_inv_lut(test, &srgb_eotf, &srgb_inv_eotf, 11, 0);
>  }
>  
>  #define FIXPT_HALF        (DRM_FIXED_ONE >> 1)
> -- 
> 2.56.1
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
