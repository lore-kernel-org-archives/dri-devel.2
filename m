Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD3E606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuNTY6LC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FEF810E6E8;
	Fri, 18 Dec 2026 19:02:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D286510E07F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:02:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 87A8D40B09;
 Fri, 18 Dec 2026 19:02:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E341F000D9;
 Fri, 18 Dec 2026 19:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620540;
 bh=SMKHO5nB1aqFXOYoP2OpyGevi6cAB3UqeBPfwtZDSFc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RuNTY6LC+0AkY+lteKbvLpKHFLmz6ueop0+PzfDX+Os+moKCR3ZTO4U9y2lu40bgJ
 MsGtIcb1Md3Md7iil5QAjryQrFVfS+fRFw1zMuzVqPIeerMtA+Y8bkdiyE7iUCgxn/
 +woXHkQPoKvcLCXaMFTuYEa4g6WKt/S9tFR2dJDe+MDOFFk9rYM8Stq0ti9sX+KPft
 XBSv5r4s3cKt/7x5CSymne64zCUAWxqe9Rqiymf5rgUZVY70au6dmKHYi75eINQeAf
 gZ2hRP1UYEOMd7iuG4cLibh5j8WP/iET5jIyXgI+CwxuXej5vXcY8LsOej5+9Gld9v
 fPrVdPzoN1yyA==
Message-ID: <sashiko-outbox-278469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 22/42] drm/vkms: Introduce configfs for plane color
 range
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:02:19 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/vkms: vkms.rst misstates supported_color_ranges values match
  COLOR_RANGE
- [Low] drm/vkms: vkms.rst references nonexistent
  supported_color_encoding attribute
- [Low] drm/vkms: data race between configfs color range stores and
  vkms_config_show()
--

commit 80073675e7ebe4b1ad886723b3f1582a98458a87
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for plane color range

This commit adds supported_color_ranges and default_color_range configfs
attributes for VKMS planes, along with their ABI and driver documentation.

> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 7206cd2b231a0..7e8f4fe3b3926 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst

[ ... ]

> +- supported_color_ranges: Available color range for a plane, as a bitmas=
k:
> +  0x1 DRM_COLOR_YCBCR_LIMITED_RANGE, 0x2 DRM_COLOR_YCBCR_FULL_RANGE (sam=
e values as
> +  those exposed by the COLOR_RANGE property of a plane). If set, support=
ed_color_encoding

[Severity: Low]
Is the parenthetical about COLOR_RANGE accurate?

drm_plane_create_color_properties() registers COLOR_RANGE as a DRM enum
property with values 0 (DRM_COLOR_YCBCR_LIMITED_RANGE) and 1
(DRM_COLOR_YCBCR_FULL_RANGE), whereas this configfs attribute uses bitmask
values 0x1 and 0x2.  Users following the COLOR_RANGE enum values could write
0 or 1 and end up disabling color ranges or selecting LIMITED_RANGE instead
of FULL_RANGE.

> +  must be set too.

[Severity: Low]
This should be supported_color_encodings (plural) to match the configfs
attribute name registered in vkms_configfs.c.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index b4ff1b62f6396..fb9d543749f75 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c

[ ... ]

> +static ssize_t plane_supported_color_ranges_store(struct config_item *it=
em,
> +						  const char *page, size_t count)
> +{

[ ... ]

> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_supported_color_ranges(plane->config, val);
> +	}

[Severity: Low]
Can this store race with debugfs reads in vkms_config_show() while the devi=
ce
is being disabled?

device_enabled_store() clears dev->enabled and drops dev->config->lock befo=
re
vkms_destroy_locked() calls drm_dev_unregister().  Until drm_dev_unregister=
()
completes, the debugfs vkms_config file remains readable under RCU alone:

CPU0                    CPU1                      CPU2
device_enabled_store()
  lock(config->lock)
  dev->enabled =3D false
  unlock(config->lock)
  vkms_destroy_locked()
                                                  vkms_config_show()
                                                    rcu_read_lock()
                        plane_supported_color_ranges_store()
                          lock(config->lock)
                          !dev->enabled
                          set supported_color_ranges
                                                    read color_ranges
                                                      <-- data race
  drm_dev_unregister()

plane_default_color_range_store() has the same race on default_color_range.
This triggers a KCSAN data-race report and can produce inconsistent debugfs
output during teardown.  Clearing dev->enabled only after
vkms_destroy_locked() finishes, or using config->lock or READ_ONCE()/
WRITE_ONCE() for these fields, would close the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D22
