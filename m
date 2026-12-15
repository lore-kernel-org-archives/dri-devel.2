Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F647606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRGJsWqN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6045B10E205;
	Tue, 15 Dec 2026 22:59:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8958D10E205
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:59:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3D5AE40F13;
 Tue, 15 Dec 2026 22:59:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB651F00936;
 Tue, 15 Dec 2026 22:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797375555;
 bh=tO90QrZ7TwR9Gm2Pg+TuFH7XMbzXxOsaqFhAkjaKkWA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mRGJsWqNM9Q0wPKs2fHC8cIb3KFHc9+2gf5F4RXF/5eIVCjASyGtAMcgrM0nTxCSE
 2ODzKZY66vq3s5k2eoutfM/u430Cmd3oS3GPDbowE/S4kvm8gCpgBrT8kUwoaKlfhV
 6U8uAHmXbfdR4Xa0zPOxKh5vaNLgUo1hA+noy+LVw2wtF0cCUzUt6DJjS0qB2BZ+wO
 7sEtaVLDTwIGU4aM6UyOq5MiGCBdDvL2D7tIU+RkQ9f6vtV0D39dukgYJuV9gNM9Tc
 /7zN2rFHLedcHOobgUojyJPtKQWNmZt0xlZnNaiQE4zEgqCYmbQpmyOrQKM0dUJymX
 k7YH/vpxfAWgw==
Message-ID: <sashiko-outbox-271557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com>
References: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:59:13 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/print: __drm_printk() drops DRM callsites from
  CONFIG_PRINTK_INDEX
- [Medium] drm/print: DRM_DEV_ERROR() and DRM_DEV_INFO() drop caller
  origin suffixes
- [Medium] drm/print: missing CONFIG_PRINTK=3Dn stubs retain rodata and
  calls
- [Low] drm: __drm_dev_printk() omits __cold attribute
--

commit f55ab30bc9f65039861067c5d0a48f7c35a7997d
Author: Jim Cromie <jim.cromie@gmail.com>

include/drm/drm_print.h: Consolidate printk prefixes at runtime to save rod=
ata

This commit introduces __drm_dev_printk() to route non-debug DRM logging
through __drm_dev_vprintk() and prepend the "[drm] " and "*ERROR* "
prefixes at runtime instead of concatenating them into each caller's
format string.

> diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
> index 0805903c093b4..f6a51bf9d0d83 100644
> --- a/include/drm/drm_print.h
> +++ b/include/drm/drm_print.h
> @@ -507,6 +507,9 @@ static inline struct device *__drm_to_dev(const struc=
t drm_device *drm)
>  __printf(3, 4)
>  void drm_dev_printk(const struct device *dev, const char *level,
>  		    const char *format, ...);
> +__printf(3, 4)
> +void __drm_dev_printk(const struct device *dev, const char *level,
> +		      const char *format, ...);

[Severity: Low]
Should __drm_dev_printk() be annotated with __cold, matching _dev_printk()
and _dev_{err,warn,notice,info}()?

Without __cold on the declaration and definition, callers such as hot-path
IRQ handlers (gen8_de_irq_handler()) and command submission
(amdgpu_cs_ioctl()) lose cold-branch layout hints, and __drm_dev_printk()
is not placed in .text.unlikely, contributing to the .text growth.

[ ... ]

> @@ -521,7 +524,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct=
 device *dev,
>   * @fmt: printf() like format string.
>   */
>  #define DRM_DEV_ERROR(dev, fmt, ...)					\
> -	drm_dev_printk(dev, KERN_ERR, "*ERROR* " fmt, ##__VA_ARGS__)
> +	__drm_dev_printk(dev, KERN_ERR, fmt, ##__VA_ARGS__)
> =20
>  /**
>   * DRM_DEV_ERROR_RATELIMITED() - Rate limited error output.
> @@ -546,7 +549,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct=
 device *dev,
> =20
>  /* NOTE: this is deprecated in favor of drm_info() or dev_info(). */
>  #define DRM_DEV_INFO(dev, fmt, ...)				\
> -	drm_dev_printk(dev, KERN_INFO, fmt, ##__VA_ARGS__)
> +	__drm_dev_printk(dev, KERN_INFO, fmt, ##__VA_ARGS__)

[Severity: Medium]
Is dropping the [drm:<func>] caller origin from DRM_DEV_ERROR() and
DRM_DEV_INFO() intentional?

Switching both macros from drm_dev_printk() to __drm_dev_printk() passes a
NULL origin, stripping caller function names from DRM_DEV_ERROR(),
DRM_DEV_ERROR_RATELIMITED(), DRM_DEV_INFO(), DRM_DEV_INFO_ONCE(), and
DRM_ERROR_RATELIMITED().

For device-less DRM_ERROR_RATELIMITED() callers such as
mdp4_irq_error_handler(), dmesg loses both device and function
identification, diverging from DRM_ERROR() which still logs [drm:<func>].

DRM_DEV_INFO() had no compile-time prefix, and keeping DRM_DEV_ERROR() on
drm_dev_printk(dev, KERN_ERR, fmt, ...) saves the same .rodata.  The
commit message also states that existing dmesg formatting is preserved
without noting this change above the --- separator.

[ ... ]

> @@ -611,41 +614,59 @@ static inline struct device *__drm_to_dev(const str=
uct drm_device *drm)
>  }
> =20
>  /* Helper for struct drm_device based logging. */
> -#define __drm_printk(drm, level, type, fmt, ...)			\
> -	dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
> +#define __drm_printk(drm, level, fmt, ...)                        \
> +	__drm_dev_printk(__drm_to_dev(drm), KERN_##level, fmt, ##__VA_ARGS__)

[Severity: Medium]
Does calling __drm_dev_printk() directly here drop all non-debug DRM
callsites from CONFIG_PRINTK_INDEX?

Previously dev_##level##type() registered caller formats via
dev_printk_index_wrap().  In __drm_dev_vprintk(), dev_printk() receives a
runtime level and a %pV wrapper, so __printk_index_emit() emits nothing
and these entries disappear from /sys/kernel/debug/printk/index/.

Calling printk_index_subsys_emit() in __drm_printk() would preserve
CONFIG_PRINTK_INDEX coverage.

[ ... ]

> +#define __drm_printk_once(drm, level, fmt, ...)                 \
> +({                                                              \
> +	static bool __print_once __read_mostly;                 \
> +	if (!__print_once) {                                    \
> +		__print_once =3D true;                            \
> +		__drm_printk(drm, level, fmt, ##__VA_ARGS__);   \
> +	}                                                       \
> +})

[Severity: Medium]
Will CONFIG_PRINTK=3Dn builds now retain all DRM format strings, varargs
calls, and static __print_once flags?

CONFIG_DRM does not depend on CONFIG_PRINTK.  Previously, !CONFIG_PRINTK
turned _dev_{info,notice,warn,err}() into empty inline stubs and compiled
out dev_level_once(), letting the compiler drop the strings and calls.

Because __drm_dev_printk() has no !CONFIG_PRINTK inline stub and
__drm_printk_once() has no #ifdef CONFIG_PRINTK guard, all non-debug DRM
callsites remain in .rodata, .text, and .data..read_mostly when printk is
disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-err-sh=
rink-v1-1-5a985ef13379@gmail.com?part=3D1
