Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110F7606A339
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0U22nUgg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74BB710FB3B;
	Tue,  1 Dec 2026 17:23:54 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4831E10FB3B
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:23:48 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so6591081f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796145826; x=1796750626; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
 b=0U22nUggPjbvrKgDsqcQ9+YnnN4QlLzloeDS5FFi4euKNl6AwMaJkZJE7Rycw9e661
 hhi6icjrAqpwYp0rX3+vFB8+BWbqTW1UERP/i1vte8udfd4DoO87f03JOory2MDzlA0D
 uHjxzdAIyoOlOrqcWIsvjZSFYfv3vX0OugqJmgB7C5HnPZiNkZPPolBmmx8Pat5rsfHp
 C8Jy6MPs2hHKeUUYAvY6keNDMF1CE2z+FYZZzU8q1dM6MQ/lUo3gd7XpSfjLAK14Qs6I
 t9OHUAZfy/tvThBuJpq6vsOlGDQrx3sUhLJq5Z/V/hSgEB/B/EyIihFPQgXGYuqLB93r
 g3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145826; x=1796750626;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
 b=fFPLrTaoqmqDCFPHMDDOgpV2k1sdb+XzBxlSgiE0i1X9gT59mv6RRkYTGn1i/vSnU6
 7aInTSCSVrvDPw34Oz9oK/XvHhojGx6cfnKFwyL/p4wBLqJYB+yEq101LA7/Nhwqv9jF
 +FdCamtYr7kh4U30AkbVizyKm97G4H9svNE/ssHfQToewNyaVLLZxZaVr1KTgPc+4xq6
 z4/dBc5YEz5QJcT+zCXKbxP6L1bfiiKE+IoPRjTPbSehJAL48HMHsEvuys0s/4umtU86
 7QdvA9Sa0Z7y9LRs9WAiODRqKdeiYxIx3SKy942nLUoz6BKW+ETaP5pkl+4u1GqEVayQ
 SCJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHxwxoBIkS76RhXw2vNU3cUvBO0nCCW/NBz7Hm3Vbx6rxw2LQKCU55zbA9jk4RLzFI38z+zAbux924=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Gr2PtIRpeMQYTIyrH9PW60WmVzVpEO+WXLUSRp3sRtfmX2Bbq
 3TYS7f2cRO0wdW5wzU2+1mt+zB9/GOeN6f58yWrUl+eZLDz+M61LlG1W
X-Gm-Gg: AZFdTZeAkhy3zr0t/ceVpaRNO2Jy/piUDgopy/vvbLmg7/wia6/mu/HP6l32kMzW8bn
 0MymzB6Lo7wna1NU+vC1tsbl1areTOj6aD9YPy7tSJTo4JbJCgwzob4X58kBVZETZEJT6MU6Fq1
 I56FuDwZZ9nEppMDMszezAaRaGOrnFVwYA3CIjA1FcwEcPIEcJGrpY9tlcwkLtLVx8WOiLMzUVy
 fDP530dJh/URLmBzEMVioCFZ1cmLX4WDie7C7ZIY6PWOFwdcLzFBfKuxZb/C1hggOPU9nOmn5Ty
 n/4wADqtVKXh7lV2uZ3+sj6XW5zYSzoZ6Zcvu0TXuqO268CH2rLqUJ2ogOEOeAXFbXU1A7I04lK
 p6Y/nYTzjHb1T4KMGXUdR2tK35VrVhw+duJWsZDdQ8fU7aY4qPIPgXA4XISsBfllGI33gFnrcpR
 0KssCT1SMDEQhRY+Dppy0tHEwjhXD94h/VJg+agTXJh4an6Uh2SlqGbKGDxlBRf95HGgT01iuUX
 zJB3Wix1SDg1XIn24duNvj3WeEqKXL5dQHHkWNojvYiPEoM02+HmteuGtNSDTR8MueEGj7GwCOB
 usGtAv3bDTJE8NmjUBLzLZJ/FlQaBrU=
X-Received: by 2002:a05:6000:26ca:b0:48d:f14a:9188 with SMTP id
 ffacd0b85a97d-4abb0f3c225mr69860417f8f.17.1796145826444; 
 Tue, 01 Dec 2026 09:23:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf680fsm82592970f8f.14.2026.12.01.09.23.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:23:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, Jonathan Corbet <corbet@lwn.net>,
 Harry Wentland <harry.wentland@amd.com>,
 Lucas De Marchi <demarchi@kernel.org>,
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com,
 victoria@system76.com, thomas.petazzoni@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v7 27/43] drm/vkms: Properly render plane using their zpos
Date: Tue,  1 Dec 2026 18:23:31 +0100
Message-ID: <aw8CiCRgYd-KVyL9@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-27-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com>
 <20261126-vkms-all-config-v7-27-21194cda2468@bootlin.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 12:29:10PM +0100, Louis Chauvet wrote:
> Currently planes are rendered in creation order. This is not an issue, but
> with the introduction of new zpos configuration, it is required to
> properly render planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/vkms_composer.c | 15 ++++++++++++---
>  drivers/gpu/drm/vkms/vkms_crtc.c     | 16 ++++++++--------
>  drivers/gpu/drm/vkms/vkms_drv.c      |  2 ++
>  3 files changed, 22 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
> index 7a6a7875520c..4ccca8bd0c5c 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -592,7 +592,8 @@ static void blend(struct vkms_writeback_job *wb,
>  
>  		/* The active planes are composed associatively in z-order. */
>  		for (size_t i = 0; i < n_active_planes; i++) {
> -			blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
> +			if (plane[i])
> +				blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
>  		}
>  
>  		apply_lut(crtc_state, output_buffer);
> @@ -610,9 +611,13 @@ static int check_format_funcs(struct vkms_crtc_state *crtc_state,
>  	struct vkms_plane_state **planes = crtc_state->active_planes;
>  	u32 n_active_planes = crtc_state->num_active_planes;
>  
> -	for (size_t i = 0; i < n_active_planes; i++)
> +	for (size_t i = 0; i < n_active_planes; i++) {
> +		/* Invisible planes are stored as NULL entries */
> +		if (!planes[i])
> +			continue;
>  		if (!planes[i]->pixel_read_line)
>  			return -1;
> +	}
>  
>  	if (active_wb && !active_wb->pixel_write)
>  		return -1;
> @@ -625,9 +630,13 @@ static int check_iosys_map(struct vkms_crtc_state *crtc_state)
>  	struct vkms_plane_state **plane_state = crtc_state->active_planes;
>  	u32 n_active_planes = crtc_state->num_active_planes;
>  
> -	for (size_t i = 0; i < n_active_planes; i++)
> +	for (size_t i = 0; i < n_active_planes; i++) {
> +		/* Invisible planes are stored as NULL entries */
> +		if (!plane_state[i])
> +			continue;
>  		if (iosys_map_is_null(&plane_state[i]->frame_info.map[0]))
>  			return -1;
> +	}
>  
>  	return 0;
>  }
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
> index 019d7bc90cdc..eaddd8b70494 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -133,9 +133,6 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>  		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
>  		WARN_ON(!plane_state);
>  
> -		if (!plane_state->visible)
> -			continue;
> -
>  		i++;
>  	}
>  
> @@ -144,15 +141,18 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>  		return -ENOMEM;
>  	vkms_state->num_active_planes = i;
>  
> -	i = 0;
>  	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
>  		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
>  
> +		/*
> +		 * normalized_zpos is computed by the DRM core and is unique
> +		 * in the range 0..n_planes-1: use it to index the array.
> +		 */
>  		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);
>  	}
>  
>  	return 0;
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f73f136e5588..6c88e2a6a890 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -155,6 +155,8 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
>  	dev->mode_config.preferred_depth = 0;
>  	dev->mode_config.helper_private = &vkms_mode_config_helpers;
>  
> +	dev->mode_config.normalize_zpos = true;
> +
>  	return vkms_output_init(vkmsdev);
>  }
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
