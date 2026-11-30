Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01142606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L/lymQhO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37A9610E89C;
	Mon, 30 Nov 2026 13:26:00 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48FC410E89C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796045153;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pxBu8mantwYmerFO3QKkqqsHyAGFvbjpJVFwwydRdsg=;
 b=L/lymQhO1iXZ4ylNSn50kyVElyDcfP9H2dmwLZYCMcQoAQVvr9nS7MuAOkUm8yhxejJNgy
 bPNkbpxnWCi2HX1k5VLWjqZsaRcgK5vxMKHdLNPCoEoKFbDHLtBqhncxxKlH0kej6fTJVC
 zk0erKeVOEXD2F2iL54ae+mR/87bk/w=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-P7Vk5PoEMKSlIN-dy4xiEQ-1; Mon, 30 Nov 2026 13:25:51 +0000
X-MC-Unique: P7Vk5PoEMKSlIN-dy4xiEQ-1
X-Mimecast-MFC-AGG-ID: P7Vk5PoEMKSlIN-dy4xiEQ_1796045150
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso75558855e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:25:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045150; x=1796649950;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pxBu8mantwYmerFO3QKkqqsHyAGFvbjpJVFwwydRdsg=;
 b=sfkl82mUKRWrvx1jO3MB+Ljz+KmwYszBQH1+oDABpx+vMxnIORMiII3slzIF6gZykL
 a2/4Z18ZX4egFnHe8Wkhl4stUHzq+KzEuish2GYkXzIoNKe3WVwY7Sk6qrbkXdXAaTB0
 J9fqRs5QBNZp8AJnkYi+4p7zOGzEhbBy92DR1qCN4w4fupsBtvAusO5wu6/jsL+/W7/w
 ONPDHLvMx+3zABMd7CM47tVOncvxRaEILWjE6kPJiM4wdjI4P/uXQm5oe5KcgCfRY6h7
 X4HZSaZujuCb4ubAr/Kazw2Jn4VDep9m5fxpCCtc1tLsQa10Oa4EsUdAmMbdcwAN7NUE
 jVzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGXt45hlW/ti11YKosTpj/rKL6ZmKIcg3oM5HuYDuyec+ZoACEsE9sDC7l0J8AowzuMgyMiKazod4s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z97x82ZkJOxYQU8x056zTijmUDrInJ6YjYTC+LrVUie5+z8553w
 dKXRrM1vid+RqRcfxwgiXPf76JnOLryafzgs+ZzgcnDezWbNfqFK6rf9Mc28LNSVNbNqGxZLXnJ
 5bStkZ9/9OezjqnKB3pfce8mZDeFV4P5JJudJxieix4Snd674jq6jCm3VR3GfO8RN/lRbkw==
X-Gm-Gg: AZFdTZfMDYtGhlzFL/Jqw6irM92QpSdkbnxiOeZ9bYrSLQ8rZVpHjVFSdvlr3U4Wiza
 +CHBj7VDpdhHnNBRQMo6n4Qetka/HpEztGM/EQfGlI8A+b76m3Qjg1v2k79qHtfqCetoCObavtD
 NFNlqGMP5jg+BpS2QFo/uOdfMA7rsfR/dSHhijh1RqwYFsv5a9oMk7dJoJM7qPEiFyfd5knHOIf
 zBiUoz5cquFJmgtq2vu6Cy1PrK2jiHWgEN1XAngubmtb4fvXiCeWu0MQuiqpPfa479TlkObpIhR
 W9gwMcwVfSo2FZmxM+fxwvfwDvE4+PETj2FaM8LGFC7E+qNsRrPb9rpT2VDwUmOD0Gl7JDMMklx
 OFvpnCkhDeXg/TONj+vwklPlRgDB3j6P7e1GVRIc4H2Qf986xxh8xmkL6igpjWrmrdLvR7zbfB6
 1IdlL/EWXr1p6UNqkavw4u
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id
 5b1f17b1804b1-4bb88934652mr654159765e9.27.1796045150240; 
 Mon, 30 Nov 2026 05:25:50 -0800 (PST)
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id
 5b1f17b1804b1-4bb88934652mr654159215e9.27.1796045149780; 
 Mon, 30 Nov 2026 05:25:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9?
 ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm65197185f8f.2.2026.11.30.05.25.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 05:25:49 -0800 (PST)
Message-ID: <30d29eb2-310c-42e8-a3aa-302b878b093f@redhat.com>
Date: Mon, 30 Nov 2026 14:25:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/log: Add an automatic integer scaling
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261124224408.728354-1-jfalempe@redhat.com>
 <0b2ba699-e686-46cf-a392-220946452963@suse.de>
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <0b2ba699-e686-46cf-a392-220946452963@suse.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4M3DpxaWzikqfzeakWlibIAklurghVOCNp3wKgnJ3vw_1796045150
X-Mimecast-Originator: redhat.com
Content-Language: en-US, fr
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 10:56, Thomas Zimmermann wrote:
> 
> 
> Am 24.11.26 um 23:42 schrieb Jocelyn Falempe:
>> On HiDPI screen, the default font might be too small, so if no
>> scaling is specified, try to upscale reasonably.
>> The auto scaling is computed for each display.
>>
>> Signed-off-by: Jocelyn Falempe <jfalempe@redhat.com>
> 
> Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
> 
> I think this change could be merged, but please see my thoughts on 
> picking the optimal sizes.

Thanks, I think that's close to what is implemented (scaling is the same 
for x and y).
I just pushed it to drm-misc-next. I fixed a checkpatch warning, that 
scale is static and doesn't need to be explicitly set to 0.

Best regards,

-- 

Jocelyn

> 
> 
>> ---
>>   drivers/gpu/drm/clients/drm_log.c | 36 ++++++++++++++++++++-----------
>>   1 file changed, 24 insertions(+), 12 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/clients/drm_log.c b/drivers/gpu/drm/ 
>> clients/drm_log.c
>> index 4654091fe11a..7a0db2690b55 100644
>> --- a/drivers/gpu/drm/clients/drm_log.c
>> +++ b/drivers/gpu/drm/clients/drm_log.c
>> @@ -25,9 +25,9 @@ MODULE_AUTHOR("Jocelyn Falempe");
>>   MODULE_DESCRIPTION("DRM boot logger");
>>   MODULE_LICENSE("GPL");
>> -static unsigned int scale = 1;
>> +static unsigned int scale = 0;
>>   module_param(scale, uint, 0444);
>> -MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default 
>> is 1");
>> +MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default 
>> is 0 (auto)");
>>   /**
>>    * DOC: overview
>> @@ -42,6 +42,7 @@ struct drm_log_scanout {
>>       const struct font_desc *font;
>>       u32 rows;
>>       u32 columns;
>> +    u32 scale;
>>       u32 scaled_font_h;
>>       u32 scaled_font_w;
>>       u32 line;
>> @@ -72,17 +73,17 @@ static struct drm_log *console_to_drm_log(struct 
>> console *con)
>>   static void drm_log_blit(struct iosys_map *dst, unsigned int dst_pitch,
>>                const u8 *src, unsigned int src_pitch,
>> -             u32 height, u32 width, u32 px_width, u32 color)
>> +             u32 height, u32 width, u32 blit_scale, u32 px_width, u32 
>> color)
>>   {
>>       switch (px_width) {
>>       case 2:
>> -        drm_draw_blit16(dst, dst_pitch, src, src_pitch, height, 
>> width, scale, color);
>> +        drm_draw_blit16(dst, dst_pitch, src, src_pitch, height, 
>> width, blit_scale, color);
>>           break;
>>       case 3:
>> -        drm_draw_blit24(dst, dst_pitch, src, src_pitch, height, 
>> width, scale, color);
>> +        drm_draw_blit24(dst, dst_pitch, src, src_pitch, height, 
>> width, blit_scale, color);
>>           break;
>>       case 4:
>> -        drm_draw_blit32(dst, dst_pitch, src, src_pitch, height, 
>> width, scale, color);
>> +        drm_draw_blit32(dst, dst_pitch, src, src_pitch, height, 
>> width, blit_scale, color);
>>           break;
>>       default:
>>           WARN_ONCE(1, "Can't blit with pixel width %d\n", px_width);
>> @@ -122,7 +123,7 @@ static void drm_log_draw_line(struct 
>> drm_log_scanout *scanout, const char *s,
>>           if (src)
>>               drm_log_blit(&map, fb->pitches[0], src, font_pitch,
>>                        scanout->scaled_font_h, scanout->scaled_font_w,
>> -                     px_width, color);
>> +                     scanout->scale, px_width, color);
>>           iosys_map_incr(&map, scanout->scaled_font_w * px_width);
>>       }
>> @@ -206,6 +207,15 @@ static u32 drm_log_find_usable_format(struct 
>> drm_plane *plane)
>>       return DRM_FORMAT_INVALID;
>>   }
>> +/* Find the biggest integer scaling to get about 120x50 chars on the 
>> screen */
>> +static int auto_scale(unsigned int cols, unsigned int rows)
>> +{
>> +    unsigned int scale_w = DIV_ROUND_CLOSEST(cols, 120);
>> +    unsigned int scale_h = DIV_ROUND_CLOSEST(rows, 50);
>> +
>> +    return max(min(scale_w, scale_h), 1);
>> +}
>> +
>>   static int drm_log_setup_modeset(struct drm_client_dev *client,
>>                    struct drm_mode_set *mode_set,
>>                    struct drm_log_scanout *scanout)
>> @@ -230,8 +240,13 @@ static int drm_log_setup_modeset(struct 
>> drm_client_dev *client,
>>           return -ENOMEM;
>>       }
>>       mode_set->fb = scanout->buffer->fb;
>> -    scanout->scaled_font_h = scanout->font->height * scale;
>> -    scanout->scaled_font_w = scanout->font->width * scale;
>> +    if (scale)
>> +        scanout->scale = scale;
>> +    else
>> +        scanout->scale = auto_scale(width / scanout->font->width,
>> +                                height / scanout->font->height);
>> +    scanout->scaled_font_h = scanout->font->height * scanout->scale;
>> +    scanout->scaled_font_w = scanout->font->width * scanout->scale;
>>       scanout->rows = height / scanout->scaled_font_h;
>>       scanout->columns = width / scanout->scaled_font_w;
>>       if (!scanout->rows || !scanout->columns) {
>> @@ -444,9 +459,6 @@ void drm_log_register(struct drm_device *dev)
>>   {
>>       struct drm_log *new;
>> -    if (!scale)
>> -        scale = 1;
>> -
>>       new = kzalloc_obj(*new);
>>       if (!new)
>>           goto err_warn;
>>
>> base-commit: bcf5c42d6ed136cc407cea896f131d6893c830af
> 

