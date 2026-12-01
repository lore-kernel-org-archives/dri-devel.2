Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9463F606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8AT/4xj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F35A910FA13;
	Tue,  1 Dec 2026 15:27:30 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 943F410FA03
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:27:24 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso146828945e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 07:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138843; x=1796743643; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
 b=f8AT/4xjHAagsADGqR1EdxXuP9mIzoBvyaBeF+8MjJV+YAocTrVoXkdMkC1tYZSuYx
 95bojqjKAgWbHAhnjxABglCWFD5CLPn2SBlN0WEZpOVuCY9UCc2VvlUMZ0GQEhO7SwkJ
 ffAu8H+lasdN7yggryheEEoij6xWcyvefYT+1zcFt2WRYMXkYHcw3QbR8SGR8eRD9Qfm
 HsWt3FNMw7yrkYDTl2QLNZQzI2XIS5rnHymEf4E4x7nG8+Z0mjFiuVOTvzl0KTCZvcV1
 dOm5ouOJmWHWwIuyH1Tu0Bn0qGi50DVgyRAWJRqQJ6K1Uc5eMjUfznxTb47wnybJSQBb
 TiMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138843; x=1796743643;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
 b=nmYXkopUdpV65VN6ZVbO/2FjRnRGZHX+xGDo8mekovNVN/+NXaXz1qATVqKoZaj8Vd
 tRDPhMLr6Jx2Hqxr+QcZuqy1Djj6lRC6lCRmCFKgiyO5oRLkKItyB6x/0Xcz31Gj8l/5
 7wTF5O3uk2KVMi99fnbcQ5Gys2nukBBO/cLqUwqueUMvo5IFoHqehtNzlimELM0YHlxl
 fYzHRoq0oHIbAYsgih8vz2MvHenYk4bGgiaa0RY43etYjd1hYhTrfM+ClnOJDs+mZYbp
 r4KymNIfDglMHZp480xhiBGyZiPvaqlXUYuVCgFw7nXDAr7zXXptkcstW6AwoCcBvNlc
 TT1g==
X-Forwarded-Encrypted: i=1;
 AL+hErHv3Us1WnBTnJUZ/DKqlGHj2uceqjgQFRui47856ARIpfXrvkvNE369vfqzgfLG3nsuH3w48U6KfiU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/fNN+Cr0gPrlxzjLgsYlQtB05V/1j/n1stoCiiSP6i2/ighjVq
 wBiWjw+BsLFPVHrgyU1YWdo1gFBFh66WvsnT4oo+zhBAoAAYGZj4PySs
X-Gm-Gg: AZFdTZcAJoO7/Pm0Z9H2UFeF56IlJ/y4wWzMFDdKs1//NTuDztiRn0L7rJ2ooLpLLVh
 GSnDFPUksBMhMJC6PI3wKaRqGSdzmqT6StldyK0/vQMszs1wcU2Ua/Ph38xIO47bwBEyP4a3hui
 aq0Y3bBFwDCfV0Q9NOLavdQrQjNmx9+AxIZP5OG1PcYeAMzgGaqjdQ7cRCEwj2DfhHKIloLHGMm
 KzEq7JKESPWAULm/kOXJOB+yNMvnCtjyz9m8vjHqclP52oxy6H3pkP5rsabi6iaqCjNnysQ7VL2
 vEznSqAQDMfYErMOXeOfVa/czqR3PTcT14ici0lZtauEAROvPGHDM9n75mR12UyybB1eOvO9sCB
 pqOPjk7A2XStnWLPF2dEF7+LX6AAkWbQoyRnkfqnf0AS8op/sBREj+lotA8ehinGIB9HtSNcaPL
 IR7W+RaEDDw+yWQN3S36sAqng5hPJ5oAJbMGdatqDQ6X45xNGqXz87X1TQ6uBtEOn0AQTidtYCK
 SYXq5uF306vTmQNqG9zrBhTJyQ9K4ZH5l7+0U/SbcOBU3JimloLPr6sWCFun96xDS4efEUUtluK
 8fctroYFtqQwO88C5OQawLgioBAhxWw=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bb88819940mr872827585e9.30.1796138842849; 
 Tue, 01 Dec 2026 07:27:22 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8526cbd0sm1366540335e9.0.2026.12.01.07.27.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:27:22 -0800 (PST)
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
Subject: Re: [PATCH v7 20/43] drm/vkms: Introduce configfs for plane rotation
Date: Tue,  1 Dec 2026 16:27:10 +0100
Message-ID: <aw7nQu7k8VyF426n@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-20-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com>
 <20261126-vkms-all-config-v7-20-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:03PM +0100, Louis Chauvet wrote:
> To allows the userspace to test many hardware configurations, introduce a
> new interface to configure the available rotation per planes. VKMS
> supports any rotation and reflection, so the userspace can choose any
> combination.
> 
> The supported rotations are configured by writing a rotation bitmask to
> the file `supported_rotations` and the default rotation is chosen by
> writing a rotation bitmask to `default_rotation`.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 19 ++++++++
>  Documentation/gpu/vkms.rst              |  7 ++-
>  drivers/gpu/drm/vkms/vkms_configfs.c    | 84 +++++++++++++++++++++++++++++++++
>  3 files changed, 109 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> index 55e4183046ec..07ebb797617d 100644
> --- a/Documentation/ABI/testing/configfs-vkms
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -108,6 +108,25 @@ Description:
>  	Plane type. Possible values: 0 - overlay, 1 - primary,
>  	2 - cursor.
>  
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/supported_rotations
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Available rotations for the plane, as a bitmask:
> +	0x01 - no rotation, 0x02 - rotate 90°, 0x04 - rotate 180°,
> +	0x08 - rotate 270°, 0x10 - reflect x, 0x20 - reflect y.
> +	The value may be written in decimal or hexadecimal (with
> +	a 0x prefix) and is read back as a decimal number.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/default_rotation
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Default rotation presented to userspace, using the same
> +	bit values as supported_rotations. The value must contain
> +	exactly one rotation bit; reflection bits may be set in
> +	addition.
> +
>  What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
>  Date:		Nov 2025
>  Contact:	dri-devel@lists.freedesktop.org
> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 1e79e62a6bc4..610305483716 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst
> @@ -87,10 +87,15 @@ Start by creating one or more planes::
>  
>    sudo mkdir /config/vkms/my-vkms/planes/plane0
>  
> -Planes have 1 configurable attribute:
> +Planes have 3 configurable attributes:
>  
>  - type: Plane type: 0 overlay, 1 primary, 2 cursor (same values as those
>    exposed by the "type" property of a plane)
> +- supported_rotations: Available rotation for a plane, as a bitmask: 0x01 no rotation,
> +  0x02 rotate 90°, 0x04 rotate 180°, 0x08 rotate 270°, 0x10 reflect x, 0x20 reflect y
> +  (same values as those exposed by the "rotation" property of a plane)
> +- default_rotation: Default rotation presented to the userspace, same values as
> +  supported_rotations.
>  
>  Continue by creating one or more CRTCs::
>  
> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
> index bbfc0c8a922c..5c62797627c1 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -322,10 +322,94 @@ static ssize_t plane_type_store(struct config_item *item, const char *page,
>  	return (ssize_t)count;
>  }
>  
> +static ssize_t plane_supported_rotations_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	unsigned int plane_supported_rotations;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock)
> +		plane_supported_rotations = vkms_config_plane_get_supported_rotations(plane->config);
> +
> +	return sprintf(page, "%u\n", plane_supported_rotations);
> +}
> +
> +static ssize_t plane_supported_rotations_store(struct config_item *item,
> +					       const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	int ret;
> +	unsigned int val = 0;
> +
> +	ret = kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK))
> +		return -EINVAL;
> +	/* Should at least provide one rotation */
> +	if (!(val & DRM_MODE_ROTATE_MASK))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_supported_rotations(plane->config, val);
> +	}
> +
> +	return count;
> +}
> +
> +static ssize_t plane_default_rotation_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	unsigned int plane_default_rotation;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		plane_default_rotation = vkms_config_plane_get_default_rotation(plane->config);
> +	}
> +
> +	return sprintf(page, "%u\n", plane_default_rotation);
> +}
> +
> +static ssize_t plane_default_rotation_store(struct config_item *item,
> +					    const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	int ret;
> +	unsigned int val = 0;
> +
> +	ret = kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK))
> +		return -EINVAL;
> +
> +	/* Should contain exactly one rotation */
> +	if (!is_power_of_2(val & DRM_MODE_ROTATE_MASK))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_default_rotation(plane->config, val);
> +	}
> +
> +	return count;
> +}
> +
>  CONFIGFS_ATTR(plane_, type);
> +CONFIGFS_ATTR(plane_, supported_rotations);
> +CONFIGFS_ATTR(plane_, default_rotation);
>  
>  static struct configfs_attribute *plane_item_attrs[] = {
>  	&plane_attr_type,
> +	&plane_attr_supported_rotations,
> +	&plane_attr_default_rotation,
>  	NULL,
>  };
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
