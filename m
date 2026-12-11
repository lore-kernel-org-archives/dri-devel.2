Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6F2606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rOmNs1i8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AC8010E06D;
	Fri, 11 Dec 2026 13:10:07 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFEE210E953
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:10:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id DDFBD1A1A51;
 Fri, 11 Dec 2026 13:09:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B34E860223;
 Fri, 11 Dec 2026 13:09:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5451E11ED00A9; Fri, 11 Dec 2026 14:09:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796994598; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=NNV6Uh3/Z8ll3MlSXMLHTUEJuVlvuWDZ44avDYRu0jc=;
 b=rOmNs1i8PAiuSCqDVDSITfK4fb++jsx3mm9mwGVfmQGYp51yF0cPBoiK2/D+bDEyA68V7C
 c0of+Zu18ZrT6lIh4HGIFPntswTAbmKXgtdiBVaw0W/6Xuu1lTUb+gu69OzUwUTV5jSyHN
 8zvVhUVYnLN6JTxz4yu+HEeooEVuYpHvCWRgwbQMUgPHdcvDfE0LzGpaDTc4HTYwI34dHT
 LpPTk4rbLpHmPBp9VN39i8H8a/GFbtGew4BDlpmHumpE9acHuapeGL23w9xeKXDTapmCh3
 DNDg85xQQg21PjC/5v6dCi9bsmtmN1UqXHurfcv/a654UlwnBpfGwvQcO+yytA==
Message-ID: <8bc6225b-9ddf-48cc-bb2e-88a67f543e70@bootlin.com>
Date: Fri, 11 Dec 2026 14:09:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: Add DRM_FORMAT_XBGR8888 support to writeback
To: Karthik Sarvan <karthiks1mail@gmail.com>, dri-devel@lists.freedesktop.org
Cc: oaroraetimis@gmail.com, tzimmermann@suse.de, melissa.srw@gmail.com,
 simona@ffwll.ch
References: <20261124054953.39432-1-karthiks1mail@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261124054953.39432-1-karthiks1mail@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 24/11/2026 à 06:49, Karthik Sarvan a écrit :
> VKMS planes already support reading DRM_FORMAT_XBGR8888, but writeback
> cannot write it yet. In the 8888 format family, writeback only supports
> ARGB8888, XRGB8888, and ABGR8888.
> 
> Add a pixel write function for XBGR8888 and include it in the supported
> writeback formats list so compositors and tests can capture frames in
> this format.
> 
> Signed-off-by: Karthik Sarvan <karthiks1mail@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/vkms_formats.c   | 10 ++++++++++
>   drivers/gpu/drm/vkms/vkms_writeback.c |  1 +
>   2 files changed, 11 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index 7f1f29b589e8..a89aef97cede 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -611,6 +611,14 @@ static void argb_u16_to_XRGB8888(u8 *out_pixel, const struct pixel_argb_u16 *in_
>   	out_pixel[0] = DIV_ROUND_CLOSEST(in_pixel->b, 257);
>   }
>   
> +static void argb_u16_to_XBGR8888(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
> +{
> +	out_pixel[3] = 0xff;
> +	out_pixel[2] = DIV_ROUND_CLOSEST(in_pixel->b, 257);
> +	out_pixel[1] = DIV_ROUND_CLOSEST(in_pixel->g, 257);
> +	out_pixel[0] = DIV_ROUND_CLOSEST(in_pixel->r, 257);
> +}
> +
>   static void argb_u16_to_ABGR8888(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
>   {
>   	out_pixel[3] = DIV_ROUND_CLOSEST(in_pixel->a, 257);
> @@ -977,6 +985,8 @@ pixel_write_t get_pixel_write_function(u32 format)
>   		return &argb_u16_to_ARGB8888;
>   	case DRM_FORMAT_XRGB8888:
>   		return &argb_u16_to_XRGB8888;
> +	case DRM_FORMAT_XBGR8888:
> +		return &argb_u16_to_XBGR8888;
>   	case DRM_FORMAT_ABGR8888:
>   		return &argb_u16_to_ABGR8888;
>   	case DRM_FORMAT_ARGB16161616:
> diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
> index 858df1f89f66..3407b5914694 100644
> --- a/drivers/gpu/drm/vkms/vkms_writeback.c
> +++ b/drivers/gpu/drm/vkms/vkms_writeback.c
> @@ -18,6 +18,7 @@
>   static const u32 vkms_wb_formats[] = {
>   	DRM_FORMAT_ARGB8888,
>   	DRM_FORMAT_XRGB8888,
> +	DRM_FORMAT_XBGR8888,
>   	DRM_FORMAT_ABGR8888,
>   	DRM_FORMAT_XRGB16161616,
>   	DRM_FORMAT_ARGB16161616,

