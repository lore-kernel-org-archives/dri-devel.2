Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9574A606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdkO2em0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECBD610EEB5;
	Wed, 16 Dec 2026 19:57:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 163A010EEBD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:57:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99C764137B;
 Wed, 16 Dec 2026 19:57:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677701F00936;
 Wed, 16 Dec 2026 19:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797451044;
 bh=pYmfCGE3GakcvOf2PhM/2jQWgC/Q4FvNu9WZxAD1tIY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SdkO2em0jqPwsJ62IpP8xnl/+IOq/ISaACc8Gkr/kWfSH5QSv92CZnxO5wklpsgXr
 2qhWX7rLHYRDpJ85RI49BI/HFv0qCvODfUrbGbP3fp+/FEp3ax3dn6OSnsYfryJL0v
 /DSopAhuyo+EyeiNfSEF/xjUmxdVuUjVZFSPtcdm8DJU/99V4mafqnecLLdG7FDn5v
 Ffdr3DVUJHGb49Bk6xe0Rq8glpevrIdTEbhpZBVqVL8mfVUhVsXkF2n59aQqOj7A3o
 5lfDBUPkhrf5RfsCbY28jmoZ1BVh+HibWKDBB0Gy6bnOxIsjRGWlpnKUo2U2I2B5mN
 Hz0S5YVOJCPnw==
Message-ID: <sashiko-outbox-273787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/print,dyndbg: restore __drm_debug to uint
 from ulong
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-drm-print-rd-mostly-v2-2-64906b347d03@gmail.com>
References: <20261216-drm-print-rd-mostly-v2-0-64906b347d03@gmail.com>
 <20261216-drm-print-rd-mostly-v2-2-64906b347d03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:57:24 +0000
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
- [Low] drm/print: missing drm.debug entry in kernel-parameters.txt
--

commit f07483d8b5282d04f5d426257998de1339c55092
Author: Jim Cromie <jim.cromie@gmail.com>

drm/print,dyndbg: restore __drm_debug to uint from ulong

This commit changes __drm_debug and struct ddebug_class_param.bits from
unsigned long to unsigned int, updating the drm.debug module parameter and
dynamic debug helpers to match.

> diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
> index 50cdeb1b15e25..2e7685849f446 100644
> --- a/drivers/gpu/drm/drm_print.c
> +++ b/drivers/gpu/drm/drm_print.c

[ ... ]

> @@ -56,7 +56,7 @@ MODULE_PARM_DESC(debug, "Enable debug output, where eac=
h bit enables a debug cat
>  "\t\tBit 9 (0x200) will enable DRMRES messages (managed resources code)"=
);
> =20
>  #if !defined(CONFIG_DRM_USE_DYNAMIC_DEBUG)
> -module_param_named(debug, __drm_debug, ulong, 0600);
> +module_param_named(debug, __drm_debug, uint, 0600);

[Severity: Low]
Should this patch also document drm.debug in
Documentation/admin-guide/kernel-parameters.txt?

This changes the drm.debug parameter from ulong to uint when
CONFIG_DRM_USE_DYNAMIC_DEBUG is disabled.  Because kernel-parameters.txt
already has a drm.edid_firmware entry for the drm module, drm.debug should
be documented there too (format, behavior, and applicable architectures).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-print-=
rd-mostly-v2-0-64906b347d03@gmail.com?part=3D2
