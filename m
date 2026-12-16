Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF7C606A33D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8lrIdwY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2593B10E3A2;
	Wed, 16 Dec 2026 18:12:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E0CB10E3A2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:12:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73890637E1;
 Wed, 16 Dec 2026 18:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134961F00936;
 Wed, 16 Dec 2026 18:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797444744;
 bh=CFEksfyQhDLyZ/UXXcmtrw5m+0UdKWbUE/2f74yJm1A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m8lrIdwYrvRKN95hHQqt3W/fE+0lnUv6mbjYiLFbC1xB1nPVgjV0yp0xbw0/6gkQt
 FE45B0/oVCvwncFV1Ek6K1lgoc/BzmNNyl5iC1kYW0xM2YSvUDN4gdoNeT99mlTVSh
 eUT0UvDZcAaszj458Uu6yrftIrMUzJRHzx8GsdFumX2SvwuSocbZksIAxQl11Z0C+l
 rndHb4SbTmZT7vb3pi48d4YNGUEDNAp1cH/FIwZ2L516Vi/vaWY3b3MQq2eLC1HWzZ
 chWUebyevIPR9SOaAirr22H7VgznDk18i1qdo6K6EPiJnL6UMc/VvNsGJ0w/8CteE6
 ot8+igv0Q/dHw==
Message-ID: <sashiko-outbox-273643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] include/drm/drm_print.h: Consolidate printk prefixes
 at runtime to save rodata
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-drm-err-shrink-v3-1-37a6c325f498@gmail.com>
References: <20261216-drm-err-shrink-v3-1-37a6c325f498@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 18:12:23 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/print: !CONFIG_PRINTK __drm_printk() expands to statement,
  not expression
--

commit 0bb7ae4a30409476dba18a58d50098ebd51f342d
Author: Jim Cromie <jim.cromie@gmail.com>

include/drm/drm_print.h: Consolidate printk prefixes at runtime to save rod=
ata

This commit moves the "[drm] " and "*ERROR* " prefixes out of DRM logging
callsites into per-level helpers in drm_print.c to reduce .rodata size, and
adds !CONFIG_PRINTK stubs for __drm_printk() and its wrappers.

> diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
> index 0805903c093b4..fa5482fa8038c 100644
> --- a/include/drm/drm_print.h
> +++ b/include/drm/drm_print.h

[ ... ]

> @@ -611,41 +630,91 @@ static inline struct device *__drm_to_dev(const str=
uct drm_device *drm)

[ ... ]

> +#ifdef CONFIG_PRINTK
> +#define __drm_printk(drm, level, fmt, ...)				\
> +({									\
> +	printk_index_subsys_emit("%s %s: " __drm_printk_pfx_##level,	\
> +				 __drm_printk_kern_##level, fmt);	\
> +	__drm_dev_##level(__drm_to_dev(drm), fmt, ##__VA_ARGS__);	\
> +})
> +#else
> +#define __drm_printk(drm, level, fmt, ...)				\
> +do {									\
> +	if (0)								\
> +		__drm_dev_##level(__drm_to_dev(drm), fmt, ##__VA_ARGS__); \
> +} while (0)
> +#endif

[Severity: Low]
Should the !CONFIG_PRINTK definition of __drm_printk() use a statement
expression ({ ... }) instead of do { ... } while (0)?

With CONFIG_PRINTK=3Dy, __drm_printk() expands to a ({ ... }) expression,
matching the previous dev_printk_index_wrap() backend.  With
CONFIG_PRINTK=3Dn, a caller using drm_err() or its siblings in an expression
context (such as a ternary) will fail to build.

Using ({ if (0) ...; }), as dev_no_printk() in include/linux/dev_printk.h
does, keeps both configurations syntactically identical while still
avoiding argument evaluation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-err-sh=
rink-v3-1-37a6c325f498@gmail.com?part=3D1
