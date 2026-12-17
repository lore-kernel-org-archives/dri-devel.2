Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75996606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g133kvno
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5B2E10E573;
	Thu, 17 Dec 2026 05:47:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67EA010E4A6
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DEDEA61FAD;
 Thu, 17 Dec 2026 05:47:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EAD1F0156C;
 Thu, 17 Dec 2026 05:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486472;
 bh=nocDb/ob7NhjBZS0gAKUt/+c/TClHbxCDw887Qh34hM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g133kvnohXkPffQZRkvU1jehLryOTrQYEbJspyPWdH4pGRA5o+alQtuYrYUlQPK0F
 D9jMJMFTJgHT/KVKUlPIFUFHsRXWxu3T3yqPH2nyKg+uvskcmK7ApL5/VtPs5RMycL
 1A7EkjgVoP736EnuOop4+cO5NRI7YtNyKT6f+PLbdtyPb0D89BqQhnpwt+YObHrAJ0
 cRKbP8nWNiegLv0q4mB+KUMddOXT5ZKoL3IjJpo7KF9uMdBE+8ZJkn4U+cLe2aFbz+
 WO2QG/OmD7m89FGSK9VNC9bcnwyfhHdsWORw77kZavi1ktvL2aQlEcZ88zzp8bLZeM
 Bh2drpm32djaQ==
Message-ID: <sashiko-outbox-274537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/37] drivers: hv: Remove redundant clearing after
 decryption
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, 
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>,
 "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>,
 "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Heiko Carstens" <hca@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>,
 "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>,
 x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-12-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-12-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:50 +0000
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drivers: hv: redundant zeroing on VMBus ring and UIO GPADL
  buffers
--

commit 89e7794305dd99801d100d4deb41feaf5d247594
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

drivers: hv: Remove redundant clearing after decryption

This commit removes redundant memset() calls after set_memory_decrypted() in
Hyper-V page allocation paths, while keeping explicit zeroing when decrypti=
on
is not performed.

> Successful set_memory_decrypted() calls now return zeroed memory. Remove
> redundant post-transition clears from the Hyper-V allocation paths. Keep
> explicit clearing when a path does not call the transition helper.

[Severity: Medium]
Should this cleanup also drop the redundant zeroing on VMBus ring buffers a=
nd
UIO GPADL buffers?

Earlier in this series, commit "x86/mm: Clear memory after successful
decryption transitions" changed set_memory_decrypted() to zero memory
unconditionally on success, including on non-confidential VMs.

In drivers/hv/channel.c:vmbus_alloc_ring(), the ring buffer is allocated wi=
th
GFP_KERNEL | __GFP_ZERO, and then __vmbus_open() -> __vmbus_establish_gpadl=
()
calls set_memory_decrypted() whenever !channel->co_ring_buffer.  This zeroes
the entire ring buffer twice on every primary and sub-channel open.

Similarly, drivers/uio/uio_hv_generic.c:hv_uio_probe() uses vzalloc() for
RECV_BUFFER_SIZE (31 MB) and SEND_BUFFER_SIZE (16 MB) before
vmbus_establish_gpadl() calls set_memory_decrypted() when
!channel->co_external_memory, doubling zeroing from 47 MB to 94 MB per prob=
e.

Passing __GFP_ZERO only when newchannel->co_ring_buffer is set, and using
vmalloc() when !channel->co_external_memory, would avoid the extra zeroing
on Hyper-V guests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D11
