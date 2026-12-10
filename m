Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876F7606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyEUvBcy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E342D10E8F0;
	Thu, 10 Dec 2026 15:32:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 455FE10ED4C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:32:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D796740F15;
 Thu, 10 Dec 2026 15:32:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358521F0092B;
 Thu, 10 Dec 2026 15:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796916739;
 bh=yqcAD+r5aolo1WUrCMk9fWTBSC7c93EDjBkPgxLSVFY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XyEUvBcyYohcA21KZZaCd6lbPVPOLayS/s797jgVOltxSm11nESbq/u6lnYiWt7mJ
 beStcpum9yY5h7YLN5koKxi/vi/CwG4Dzo126AnBTXHzmw/OR/0slmWFFvwDJ3GkXm
 8UmqybayXX/+wABC2/3S5fouHlexXhWqMB37JifdlyBrq4xdwHjEKCxvqy6wWn51np
 /Vy/0a3pgWwC5eQWO8I56e7Ze8LzjoWnqAnts0QmRMmRD8CAglP7shVTthw9RfahZo
 awKqK+arbpfUzdQ9y68vPUk3eHRplkw+VQYduw3DEkLX6dGNt/xXxtH9BZfWu/ppQX
 PrqiMcsxUqhZg==
Message-ID: <sashiko-outbox-261461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 2/5] rust: types: Add Ownable/Owned types
To: "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Danilo Krummrich" <dakr@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, 
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>,
 "Lyude Paul" <lyude@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Christian Brauner" <brauner@kernel.org>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Dave Ertman" <david.m.ertman@intel.com>,
 "Leon
 Romanovsky" <leon@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 Hallyn" <sergeh@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Igor Korotin" <igor.korotin@linux.dev>, "Viresh
 Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>,
 "Michal Wilczynski" <m.wilczynski@samsung.com>, "Ira
 Weiny" <iweiny@kernel.org>, "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>, "Johan
 Hovold" <johan@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Saeed
 Mahameed" <saeedm@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Jonathan
 Cameron" <jic23@kernel.org>, "Markus Probst" <markus.probst@posteo.de>
Cc: "Philipp Stanner" <phasta@kernel.org>, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Asahi
 Lina" <lina+kernel@asahilina.net>, "Oliver Mangold" <oliver.mangold@pm.me>,
 media-ci@linuxtv.org
In-Reply-To: <20261209-unique-ref-v23-2-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
 <20261209-unique-ref-v23-2-e0aaf7edc1b5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:32:16 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: owned: doctest re-initializes static GlobalLock on KUnit
  re-runs
--

commit 69e9fdd2ba9d238c14b887cbbbd45db077c15a70
Author: Asahi Lina <lina+kernel@asahilina.net>

rust: types: Add Ownable/Owned types

This commit adds the Ownable trait and Owned<T> smart pointer type for uniq=
ue
ownership of objects with custom drop logic, and re-exports them from
kernel::types.

Link: https://lore.kernel.org/all/20250202-rust-page-v1-1-e3170d7fe55e@asah=
ilina.net/

> diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
> new file mode 100644
> index 0000000000000..51da9bc7e1f4a
> --- /dev/null
> +++ b/rust/kernel/owned.rs
> @@ -0,0 +1,274 @@

[ ... ]

> +/// // Let's count the allocations to see if freeing works.
> +/// kernel::sync::global_lock! {
> +///     // SAFETY: we call `init()` right below, before doing anything e=
lse.
> +///     unsafe(uninit) static FOO_ALLOC_COUNT: Mutex<usize> =3D 0;
> +/// }
> +/// // SAFETY: We call `init()` only once, here.
> +/// unsafe { FOO_ALLOC_COUNT.init() };

[Severity: Low]
Can this doctest call FOO_ALLOC_COUNT.init() more than once?

Kernel doctests run as part of the rust_doctests_kernel KUnit suite,
which can be re-run via /sys/kernel/debug/kunit/rust_doctests_kernel/run.
Because FOO_ALLOC_COUNT is static, a re-run calls GlobalLock::init() on
an already-initialized mutex, violating its safety contract.

Using a const-initialized static kernel::sync::atomic::Atomic<usize>
instead of global_lock! avoids unsafe runtime initialization and stays
sound across repeated KUnit runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-unique-ref=
-v23-0-e0aaf7edc1b5@kernel.org?part=3D2
