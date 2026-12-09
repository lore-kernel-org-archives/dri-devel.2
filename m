Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F47606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yKn5ETyc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9C6610E82D;
	Wed,  9 Dec 2026 14:02:22 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 681AF10EA96
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:02:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 2D971C08C9F;
 Wed,  9 Dec 2026 14:02:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D5230601DE;
 Wed,  9 Dec 2026 14:02:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 309EA11ED18BC; Wed, 09 Dec 2026 15:02:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796824928; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=QaWIq0dkrEnD9qrMBIlZX4TznQ/eTxRQSOvf7FGhfrY=;
 b=yKn5ETycEvI/oa8+7fvI3Hg4UNpTAA+VWINvWTd9Zv8X32y1ShSNjmquAGPDYXmcDKMUsG
 6OWnDaNYp7VuADDRYlbh69x6hUyyO5FYKXof5VnzdHpj4NKQcwn93Wwg/xmQ7jYyGgCKsX
 +C80lopyDRz7kVwbEV8gkm8jq94y4v8btffvVSaDm61qeV0GUku/dtYu4F97+UvIBZcQP8
 zxRGXBVgNx/4GSpwKT9D7x2RHLQreUM8pED14Qu+lJzy/uhNxBesNwA3c3vzTj6hz+XXPF
 bwt4nxdM3DuaLmDT9ZFNsctkD/EMXpjajqR/qmcnUkcM4q8WH3v7pI7Tcmmm8g==
Message-ID: <bbb4ca0b-76a0-4cd4-b154-816699ea4738@bootlin.com>
Date: Wed, 9 Dec 2026 15:02:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, =?UTF-8?Q?Ma=C3=ADra_Canal?=
 <mairacanal@riseup.net>, =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?=
 <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261207084914.8120-1-oaroraetimis@gmail.com>
 <20261207090522.12675-1-oaroraetimis@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261207090522.12675-1-oaroraetimis@gmail.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 07/12/2026 à 10:05, Oarora Etimis a écrit :
> block_y * block_pitch can exceed INT_MAX and make the offset negative,
> which reads in front of the buffer. Use size_t for the block pitch and
> the offset.

What kind of screen are you trying to emulate? That is a 32k*16k buffer 
using argb8888 :)

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> Fixes: d6dc39e49567 ("drm/vkms: Update pixels accessor to support packed and multi-plane formats.")
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
> v2: drop the redundant casts.
> 
>   drivers/gpu/drm/vkms/vkms_formats.c | 11 ++++++-----
>   1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index 6f3ade34fad4..5a1b7c6100a7 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -32,7 +32,7 @@
>    * With this function, the caller just have to extract the correct pixel from the block.
>    */
>   static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x, int y,
> -				 int plane_index, int *offset, int *rem_x, int *rem_y)
> +				 int plane_index, size_t *offset, int *rem_x, int *rem_y)
>   {
>   	struct drm_framebuffer *fb = frame_info->fb;
>   	const struct drm_format_info *format = frame_info->fb->format;
> @@ -45,8 +45,8 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
>   
>   	int block_x = x / drm_format_info_block_width(format, plane_index);
>   	int block_y = y / drm_format_info_block_height(format, plane_index);
> -	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
> -										  plane_index);
> +	size_t block_pitch = (size_t)fb->pitches[plane_index] *
> +			     drm_format_info_block_height(format, plane_index);
>   	*rem_x = x % drm_format_info_block_width(format, plane_index);
>   	*rem_y = y % drm_format_info_block_height(format, plane_index);
>   	*offset = fb->offsets[plane_index] +
> @@ -75,7 +75,7 @@ static void packed_pixels_addr(const struct vkms_frame_info *frame_info,
>   			       int x, int y, int plane_index, u8 **addr, int *rem_x,
>   			       int *rem_y)
>   {
> -	int offset;
> +	size_t offset;
>   
>   	packed_pixels_offset(frame_info, x, y, plane_index, &offset, rem_x, rem_y);
>   	*addr = (u8 *)frame_info->map[0].vaddr + offset;
> @@ -128,7 +128,8 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
>   static void packed_pixels_addr_1x1(const struct vkms_frame_info *frame_info,
>   				   int x, int y, int plane_index, u8 **addr)
>   {
> -	int offset, rem_x, rem_y;
> +	size_t offset;
> +	int rem_x, rem_y;
>   
>   	WARN_ONCE(drm_format_info_block_width(frame_info->fb->format,
>   					      plane_index) != 1,

