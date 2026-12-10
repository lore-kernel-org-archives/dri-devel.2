Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384B6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0j+rQO6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D24810E0F0;
	Thu, 10 Dec 2026 08:20:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11D9D10E0F0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:20:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BEF942B64;
 Thu, 10 Dec 2026 08:20:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3255B1F00A04;
 Thu, 10 Dec 2026 08:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796890826;
 bh=MaiRnPIr85BIWBN9Am3zek0ZGak7g/2LQhiYCsX+w2c=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=F0j+rQO6Do0Pf8J80uJuAZDsEDCl9IkvuZZfvOdrqCNmTMaQ64HL8xwXWZ/wREXkL
 HTWjQp1gGLbgNwlpPRImlqpUFS23A9SEFxrhL4KXVwWMdAX2AB/0nfTMgnObMJvJMw
 qTc7pghu5EoGds3yLYnLGtGSZykC/QuGtzSAppQAzkybeVcz78qgeWFnbDZgmnivG4
 G83akVVgAZida3K1r4QWwhw8tGGcHmFuWHIBzo7JSCQjts0QJplpIvcrvwTbdMl1NG
 o0NqSaaM5FOS3TwmZ2di0HT70e2zhUfWNT7nG7/Mbj63NTkXAMD4b01IqLlybkpLPk
 mEnzSYhlg/UnQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: aliceryhl@google.com
Cc: a.hindborg@kernel.org, acourbot@nvidia.com, bjorn3_gh@protonmail.com,
 boqun@kernel.org, boris.brezillon@collabora.com, dakr@kernel.org,
 daniel.almeida@collabora.com, deborah.brouwer@collabora.com,
 dri-devel@lists.freedesktop.org, gary@garyguo.net, iommu@lists.linux.dev,
 joro@8bytes.org, linux-kernel@vger.kernel.org, lossin@kernel.org,
 matthew.brost@intel.com, ojeda@kernel.org, robin.murphy@arm.com,
 rust-for-linux@vger.kernel.org, samitolvanen@google.com, tamird@kernel.org,
 thomas.hellstrom@linux.intel.com, tmgross@umich.edu, will@kernel.org,
 work@onurozkan.dev
Subject: Re: [PATCH 3/4] drm/tyr: vm: expand sub-block unmaps to 2MB
 boundaries on remap
Date: Thu, 10 Dec 2026 09:20:13 +0100
Message-ID: <20261210082013.12462-1-ojeda@kernel.org>
In-Reply-To: <20261117-tyr-remap-2mb-v1-3-2a8efd4c8180@google.com>
References: <20261117-tyr-remap-2mb-v1-3-2a8efd4c8180@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 19:32:20 +0000 Alice Ryhl <aliceryhl@google.com> wrote:
>
> +        match seat.slot() {
> +            Some(slot) => {
> +                let as_nr = usize::from(slot);
> +                self.as_start_update(as_nr, region)
> +            }
> +            _ => Ok(()),
> +        }

In next-20261208, for arm32, Rust 1.85.0, `CLIPPY=1` (so no MIR
optimizations), I am seeing:

    ld.lld: error: undefined symbol: rust_build_error
    >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address_space.rs:0)
    >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space::AddressSpaceManager>::as_start_update) in archive vmlinux.a

It builds fine without `CLIPPY=1` and with Rust 1.100.1.

It looks like that, with a second caller, `as_start_update()` is not
inlined anymore, and the standalone function keeps the `build_assert!`
in `io_view_assert()` for the two `LOCKADDR` writes, i.e. the `try_at()`
check is not enough for LLVM to remove it there.

Marking `as_start_update()` with `#[inline(always)]` seems to fix it.

(And perhaps it may be a good idea to mark also the other functions that
access registers.)

I hope that helps!

Cheers,
Miguel
