Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417B7606A33E
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BML+cQiK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB1D110F6AE;
	Mon,  7 Dec 2026 21:38:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A854810F6AE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:38:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AF4761F1F;
 Mon,  7 Dec 2026 21:38:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060CC1F00936;
 Mon,  7 Dec 2026 21:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796679510;
 bh=s2QULc0YPQcbb4hZzDY0BMS4D6DSVpDnGbflTotpY7g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BML+cQiKpOSIsmfHuqJ8ZkpdIQO72uBsyVETOUxGMgk+ulWEtKady6CxEm5OLCbwm
 eGo+lPZB8YbDhbhg45SfvnAXTNM3xl+HJ7pzgwy8ME8ubkunPebScoZDGeIUIqTADp
 s8n/beU9/BbDpKP9Ku8FyG8f3SpmX+CPekN52gyH5p2cbuAq/0n2nifQihGFidNPbo
 jF//qd3Cp0jitCvzIbRwN6gdtlaKvfv2mbVAPBJB0UA59OVzBWj6ZCgXagv4xcZ7yW
 z4Q5c+fo9t56kuXpdphBwutIsrdD/t30fT4Xm24M51SgHRQRSakNkxEAIgYKTqOydC
 B2vL9opps+Bww==
Message-ID: <sashiko-outbox-255185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/34] gpu: nova-core: mm: add SharedGpuMm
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
In-Reply-To: <7163e0b8f8fe10158742f7c217fc3609f5e4b62d.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <7163e0b8f8fe10158742f7c217fc3609f5e4b62d.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:38:28 +0000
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
- [Medium] gpu: nova-core: BarMapping remains invariant due to
  ScopeGuard fn pointer
- [Medium] gpu: nova-core: coarse SharedGpuMm lock violates DMA fence
  reclaim rules
--

commit 9527f5329ebdb4fbb881856654c94d8fac5b85f8
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: mm: add SharedGpuMm

This commit introduces SharedGpuMm to wrap Mutex<GpuMm> behind an
existential lifetime so it stays covariant, and updates BarMapping to
use it.

> diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
> index 7183bdf8bbdf0..680f3d9321d9a 100644
> --- a/drivers/gpu/nova-core/mm.rs
> +++ b/drivers/gpu/nova-core/mm.rs

[ ... ]

> @@ -126,6 +128,33 @@ pub(crate) fn tlb(&self) -> &Tlb<'gpu> {
>      }
>  }
> =20
> +/// A [`GpuMm`] shared between several users, serialized by a mutex.
> +#[pin_data]
> +pub(crate) struct SharedGpuMm<'gpu>
> +where
> +    // Hide the mutex's invariant resource lifetime so `SharedGpuMm` rem=
ains covariant.
> +    exists<'res>: 'gpu,
> +{
> +    #[pin]
> +    #[uses('res: invariant)]
> +    inner: Mutex<GpuMm<'res>>,
> +}
> +
> +impl<'gpu> SharedGpuMm<'gpu> {
> +    /// Creates a pin-initializer sharing `mm`.
> +    #[expect(dead_code)]
> +    pub(crate) fn new(mm: GpuMm<'gpu>) -> impl PinInit<Self> + 'gpu {
> +        pin_init!(Self {
> +            inner <- new_mutex!(mm, "nova-core::gpu-mm"),
> +        })
> +    }
> +
> +    /// Runs `f` with the memory manager locked.
> +    pub(crate) fn with_locked<R>(&self, f: impl FnOnce(&mut GpuMm<'_>) -=
> R) -> R {
> +        self.with_inner(|inner| f(&mut inner.lock()))
> +    }
> +}

[Severity: Medium]
As reported by Danilo Krummrich on v5 [1], does wrapping the entire
GpuMm in a single mutex violate DMA fence reclaim rules?

GpuBuddy and Tlb already have internal mutexes, and Tlb's lock is
documented as part of the DMA fence signalling critical path that must
never be held across reclaimable allocations.

With SharedGpuMm, callers such as BarMapping::new() -> BarUser::map() ->
Vmm::prepare_map() hold SharedGpuMm::inner across GFP_KERNEL allocations.
This will deadlock with memory reclaim calling dma_fence_wait() once
fence signalling uses Pramin or Tlb, and serializes GpuBuddy-only callers.

Synchronizing Pramin directly (or rebasing onto the granular inner
GpuMm locking in drm-rust-next) avoids coupling GpuBuddy and Tlb to a
coarse lock.

> diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core=
/mm/bar_user.rs
> index 8f665fb674e14..4b5b8a6bee3a1 100644
> --- a/drivers/gpu/nova-core/mm/bar_user.rs
> +++ b/drivers/gpu/nova-core/mm/bar_user.rs

[ ... ]

> @@ -177,7 +178,7 @@ fn drop(&mut self) {
>  /// Resources required to access and tear down one BAR1 mapping.
>  struct BarMappingResources<'res, 'reg> {
>      access: BarUserAccess<'res>,
> -    mm: &'res Mutex<GpuMm<'res>>,
> +    mm: &'res SharedGpuMm<'res>,
>      region: VramRegion<'reg>,
>  }

[Severity: Medium]
Does BarMapping<'res, 'reg> still end up invariant in both 'res and
'reg despite switching BarMappingResources::mm to SharedGpuMm?

BarMapping stores ScopeGuard<BarMappingResources<'res, 'reg>,
fn(BarMappingResources<'res, 'reg>)>.  Because ScopeGuard<T, F> is
covariant in both T and F, the function pointer puts 'res and 'reg in
contravariant position alongside the covariant T, making it invariant.

Callers therefore still cannot shorten either lifetime or store
BarMapping covariantly in a pin_data self-referential struct.

Using a higher-ranked function pointer for<'a, 'b>
fn(BarMappingResources<'a, 'b>) with a late-bound unmap_on_drop
function, or replacing ScopeGuard with Option<BarMappingResources> and
a Drop implementation, would preserve covariance.

[1] https://lore.kernel.org/r/DN5GUG9ZOIR0.1MSRUTV4H8B67@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D14
