Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC48606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCAKSUzr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F212510E158;
	Mon,  7 Dec 2026 23:40:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21AF210EA9E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 23:40:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B3E146138B;
 Mon,  7 Dec 2026 23:40:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1811F00936;
 Mon,  7 Dec 2026 23:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796686811;
 bh=DYS5avC2lkZkMiQzKtiF1bO7mNHMLdKaGE9GvJMfGqs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VCAKSUzrAs2W0lobdqibOmvOrx6BC+xTZcUQeJGt+KfMbhNVOE8PxFlP4LMOzj2QN
 mheLKe0lDhb9x+gcpYxY6nioB7aSDkc2MgDUdLxor0IAryjrXwTXBkGSIRtd/unZpq
 woDV+rN0izoPQfI6s5BU+LIZ9oClQM4WD4uXUwkfmGimHhE3CyxrJpylVZm3+EJWDF
 iwe+fS5APs8ZoBq9ChBgjBN2mJMr1XPXm87rrDqMgIKK+bACXIsgtV1YqXUku8H/d6
 cTlNPBF2kPVQB19sPeTl/wdftsa7JeGv1pl8u/V6OKZ2Bqh9XA3hMuz3ShZ8YmJm0s
 SkhaPyl9ydEPQ==
Message-ID: <sashiko-outbox-255402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 22/34] gpu: nova-core: vgpu: add instance create/destroy
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <3b2ede9618be9da90495a7455e93738fa2ff13ef.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <3b2ede9618be9da90495a7455e93738fa2ff13ef.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:40:09 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpu: nova-core: vgpu: VRAM pool retained on failed
  create_instance()
- [Low] nova-core: unnecessary SharedGpuMm wrapper around Gpu::mm
--

commit 3e7281c7984339ccc3269267225b243db257af34
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add instance create/destroy

This commit adds vGPU instance creation and destruction, pairing a
pinned VRAM slot pool with an instance registry that reserves channel
IDs and VRAM slots while keeping the pool cached after the last instance
is removed. It also wraps Gpu::mm in SharedGpuMm so VgpuManager can
allocate VRAM pools through it.

> diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
> index 87a88ada9e9fd..ec8c4581007c3 100644
> --- a/drivers/gpu/nova-core/gpu.rs
> +++ b/drivers/gpu/nova-core/gpu.rs

[ ... ]

> @@ -405,7 +406,8 @@ pub(crate) struct Gpu<'gpu> {
>      ///
>      /// Must be kept declared *before* `gsp_resources`, so that its comp=
onents are dropped while
>      /// the GSP is still operational.
> -    mm: GpuMm<'gpu>,
> +    #[pin]
> +    mm: SharedGpuMm<'gpu>,
>      /// BAR1 user interface for CPU access to GPU virtual memory.
>      #[pin]
>      bar_user: BarUser<'gpu>,

[Severity: Low]
As reported by Danilo Krummrich on v6 [1], is wrapping Gpu::mm in
SharedGpuMm needed here?

In GpuMm, buddy and tlb are already internally synchronized and accessed
through &self; only pramin requires &mut self, and its mutable state
(window_range and the hardware window base register) does not carry 'gpu.
Synchronizing Pramin internally would keep GpuMm covariant and shareable
as &GpuMm, avoiding the coarse outer SharedGpuMm mutex that serializes
VgpuInstancePool::new() buddy allocations with other GpuMm users.

[ ... ]

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> new file mode 100644
> index 0000000000000..06a952676cf99
> --- /dev/null
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> +        if replace {
> +            // Release the old reservation only after all its borrowers =
are gone.
> +            self.pool =3D None;
> +            self.pool =3D
> +                Some(vgpu.mm.with_locked(|mm| {
> +                    KBox::pin_init(VgpuInstancePool::new(mm, layout), GF=
P_KERNEL)
> +                })?);
> +        }
> +        self.pool
> +            .as_mut()
> +            .ok_or(EIO)?
> +            .as_mut()
> +            .with_project(|this| this.registry.create_instance(vgpu, inf=
o))
> +    }

[Severity: Medium]
Can VgpuInstances::create_instance() leave a newly allocated
VgpuVramSlotPool pinned in self.pool when creating the first instance
fails?

When replace is true, self.pool is cleared and assigned the new pool
before registry.create_instance() runs. If allocate_instance() then fails
(for example with EINVAL when max_instance > total_channels, or ENOSPC in
chid_pool.reserve_ids()), the error propagates without clearing self.pool,
pinning the full-layout VramBlock indefinitely with zero active instances
and having already evicted any previously cached pool.

Also, InstanceRegistry::create_instance() calls
self.instances.reserve(1, GFP_KERNEL) before allocate_instance() checks
duplicate GFID/DBDF, max_instance, and channels_per_instance, so rejected
calls can over-allocate capacity or return ENOMEM instead of EEXIST,
ENOSPC, or EINVAL.

Validating channels_per_instance before replacing the pool, keeping the
new pool in a local variable until registry.create_instance() succeeds,
and running the pure checks before reserve() would avoid both issues.

[1] https://lore.kernel.org/r/DNCD8960M1ZK.P9ZOHXOW58O6@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D22
