Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD48606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA5aEVs9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 151B3112722;
	Wed,  9 Dec 2026 22:39:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D355112724
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 22:39:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED7A242ABF;
 Wed,  9 Dec 2026 22:39:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEFF71F00A04;
 Wed,  9 Dec 2026 22:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796855971;
 bh=qfQtxK6nIYRVfU/OKDwetJS9lLDRhIJUhg452ceN+1g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WA5aEVs9sFkpJRRU0diagxMLYF1pvuFFKo3gryWF7VqSB/fjz3B8WbXD3sIWfaohD
 KWUySdZp7Z3vteITjOh1c/F+RrKnKJOOVfzSXFmQbgl0rYLDDF2Gy62CJvN+gDKNed
 nEIf+PdyZLXMOlTZGV8KC10uUgdO63llMe9kwl/nxbA61ld6MaYj4v4m+XcyH8WP4y
 8rG7KhIMdQueGPDmBv78hhtuKKEwQFkqXlIPnoXoaSMpZMJ5ODHZ2w0LpXZwPn4FkZ
 2YAPQpIsXY5ZZnLtwzdV0ypnojrWw+TO9b+/ibr2obu1BirqIGrH+f41+xwQG8r87I
 EIajEBFyJfPpA==
Message-ID: <sashiko-outbox-259811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:39:31 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/gem: DEFINE_FREE(gem_put) dereferences ERR_PTR values
- [Low] drm/gem: public gem_put and gem_ref cleanup helpers omit drm_
  prefix
--

commit 23793effb5bb63f0fda3cf3a67c60866553f5e1f
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/gem: Add some cleanup

This commit adds scope-based cleanup helpers (gem_put and gem_ref) to
include/drm/drm_gem.h for automatic drm_gem_object_put() unwinding.

> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> index 56dd15921c7a9..dce0043a90aed 100644
> --- a/include/drm/drm_gem.h
> +++ b/include/drm/drm_gem.h

[ ... ]

> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
>  		__drm_gem_object_put(obj);
>  }
> =20
> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_put=
(_T))

[Severity: Medium]
Should this check !IS_ERR_OR_NULL(_T) instead of if (_T)?

GEM helpers such as drm_gem_prime_import_dev() return ERR_PTR() on
failure.  If a caller uses __free(gem_put) with one and returns early
on IS_ERR(obj), drm_gem_object_put() passes the error pointer to
kref_put() and dereferences &obj->refcount, causing a kernel Oops.

> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_=
T->lock), drm_gem_object_put(_T->lock))

[Severity: Low]
Should gem_put and gem_ref carry a drm_gem_ prefix (for example,
drm_gem_object_put and drm_gem_object_ref)?

Other public symbols in include/drm/drm_gem.h and existing DRM cleanup
helpers like drm_bridge_put and drm_sched_pending_job_iter keep the
drm_ prefix.  Leaving these unprefixed exposes generic names such as
__free_gem_put and class_gem_ref_t wherever drm_gem.h is included.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222850.1572=
823-1-robin.clark@oss.qualcomm.com?part=3D1
