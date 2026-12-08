Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF44606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uLX8XUAy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E50410FCA7;
	Tue,  8 Dec 2026 16:13:55 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69C6D10FCB0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:13:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5146B4E4189F;
 Tue,  8 Dec 2026 16:13:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1B0A360259;
 Tue,  8 Dec 2026 16:13:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A1EFD11EA1638; Tue, 08 Dec 2026 17:13:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796746422; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=4idDz8vaLlpYvbXpap59Ml8v8S9igp4s/VQVC/o5vY0=;
 b=uLX8XUAyQdiJIlAN3A7bQdT4Mqpm3kRMudOW8dBXdPDZC00/Huzjj5/NmoZm0jof8Z4iys
 8qr/++cMW2rhhtRDTsRKmIA+jKhm0iLeEYEX74E1Kp4mayxAKqtkamU+SSg6CNJtAUA41c
 VFNxKM/bBsuTCpSU7lzelt0f8DlIQ+5Vy36zr03hi2tYpWieebdx+F4fekrf8wNX/7vIwc
 0l42ttyFeCwe7eDxjg0KJ2E0MpMsWMUlXaVnF3z+OH6iF8eouz9foIvTJXqJ68oBEJVVKt
 TELOmid6hYWUz95gq+rlhh/lv5wnJwx4HYlWcZi80T64rgR2c0D5olUYNSLkkA==
Message-ID: <c710fa7e-2a90-4f54-be2b-59e199709541@bootlin.com>
Date: Tue, 8 Dec 2026 17:13:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drm/vkms: Add drm_dev_enter/exit guards for
 hot-removable paths
To: Sebastian Wick <sebastian.wick@redhat.com>, dri-devel@lists.freedesktop.org
Cc: hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com
References: <20261205001701.1125045-1-sebastian.wick@redhat.com>
 <20261205001701.1125045-2-sebastian.wick@redhat.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261205001701.1125045-2-sebastian.wick@redhat.com>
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



Le 05/12/2026 à 01:17, Sebastian Wick a écrit :
> In preparation for switching to drm_dev_unplug() for ConfigFS device
> removal, add drm_dev_enter()/drm_dev_exit() guards to vkms callbacks
> that can be reached while the device is being torn down.
> drm_dev_unplug() relies on these SRCU guards to wait for in-flight
> operations before proceeding with teardown. Without them,
> synchronize_srcu() completes immediately and the teardown path can race
> with in-flight operations.
> 
> Guard the following callbacks:
> 
>   - vkms_connector_detect() and vkms_conn_get_modes(): called from the
>     MODE_GETCONNECTOR ioctl via fill_modes, which holds mode_config.mutex.
>     Without the guard, an in-flight getconnector can hold locks that
>     drm_atomic_helper_shutdown() needs.
> 
>   - vkms_wb_connector_get_modes(): same fill_modes path for the writeback
>     connector.
> 
>   - vkms_set_crc_source(): called from the CRC debugfs release path. The
>     debugfs proxy explicitly does not protect the release callback
>     against removal races, so this needs its own guard.
> 
> Atomic commit callbacks are intentionally not guarded: they are
> serialized against drm_atomic_helper_shutdown() via modeset ww_mutex
> locks, and must remain functional after unplug so shutdown can disable
> CRTCs.
> 
> Changes in v2:
> - Check drm_dev_enter() after vkms_crc_parse_source() in
>    vkms_set_crc_source() so that the composer is also stopped when the
>    CRC source is disabled on a device that is already gone, instead of
>    failing the ioctl and leaving the composer running
> 
> Signed-off-by: Sebastian Wick <sebastian.wick@redhat.com>
> ---
>   drivers/gpu/drm/vkms/vkms_composer.c  | 11 ++++++++++-
>   drivers/gpu/drm/vkms/vkms_connector.c | 14 +++++++++++++-
>   drivers/gpu/drm/vkms/vkms_writeback.c | 13 +++++++++++--
>   3 files changed, 34 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
> index 0fc915a954ba..23df0cb9eeb1 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -5,6 +5,7 @@
>   #include <drm/drm_atomic.h>
>   #include <drm/drm_atomic_helper.h>
>   #include <drm/drm_blend.h>
> +#include <drm/drm_drv.h>
>   #include <drm/drm_colorop.h>
>   #include <drm/drm_fourcc.h>
>   #include <drm/drm_fixed.h>
> @@ -731,11 +732,19 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
>   {
>   	struct vkms_output *out = drm_crtc_to_vkms_output(crtc);
>   	bool enabled = false;
> -	int ret = 0;
> +	int ret, idx;
>   
>   	ret = vkms_crc_parse_source(src_name, &enabled);
>   
> +	if (!drm_dev_enter(crtc->dev, &idx)) {
> +		if (!enabled)
> +			vkms_set_composer(out, false);

This change is strange, IIUC, drm_dev_enter fails only after 
drm_dev_unplug, and if I followed the code correctly, at this point, 
vkms_wb_cleanup_job was already executed, so the composer is already 
disabled.

If that line is not needed, you can send a new iteration and add 
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> +		return -ENODEV;
> +	}
> +
>   	vkms_set_composer(out, enabled);
>   
> +	drm_dev_exit(idx);
> +
>   	return ret;
>   }
> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
> index b0a6b212d3f4..81cd845cf84f 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c
> @@ -1,6 +1,7 @@
>   // SPDX-License-Identifier: GPL-2.0+
>   
>   #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_drv.h>
>   #include <drm/drm_edid.h>
>   #include <drm/drm_managed.h>
>   #include <drm/drm_probe_helper.h>
> @@ -16,6 +17,10 @@ static enum drm_connector_status vkms_connector_detect(struct drm_connector *con
>   	struct vkms_connector *vkms_connector;
>   	enum drm_connector_status status;
>   	struct vkms_config_connector *connector_cfg;
> +	int idx;
> +
> +	if (!drm_dev_enter(dev, &idx))
> +		return connector_status_disconnected;
>   
>   	vkms_connector = drm_connector_to_vkms_connector(connector);
>   
> @@ -31,6 +36,8 @@ static enum drm_connector_status vkms_connector_detect(struct drm_connector *con
>   			status = vkms_config_connector_get_status(connector_cfg);
>   	}
>   
> +	drm_dev_exit(idx);
> +
>   	return status;
>   }
>   
> @@ -44,12 +51,17 @@ static const struct drm_connector_funcs vkms_connector_funcs = {
>   
>   static int vkms_conn_get_modes(struct drm_connector *connector)
>   {
> -	int count;
> +	int count, idx;
> +
> +	if (!drm_dev_enter(connector->dev, &idx))
> +		return 0;
>   
>   	/* Use the default modes list from DRM */
>   	count = drm_add_modes_noedid(connector, XRES_MAX, YRES_MAX);
>   	drm_set_preferred_mode(connector, XRES_DEF, YRES_DEF);
>   
> +	drm_dev_exit(idx);
> +
>   	return count;
>   }
>   
> diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
> index ecf29a2c0c8e..e779ace7b383 100644
> --- a/drivers/gpu/drm/vkms/vkms_writeback.c
> +++ b/drivers/gpu/drm/vkms/vkms_writeback.c
> @@ -3,6 +3,7 @@
>   #include <linux/iosys-map.h>
>   
>   #include <drm/drm_atomic.h>
> +#include <drm/drm_drv.h>
>   #include <drm/drm_edid.h>
>   #include <drm/drm_fourcc.h>
>   #include <drm/drm_writeback.h>
> @@ -67,9 +68,17 @@ static int vkms_wb_atomic_check(struct drm_connector *connector,
>   static int vkms_wb_connector_get_modes(struct drm_connector *connector)
>   {
>   	struct drm_device *dev = connector->dev;
> +	int count, idx;
>   
> -	return drm_add_modes_noedid(connector, dev->mode_config.max_width,
> -				    dev->mode_config.max_height);
> +	if (!drm_dev_enter(dev, &idx))
> +		return 0;
> +
> +	count = drm_add_modes_noedid(connector, dev->mode_config.max_width,
> +				     dev->mode_config.max_height);
> +
> +	drm_dev_exit(idx);
> +
> +	return count;
>   }
>   
>   static int vkms_wb_prepare_job(struct drm_writeback_connector *wb_connector,

