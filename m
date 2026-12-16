Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4F9606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGejdpv8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4670110E99F;
	Wed, 16 Dec 2026 14:16:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9ED410E99F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:16:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6852645478;
 Wed, 16 Dec 2026 14:16:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391E21F01568;
 Wed, 16 Dec 2026 14:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797430585;
 bh=be6CX0vfMrizFhG1TnGqayBHolYZcWkCtm/TFkxU1hU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IGejdpv88KtxF2nWSRizCP2CWjalvApa1euzoLmZE17NXbJRouTUkZktoTmGyKmno
 kdG9qUcPOr92e8LQ9+sOhDUKcYjaZf5eihHhUG4LRK3PUtCsnReU0t8FsC8E7PQaZM
 WpDhlGEGRk8l1Piie9c2+vPdsEn16xOWzHkv2ZDg1zlyBAsK4jN3+K8MMJVI3dbA0E
 vDA0QgAYXqVZ4AdD4+kciEOq/j3Ox+tr6XKBtP1uobhSYhc+HddrgjIjm7CbFptCqF
 2WdxMKojM1iqwqtg1hemykkvD6ohk3Jfqc5vXiQamNEYBHmtBhv1XGy7DAMSfvjJMS
 1n1Squ8N0D7JQ==
Message-ID: <sashiko-outbox-273189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] include/drm/drm_print.h: Consolidate printk prefixes
 at runtime to save rodata
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-drm-err-shrink-v2-1-64fc9aba139b@gmail.com>
References: <20261216-drm-err-shrink-v2-1-64fc9aba139b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:16:24 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/print: __drm_printk() omits *ERROR* prefix from
  CONFIG_PRINTK_INDEX
- [Medium] drm: 3-arg __drm_dev_printk() adds 24.6 KB .text bloat across
  callsites
- [Low] drm: !CONFIG_PRINTK once/ratelimited printk macros omit if (0)
  guard
--

commit 9ecc5ce036b4d64dede12ced1f594a64657b4085
Author: Jim Cromie <jim.cromie@gmail.com>

include/drm/drm_print.h: Consolidate printk prefixes at runtime to save rod=
ata

This commit replaces compile-time "[drm] " and "*ERROR* " prefix
concatenation in non-debug DRM logging macros with a new __drm_dev_printk()
helper that prepends them at runtime in __drm_dev_vprintk().

> diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
> index 86cef1a37678e..23907fbaddb9d 100644
> --- a/drivers/gpu/drm/drm_print.c
> +++ b/drivers/gpu/drm/drm_print.c

[ ... ]

> @@ -331,6 +333,24 @@ void drm_dev_printk(const struct device *dev, const =
char *level,
>  }
>  EXPORT_SYMBOL(drm_dev_printk);
> =20
> +#ifdef CONFIG_PRINTK
> +void __cold __drm_dev_printk(const struct device *dev, const char *level,
> +			     const char *format, ...)
> +{
> +	struct va_format vaf;
> +	va_list args;
> +
> +	va_start(args, format);
> +	vaf.fmt =3D format;
> +	vaf.va =3D &args;
> +
> +	__drm_dev_vprintk(dev, level, NULL, NULL, &vaf);
> +
> +	va_end(args);
> +}
> +EXPORT_SYMBOL(__drm_dev_printk);
> +#endif

[Severity: Medium]
Can this use per-level 2-argument helpers instead of passing level at
every callsite?

Previously, drm_<level>() called the 2-argument _dev_<level>() helpers
from define_dev_printk_level() in drivers/base/core.c.  Passing
KERN_##level as a third fixed argument adds +24.6 KB of module .text
(+9.9 KB in vmlinux), giving back most of the .rodata savings.

Defining four __cold 2-argument wrappers (__drm_dev_info,
__drm_dev_notice, __drm_dev_warn, __drm_dev_err) in drm_print.c would
keep the 2-argument callsite ABI and retain nearly the full .rodata
reduction as net size savings.

[ ... ]

> diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
> index 0805903c093b4..b0cd801628bba 100644
> --- a/include/drm/drm_print.h
> +++ b/include/drm/drm_print.h

[ ... ]

> @@ -611,41 +622,74 @@ static inline struct device *__drm_to_dev(const str=
uct drm_device *drm)
>  }
> =20
>  /* Helper for struct drm_device based logging. */
> -#define __drm_printk(drm, level, type, fmt, ...)			\
> -	dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
> +#define __drm_printk(drm, level, fmt, ...)				\
> +({									\
> +	printk_index_subsys_emit("%s %s: [" DRM_NAME "] ",		\
> +				 KERN_##level, fmt);			\
> +	__drm_dev_printk(__drm_to_dev(drm), KERN_##level, fmt,		\
> +			 ##__VA_ARGS__);				\
> +})
> =20
> +#define drm_info(drm, fmt, ...)						\
> +	__drm_printk((drm), INFO, fmt, ##__VA_ARGS__)
> =20
> -#define drm_info(drm, fmt, ...)					\
> -	__drm_printk((drm), info,, fmt, ##__VA_ARGS__)
> +#define drm_notice(drm, fmt, ...)					\
> +	__drm_printk((drm), NOTICE, fmt, ##__VA_ARGS__)
> =20
> -#define drm_notice(drm, fmt, ...)				\
> -	__drm_printk((drm), notice,, fmt, ##__VA_ARGS__)
> +#define drm_warn(drm, fmt, ...)						\
> +	__drm_printk((drm), WARNING, fmt, ##__VA_ARGS__)
> =20
> -#define drm_warn(drm, fmt, ...)					\
> -	__drm_printk((drm), warn,, fmt, ##__VA_ARGS__)
> +#define drm_err(drm, fmt, ...)						\
> +	__drm_printk((drm), ERR, fmt, ##__VA_ARGS__)
> =20
> -#define drm_err(drm, fmt, ...)					\
> -	__drm_printk((drm), err,, "*ERROR* " fmt, ##__VA_ARGS__)

[Severity: Medium]
Does __drm_printk() drop the "*ERROR* " prefix from CONFIG_PRINTK_INDEX
entries for drm_err(), drm_err_once(), and drm_err_ratelimited()?

At runtime __drm_dev_vprintk() prepends "*ERROR* " for KERN_ERR, but
pi_show() in kernel/printk/index.c emits subsys_fmt_prefix and fmt
verbatim.  This regresses /sys/kernel/debug/printk/index/ consumers,
since indexed drm_err*() formats no longer match dmesg output.

Using "%s %s: [" DRM_NAME "] *ERROR* " as subsys_fmt_prefix for ERR
would restore printk index parity without adding per-callsite rodata.

> +#ifdef CONFIG_PRINTK
> +#define __drm_printk_once(drm, level, fmt, ...)				\
> +({									\
> +	static bool __print_once __read_mostly;				\
> +	if (!__print_once) {						\
> +		__print_once =3D true;					\
> +		__drm_printk(drm, level, fmt, ##__VA_ARGS__);		\
> +	}								\
> +})
> +#else
> +#define __drm_printk_once(drm, level, fmt, ...)				\
> +	__drm_printk(drm, level, fmt, ##__VA_ARGS__)
> +#endif

[ ... ]

> +#ifdef CONFIG_PRINTK
> +#define __drm_printk_ratelimited(drm, level, fmt, ...)			\
> +({									\
> +	static DEFINE_RATELIMIT_STATE(_rs,				\
> +				      DEFAULT_RATELIMIT_INTERVAL,	\
> +				      DEFAULT_RATELIMIT_BURST);		\
> +									\
> +	if (__ratelimit(&_rs))						\
> +		__drm_printk(drm, level, fmt, ##__VA_ARGS__);		\
> +})
> +#else
> +#define __drm_printk_ratelimited(drm, level, fmt, ...)			\
> +	__drm_printk(drm, level, fmt, ##__VA_ARGS__)
> +#endif

[Severity: Low]
Will the !CONFIG_PRINTK definitions of __drm_printk_once() and
__drm_printk_ratelimited() still evaluate their arguments at runtime?

Calling the empty inline __drm_dev_printk() without an if (0) guard
requires C argument evaluation for non-pure expressions, regressing
dev_level_once() dead-code elimination on callsites like
intel_pxp_gsccs_create_session() (which passes fw_err_to_string()).

Wrapping the !CONFIG_PRINTK expansions in do { if (0) ...; } while (0),
matching dev_level_once() in include/linux/dev_printk.h, preserves
format checking while dropping argument evaluation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-err-sh=
rink-v2-1-64fc9aba139b@gmail.com?part=3D1
