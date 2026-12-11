Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5D3606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHirwK9G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 755811124BA;
	Fri, 11 Dec 2026 07:16:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 086D210E08F;
 Fri, 11 Dec 2026 07:16:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92D9560D2F;
 Fri, 11 Dec 2026 07:16:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C88E1F0092B;
 Fri, 11 Dec 2026 07:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973410;
 bh=7nZU3HEGNatMWqZxgpq2Ep7ZCKjTYVQZpLjeXVy/5Tw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CHirwK9GUZvJsZFDVKCkAAl5jHtDKrEsOg9KhdOumH9KgaiN5p2W7Rr3ScKExjblT
 FjJG0tIFrBPsgLO0fOF6fDpbSgwK1wew116IYPotU9EfFn380IXgi/EHUz/v8fg++o
 RHM2M0J+4/rhY1mjtlILcCwVkBwvXKsqWjBfCKkqH2Gnf24ffcdSCgqF5tiSMyN8im
 K5KeQJBqfXmYn8WTLKiZ7hewHsxAqNU4HqCeqcIEXK7MErIZWNMY6mD/yTFkhVSiw2
 vKuEOMsaJFA91iT8Bn4PPT7IJmGQQtUJOJxEbCwd2XBxoiINSPCFGDx7FQyYaIP5Zq
 8P5yn/mqMfajA==
Message-ID: <sashiko-outbox-262751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/29] drm/xe: Add debugfs stats for DMA-mapped pages
 per order
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-11-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-11-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:16:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: unannotated data race in
  xe_device_dma_mapped_pages_sum()
--

commit a6bbca2c53919c07e58b2377b9c8f61439e1b82a
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/xe: Add debugfs stats for DMA-mapped pages per order

This commit adds per-CPU per-page-order DMA mapping counters for TTM BOs and
SVM/userptr ranges, gated on CONFIG_DEBUG_FS and exposed via
<debugfs>/dri/<N>/dma_mapped_pages.  On device teardown, it asserts that all
counters have returned to zero.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index d1a6ed2d1500c..5bdb5c60374d7 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c

[ ... ]

> @@ -382,6 +384,80 @@ bool xe_device_is_admin_only(const struct xe_device =
*xe)
>  /* Number of allocated struct xe_device */
>  static atomic_t xe_device_count;
> =20
> +#if IS_ENABLED(CONFIG_DEBUG_FS)
> +/**
> + * xe_device_dma_mapped_pages_sum() - Sum a per-CPU DMA-mapped pages cou=
nter
> + * @counters: The per-CPU counter array, &xe_device.mem.dma_mapped_pages=
 or
> + * &xe_device.mem.dma_mapped_pages_svm
> + * @order: The page order to sum
> + *
> + * Not synchronized against concurrent updates, so the result is a snaps=
hot.
> + *
> + * Return: The number of DMA-mapped pages of @order over all CPUs.
> + */
> +long xe_device_dma_mapped_pages_sum(long __percpu *counters, unsigned in=
t order)
> +{
> +	long sum =3D 0;
> +	int cpu;
> +
> +	for_each_possible_cpu(cpu)
> +		sum +=3D per_cpu_ptr(counters, cpu)[order];
> +
> +	return sum;
> +}

[Severity: Low]
Should the plain load from per_cpu_ptr(counters, cpu)[order] be wrapped in
data_race(READ_ONCE(...))?

When dma_mapped_pages_show() reads these counters while another CPU updates
the same per-CPU slot via this_cpu_add() in xe_tt_account_dma_pages() or
xe_userptr_dma_map_account(), the unmarked load triggers KCSAN data-race
reports under CONFIG_KCSAN=3Dy and allows compiler load tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D10
