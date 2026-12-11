Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D54D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DC3bWA3e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72B3410EA06;
	Fri, 11 Dec 2026 18:49:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F49F10E374
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:48:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B4B506111A;
 Fri, 11 Dec 2026 18:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445141F01562;
 Fri, 11 Dec 2026 18:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797014935;
 bh=3U4YDUXJtOxo4NZDr48rLLXApr403bZ0/ZpCqyxYmhw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DC3bWA3eznYyI1yuCciPsuOjDkAJB2f3hybj05z4GTmbuExWYcRu9aYT09KnNiNdQ
 kDBJ+zCrS0FTw44lmPNmPNmBmxH6Fvta4ypmqXh14kaWQ2+RqEuR/P3sz6CS2oqg7A
 AW2OzpyCM8crPd2kUg/vGFGWCEv2nVsx4iG0qQuYzcbh8L60qHBZyBANsrxlYuIs1l
 WFcHUp8uuVaxVtRiXWx/tLUeJXFpIAMys3a+ZPHCaojn5FynFFRxU6f+tKkzUbsKEi
 mY7g1Ur8UBtN4JFbReE1jOgvShVr8+/nqpOoB5rrltp+/EkO7ZQ6PYbmYxmzS4l+1d
 tyBbFKm1bZaiA==
Message-ID: <sashiko-outbox-264321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/3] drm/panthor: Add perf setup and session management
To: "Lukas Zapolskas" <lukas.zapolskas@arm.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261211-panthor-performance-counters-v9-1-7d063d245dc3@arm.com>
References: <20261211-panthor-performance-counters-v9-0-7d063d245dc3@arm.com>
 <20261211-panthor-performance-counters-v9-1-7d063d245dc3@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:48:54 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/panthor: imported dma-buf allowed for perf ringbuf
  without CPU sync
- [Medium] drm/panthor: internal sentinel enumerators exposed in UAPI
  perf block enum
- [Low] drm/panthor: signed format specifier for u32 handle in
  panthor_perf_bo_get()
- [Low] drm/panthor: PANTHOR_PERF_EM_BITS decoupled from UAPI
  enable_mask arrays
- [Low] drm/panthor: session_try_sample() return doc contradicts async
  caller
--

commit 129b21de046ad49cf1e2c1071df582a1c0dd083e
Author: Lukas Zapolskas <lukas.zapolskas@arm.com>

drm/panthor: Add perf setup and session management

This commit adds performance counter subsystem initialization, per-file
session pools, UAPI definitions, and session lifecycle management for
Panthor.

> diff --git a/drivers/gpu/drm/panthor/panthor_perf.c b/drivers/gpu/drm/pan=
thor/panthor_perf.c
> new file mode 100644
> index 0000000000000..4a3306857ff2a
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/panthor_perf.c
> @@ -0,0 +1,907 @@

[ ... ]

> +/**
> + * PANTHOR_PERF_EM_BITS - Number of bits in a user-facing enable mask. T=
his must correspond
> + *                        to the maximum number of counters available fo=
r selection on the newest
> + *                        Mali GPUs (128 as of the Mali-Gx15).
> + */
> +#define PANTHOR_PERF_EM_BITS (2 * BITS_PER_TYPE(u64))

[Severity: Low]
As reported by Liviu Dudau on v7 [1], should PANTHOR_PERF_EM_BITS be
defined in include/uapi/drm/panthor_drm.h and used to size the
*_enable_mask arrays in struct drm_panthor_perf_session_create?

Right now panthor_perf_init_em() copies PANTHOR_PERF_EM_BITS bits from
each hardcoded __u64[2] UAPI mask without a shared constant or
compile-time size check, so the two definitions can silently drift out
of sync if either side changes.

[ ... ]

> +	obj =3D drm_gem_object_lookup(file, handle);
> +	if (!obj) {
> +		drm_err(ddev, "Could not find handle %d!\n", handle);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this format specifier be %u instead of %d since handle is a u32?
Invalid handles with bit 31 set will otherwise be logged as negative
numbers.

> +
> +	if (required_flags &&
> +	    (drm_gem_is_imported(obj) ||
> +	     (to_panthor_bo(obj)->flags & required_flags) !=3D required_flags))=
 {
> +		ret =3D -EINVAL;
> +		goto err_put;
> +	}

[Severity: Medium]
Can an imported dma-buf be passed as ringbuf_handle and written through
a persistent vmap without dma-buf CPU synchronization?

panthor_perf_session_create() passes required_flags =3D 0 for
ringbuf_handle, bypassing drm_gem_is_imported().  drm_gem_vmap() then
uses dma_buf_vmap(), but writes to session->samples omit
dma_buf_begin_cpu_access() / dma_buf_end_cpu_access(), risking stale data.

Gating the check on required_flags also allows passing a native
DRM_PANTHOR_BO_NO_MMAP BO as ringbuf_handle even though userspace cannot
mmap it.  Rejecting imported buffers and DRM_PANTHOR_BO_NO_MMAP
unconditionally would avoid both issues.

[ ... ]

> + * Return:
> + *  - 0 to request a new sample and wait,
> + *  - 1 to skip the re-request and go directly to wait
> + *  - negative error code on invalid transitions or state
> + */
> +static int session_try_sample(struct panthor_perf_session *session, u64 =
user_data)

[Severity: Low]
Does this Return description contradict what session_try_sample() and its
caller do?

session_try_sample() never returns 0 and returns 1 to request a new
sample; session_try_start() and session_try_stop() likewise return 0 for
a no-op and 1 when firmware work is needed.

The follow-up commit "drm/panthor: Implement performance counter firmware
sampling" rewrites this comment to say returning 1 means the caller
should wait for completion, which still contradicts session_sample()
returning immediately after perf_fw_request_sample().

> diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_dr=
m.h
> index a2ff0f4ec6915..314ad00dd4c6e 100644
> --- a/include/uapi/drm/panthor_drm.h
> +++ b/include/uapi/drm/panthor_drm.h

[ ... ]

> +/**
> + * enum drm_panthor_perf_block_type - Performance counter supported bloc=
k types.
> + */
> +enum drm_panthor_perf_block_type {
> +	/** @DRM_PANTHOR_PERF_BLOCK_METADATA: Internal use only. */
> +	DRM_PANTHOR_PERF_BLOCK_METADATA =3D 0,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_FW: The FW counter block. */
> +	DRM_PANTHOR_PERF_BLOCK_FW,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_CSHW: The CSHW counter block. */
> +	DRM_PANTHOR_PERF_BLOCK_CSHW,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_TILER: The tiler counter block. */
> +	DRM_PANTHOR_PERF_BLOCK_TILER,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_MEMSYS: A memsys counter block. */
> +	DRM_PANTHOR_PERF_BLOCK_MEMSYS,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_SHADER: A shader core counter block. */
> +	DRM_PANTHOR_PERF_BLOCK_SHADER,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_FIRST: Internal use only. */
> +	DRM_PANTHOR_PERF_BLOCK_FIRST =3D DRM_PANTHOR_PERF_BLOCK_FW,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_LAST: Internal use only. */
> +	DRM_PANTHOR_PERF_BLOCK_LAST =3D DRM_PANTHOR_PERF_BLOCK_SHADER,
> +
> +	/** @DRM_PANTHOR_PERF_BLOCK_MAX: Internal use only. */
> +	DRM_PANTHOR_PERF_BLOCK_MAX =3D DRM_PANTHOR_PERF_BLOCK_LAST + 1,
> +};

[Severity: Medium]
Should the internal-only enumerators (DRM_PANTHOR_PERF_BLOCK_METADATA,
_FIRST, _LAST, and _MAX) be kept out of the UAPI header?

Once merged, DRM_PANTHOR_PERF_BLOCK_LAST and _MAX cannot be removed from
UAPI, yet their values would have to change whenever a new counter block
type is added, breaking userspace compiled against this header.

Since all four are only used in panthor_perf.c, defining them in a
private driver header and assigning DRM_PANTHOR_PERF_BLOCK_FW =3D 1 in
UAPI would keep internal sentinels out of the ABI.

[1] https://lore.kernel.org/r/attuN9c169vUGVm0@e142607

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-panthor-pe=
rformance-counters-v9-0-7d063d245dc3@arm.com?part=3D1
