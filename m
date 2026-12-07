Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE4C606A680
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNHHdSQa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C126E10F69F;
	Mon,  7 Dec 2026 20:58:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D456610E3C4
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:58:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3FBA62453;
 Mon,  7 Dec 2026 20:58:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BCC1F00A04;
 Mon,  7 Dec 2026 20:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796677099;
 bh=qh5YryEIGeJcspJf+yo8rVpdr5i6S5IVIfhBSZhjkzk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cNHHdSQaamO52BX0484spo1cyvX4U5+7I/aEaqssDanzhQm/2CEDIyZeJNIMObqo9
 QtIKw8Vz2N3zr5Y1JWv8gzwUXYJbaQBs3G3Px/9em82jZ8hOl+XT1HKbTCnw047xg9
 eDK6K8+WCNEdvJzGDC0NBn61r/hw9ZSrAqzIPoC4gjcSDbEM7uwFRjlsI4FLTGSbfg
 rNQC2wppJOYuq9X9uwKbGy0k99k0F3doel97Pfr1Q970Iqxu3XFXILdHo9hi7yEzgM
 LBwdXt8YSNuKolSsOHz4dsWEPG8n0sDltN4TyiRVq8WSibHzH+shydaWJILxFwXmIP
 IqBu5yr05v3Rw==
Message-ID: <sashiko-outbox-255087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/34] gpu: nova-core: mm: add VramBlock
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
In-Reply-To: <ba3081453e4378d915135444e905d305323c4739.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <ba3081453e4378d915135444e905d305323c4739.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:58:17 +0000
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
- [Medium] gpu: nova-core: VramBlock::new() uses u64::is_multiple_of,
  breaking MSRV builds
- [Low] nova-core: missing expect(dead_code) on
  GpuMm::alloc_vram_range()
--

commit 403415c2e70b85a3789c0b3492fbb34ae520cbb5
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: mm: add VramBlock

This commit adds VramBlock and GpuMm::alloc_vram_range() to reserve fixed
byte ranges from the GPU buddy allocator using a pinned initializer.

> diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
> index f53886f9ed91e..7183bdf8bbdf0 100644
> --- a/drivers/gpu/nova-core/mm.rs
> +++ b/drivers/gpu/nova-core/mm.rs

[ ... ]

> @@ -99,6 +101,15 @@ pub(crate) fn new(
>          })
>      }
> =20
> +    /// Creates an initializer for an exact byte range relative to the b=
uddy allocator's base.
> +    pub(crate) fn alloc_vram_range(
> +        &self,
> +        range: ops::Range<u64>,
> +        align: Alignment,
> +    ) -> impl PinInit<vram::VramBlock, Error> {
> +        vram::VramBlock::new(self.buddy(), range, align)
> +    }

[Severity: Low]
Does GpuMm::alloc_vram_range() need #[expect(dead_code)] here?

mm.rs only enables module-wide dead_code suppression when
CONFIG_NOVA_CORE_SELFTESTS is disabled, so builds with
CONFIG_NOVA_CORE_SELFTESTS=3Dy and CONFIG_WERROR=3Dy fail until commit
"gpu: nova-core: vgpu: add VRAM slot pool" adds the first caller.

Adding #[expect(dead_code)] here and dropping it in that later commit
would keep intermediate commits bisectable.

[ ... ]

> diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/=
vram.rs
> new file mode 100644
> index 0000000000000..70d2eea218174
> --- /dev/null
> +++ b/drivers/gpu/nova-core/mm/vram.rs

[ ... ]

> +        pin_init::pin_init_scope(move || {
> +            if range.start > range.end {
> +                return Err(EINVAL);
> +            }
> +            let start =3D base.checked_add(range.start).ok_or(EOVERFLOW)=
?;
> +            let end =3D base.checked_add(range.end).ok_or(EOVERFLOW)?;
> +            if !start.is_multiple_of(u64::from_safe_cast(align.as_usize(=
))) {
> +                return Err(EINVAL);
> +            }

[Severity: Medium]
Does start.is_multiple_of() break builds on Rust 1.85 and 1.86?

u64::is_multiple_of() was stabilized in Rust 1.87.0, while
scripts/min-tool-version.sh sets the minimum rustc version to 1.85.0.

rust/kernel/lib.rs enables feature(unsigned_is_multiple_of) for the
kernel crate, but scripts/Makefile.build omits it from
rust_allowed_features for driver crates, so CONFIG_NOVA_CORE fails to
compile on Rust 1.85.x and 1.86.x.

Since align is already a power-of-two Alignment, checking
start.align_down(align) !=3D start via kernel::ptr::Alignable avoids the
unstable method.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D11
