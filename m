Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA7B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKi+7nLh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CC7610EFD1;
	Thu, 17 Dec 2026 11:50:42 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EBB5112F6B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:50:36 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so413643f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797508234; x=1798113034; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pMO0eZnGBqFsBISDVwadIUhyZ7KhawnIN8XrBH+R4sc=;
 b=SKi+7nLhMZMeMtljes9OiyfYPpd+EwsbwctW1A1oKbfd8wQ+KrMu1+VnJqHOi2y8HL
 dBMSqaMFQTL4C2sJNK8MMfQ7dEJ8uGweNnyJd+cd8NIlG9Ly+ntXTBmLBAg36NFH+ab4
 y8/R74iLxShSeqWABAqVu+yJzV4xcEJ6iJmRJHzRdku0ISIzx6Ot5a38qo+AfdwrVKI9
 CRFxT08x9dfWgHleXeKI/IYk13OqlAMO6GelqwX5UkRjD+8RjLrn0WNWblNsBI7uDfG7
 8/kvmqFfeIEr9mDp5SMCe8et9WzYcCwQ5zmETMXIr6CrLwo6a3YAcq0TeZtS5Ik+91xD
 0a2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797508234; x=1798113034;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pMO0eZnGBqFsBISDVwadIUhyZ7KhawnIN8XrBH+R4sc=;
 b=Zrd0nrBnVF0NtlNEf9CRbbbYesDhxxtyVpphk41E+tBFfw8kSyziDM6nynTr9NNtDo
 7InpZs3CQKnDQ8zgQATRFEORji5TijYpdTvOeyHkYnPGdTnw8cMtMq8pvEZ/8W8HTxX+
 xNzV0qf+gL3tAJR7EzdEh+lNU0ux1B1yuYqIjutErSO/iYld5Qe3kSTw2W2/VkIzO+0B
 gj9BOISyIBuMLJHl3UmASTtGcOO8hcCBEF9aKu2MVJlHQH4nQjM5i2p1FjgBvighPhyX
 9ZKZIXEDoTgR6rWmISdLKVowSD4f/GTt1Q0WKRc0tpeQ2kHAFSowHEEDSn0ALiUrgnkE
 9Xew==
X-Forwarded-Encrypted: i=1;
 AL+hErHLA2JM49/zTH1bvJ+F982eMduSi1vFG2tEvcdsYl9zoXJeB+33K8hgM2NPN21wR9QjVnx30WdFbqo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHh3wjJhaxRmyiISoH5zebiY3dNU3PSyLe6jcDUl4sKAtPJNMHK
 7NCgeffs0b1t4mlKS3pBgqyzIXEG4AyTKn4HYaOD4JRZ7J1xyQwCpZwj
X-Gm-Gg: AZFdTZfAxtdFPlTm8nOJ2gryWSeRq8Kh0m78cWQCyCOonnKuNAf73HS+EOU6quUYv9m
 6zq0GN/4WKfrEh0c8sMsVID/YhvK4v1Av8LAb90yqi6W+WLNKkrCJQ32GdbSAQopquDw3xN8sD3
 qPQHEVj/q9IFW6OlEflmJfcFT2c0dpuRSiVZnPnwlUbaDrk6Os86Y+ClgX7ut8z0sL8ocMBdGf/
 WJF5AE+yFe5SQaRE7rkeL2+xOO1Z2eoICq6uJIds5RejBRyiRsJaxVHB+9mpatrG51acktqP+Ko
 UPXLhGb2PVjL+C+XBS7r6EWysS/mXqK1ySeR7rG0pD1ibf8y5pG3tUJ83MTcVIgvlZwCuCs0fpp
 Il+8YkxAEwKI5cPeuItTDW1fVPRvymUcza2NXldX6ouSpqQkVCbtzC75XCyiHjvS7Wg2O8YsAzC
 oLB8hSU4poFmJY7Qc+2TWV4Zj0uNchop29F4OzSSaw7pzVBpeuiOrDmBKWpIbCmvcSXox9gM+AI
 FXBT8My6RkBWqiFfx9FYHsbyzR6mGkHROUyfZpqOeJ1eRK0UKUBxlIU0MN6WzN59SLkT+ZVJPq/
 sU+/fF3MKQl15JwS1KoupMo+/Zzz2uEH1RCY1B9Kg+9wuqLnlJ4h
X-Received: by 2002:a5d:5c89:0:b0:4eb:33e7:d20c with SMTP id
 ffacd0b85a97d-4ec1f2a125emr2636680f8f.40.1797508233862; 
 Thu, 17 Dec 2026 03:50:33 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm12442487f8f.32.2026.12.17.03.50.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:50:33 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Linlin Yang <yanglinlin@kylinos.cn>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>,
 Daniel Stone <daniels@collabora.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm: validate plane formats at device registration
Date: Thu, 17 Dec 2026 12:50:26 +0100
Message-ID: <ayPJM0aVc247j9fL@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215073256.469112-1-yanglinlin@kylinos.cn>
References: <20261215073256.469112-1-yanglinlin@kylinos.cn>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:32:56PM +0800, Linlin Yang wrote:
> drm_format_info() returns NULL for formats without an entry in the
> format table, such as DRM_FORMAT_R16 or DRM_FORMAT_GR88. A driver
> that exposes such a format on a plane without a blend mode property
> crashes at device registration when drm_mode_config_validate()
> dereferences the format info.
> 
> Core already rejects unknown formats at framebuffer creation, but
> never validates the formats that drivers register with a plane. Warn
> about unknown formats in drm_mode_config_validate(), and only report
> the blend-mode warning for formats with format info.
> 
> Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format with alpha exposed")
> Suggested-by: Oarora Etimis <oaroraetimis@gmail.com>
> Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
> 
> ---
> Changes in v2:
> - Warn about unknown formats in drm_mode_config_validate(), and skip
>   unknown formats when checking the blend mode, as suggested by
>   review. A plain NULL check would have made the crash disappear but
>   left the invalid format in place unnoticed.
> ---
>  drivers/gpu/drm/drm_mode_config.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
> index 48a56f23dadb..9a6ffd92f11e 100644
> --- a/drivers/gpu/drm/drm_mode_config.c
> +++ b/drivers/gpu/drm/drm_mode_config.c
> @@ -874,8 +874,8 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
>  		return;
>  
>  	for (i = 0; i < plane->format_count; i++) {
> -		fmt = drm_format_info(plane->format_types[i]);
> -		if (fmt->has_alpha) {
> +		fmt = __drm_format_info(plane->format_types[i]);
> +		if (fmt && fmt->has_alpha) {
>  			drm_warn(plane->dev,
>  				 "[PLANE:%d:%s] pixel format with alpha exposed but blend mode not setup. Please fix.\n",

Nit: the trailing "Please fix." is redundant and doesn't match the uniform formatting.

If you drop it, feel free to add my R-b! :)


Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
>  				 plane->base.id, plane->name);
> @@ -884,6 +884,20 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
>  	}
>  }
>  
> +static void validate_plane_formats(struct drm_plane *plane)
> +{
> +	u32 i;
> +
> +	for (i = 0; i < plane->format_count; i++) {
> +		if (!__drm_format_info(plane->format_types[i])) {
> +			drm_warn(plane->dev,
> +				 "[PLANE:%d:%s] unknown pixel format %p4cc\n",
> +				 plane->base.id, plane->name,
> +				 &plane->format_types[i]);
> +		}
> +	}
> +}
> +
>  void drm_mode_config_validate(struct drm_device *dev)
>  {
>  	struct drm_encoder *encoder;
> @@ -943,6 +957,7 @@ void drm_mode_config_validate(struct drm_device *dev)
>  		if (plane->type == DRM_PLANE_TYPE_PRIMARY)
>  			num_primary++;
>  
> +		validate_plane_formats(plane);
>  		validate_blend_mode_for_alpha_formats(plane);
>  	}
>  
> -- 
> 2.25.1
> 
