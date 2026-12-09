Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8CC606A681
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR+YI+UM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29D5A10FFE6;
	Wed,  9 Dec 2026 07:28:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A55A010FFC6
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:28:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7425942A31;
 Wed,  9 Dec 2026 07:28:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9059F1F0092B;
 Wed,  9 Dec 2026 07:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801331;
 bh=sU9yXQVdf0SI0tXX0NCoe5vmUK3MPO621I1VUsyeLCA=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=kR+YI+UMY0f7Fv+14MXrLvGSEX0Wi6vYyRd8yrkD3nyNzYDcgiE+1RfUxnse/oLbK
 ZJFWNhrxSZ2SPRURIHrjocF7mi64OcBPD8qZvbFJ1sjIze/9aTSDocXljzcmxERqXJ
 ushEbPp7XXqhHV6CqBNL7YOVCM0WuHUR7pYLb9XmpVlywGDKS4OxBDrUrBwNVZzRBg
 aSDcPM1eZ9glZMiflSWmBIdlUL0EegTjjySvykJqzTKJUsXgjyJ5GCH0u0Ug8D1+aw
 zqA/Mhjn7Yt6R3kfgk+uq11oOF9xZzVf1QUowNOuSKdOFtqgW5JlDztNn8jdB37C8w
 N4sKLJE+s08UQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
Date: Wed, 09 Dec 2026 12:58:32 +0530
Message-ID: <yq5a1p7qud3z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 02, 2026 at 03:24:30PM +0530, Aneesh Kumar K.V (Arm) wrote:
>> Clear the final mapping after __set_memory_enc_dec() succeeds.
>> Conversion may change the contents, so zeroing must follow the
>> successful transition.
>
> Must? Why?
>

The "must" refers to the zeroed-memory requirement this series adds to
set_memory_decrypted().

Currently, callers such as the ITS table allocator allocate memory with
__GFP_ZERO, call set_memory_decrypted(), then clear it again because the
transition may change its contents.

The series introduces alloc_cc_shared() and makes zeroing part of
set_memory_decrypted(). The allocator clears __GFP_ZERO from the
allocation flags and relies on the architecture's set_memory_* helper to
return zeroed memory, avoiding the redundant memset.

The architecture determines where that clear belongs. Some architectures
must clear private contents before sharing to avoid exposing them to the
host. Where conversion can change the contents, clearing must happen
afterwards to guarantee zeroed memory.

For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
final shared mapping contains zeros.

-aneesh



The series update the set_memory_encrypted interface to always return
zerod memory. The reason being we currently does zeroing at multiple
places. for example if we want to allocate a table like ITS which should
be shared with the device/host, we allocate a GFP_ZERO memory then
mark it depcrypted. Since decryption can scrub it, we do memset again.
To avoid this the series introudce alloc_cc_shared, that make sure we
clear GFP_ZERO during page allocation and do the memset later. Now based
the architecture, the private to shared conversion can require that
memset before sharing or after sharing to avoid leaking data to the
unsecure host.

-aneesh
