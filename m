Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39860606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcutIXBS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 976E9112BCA;
	Wed, 16 Dec 2026 19:03:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87005112BCA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:03:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6EACF41419;
 Wed, 16 Dec 2026 19:03:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE3B1F00936;
 Wed, 16 Dec 2026 19:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797447798;
 bh=8TI2YMvBVFp9kea9NHhvjaLr2+XlbdlBwT9JzuWbdnw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hcutIXBSUKnvIg6ddH+WJlmYpJV2oxmevG6dd+220W0lct+g9ylZiTJ/mkPMrhOfQ
 k8SKM1570etbFq+ZJKgTNIoG0e3J2Dskzbx7ufkD7gWbbuGtBbSw48h+i12WYVedeR
 ubXpWYJNYw6jEktpjFM7/W4kN+1E/rubDCCEuVXZ348ps71y0nRngXtshYm0UCdzyP
 dJBKi0WNX/pCAI4nqOI/ZeeTxLtEyCZPriYmwFAmxj3vbdxdi79AEAJL/GwBjPTs7j
 nVDi+7XmBLqIiAKigrGpLg9q3QgsL2KntgXdouU3SDFdVpE32ncYChJzxZkW5uvlGY
 9xDRJcFxVN8+g==
Message-ID: <sashiko-outbox-273685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/print: Mark __drm_debug as __read_mostly
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-drm-print-rd-mostly-v1-1-14000622b0d5@gmail.com>
References: <20261216-drm-print-rd-mostly-v1-0-14000622b0d5@gmail.com>
 <20261216-drm-print-rd-mostly-v1-1-14000622b0d5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:03:17 +0000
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
- [Medium] drm/print: unsubstantiated __read_mostly rationale and no
  modular isolation
--

commit 5ce2a7cb2ca026ac1de5cb4aa2e843fb7f598192
Author: Jim Cromie <jim.cromie@gmail.com>

drm/print: Mark __drm_debug as __read_mostly

This commit annotates __drm_debug with __read_mostly to relocate it from
.bss to .data..read_mostly.

> Currently the linker packs __drm_debug into .bss adjacent to hot
> structures: drm_lease_idr_object, drm_class, and drm_global_mutex,
> causing unnecessary cacheline invalidations.
>
> Mark __drm_debug as __read_mostly to relocate it to .data..read_mostly.

[ ... ]

> diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
> index 86cef1a37678e..50cdeb1b15e25 100644
> --- a/drivers/gpu/drm/drm_print.c
> +++ b/drivers/gpu/drm/drm_print.c
> @@ -40,7 +40,7 @@
>   * __drm_debug: Enable debug output.
>   * Bitmask of DRM_UT_x. See include/drm/drm_print.h for details.
>   */
> -unsigned long __drm_debug;
> +unsigned long __drm_debug __read_mostly;
>  EXPORT_SYMBOL(__drm_debug);

[Severity: Medium]
Is the false-sharing rationale for __drm_debug accurate, and does
__read_mostly actually isolate its cacheline in modular drm.ko builds?

None of the three cited structures is written during a steady-state
vkcube workload on amdgpu:

- drm_lease_idr_object is only used by address as a non-NULL sentinel
  in idr_alloc(), so its storage is never read or written.
- drm_class is written only during drm_sysfs_init() and cleared in
  drm_sysfs_destroy().
- drm_global_mutex is skipped when drm_dev_needs_global_mutex() is false
  (which is the case for amdgpu, since it has no load/unload hooks), and
  otherwise only locked on final close in drm_release_noglobal().

In addition, scripts/module.lds.S does not cacheline-align
.data..read_mostly for modular CONFIG_DRM=3Dm builds the way
READ_MOSTLY_DATA() does for built-in kernels.

module_get_offset_and_type() packs writable sections into MOD_DATA
aligned only to sh_addralign, so __drm_debug can still share a cacheline
with adjacent writable data in drm.ko.

Since include/linux/cache.h asks for a solid justification when using
__read_mostly, it would help to verify which adjacent symbol actually
dirties the cacheline and whether this helps modular builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-print-=
rd-mostly-v1-0-14000622b0d5@gmail.com?part=3D1
