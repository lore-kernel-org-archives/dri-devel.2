Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E73606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROEaDOFQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2DCA10E4C6;
	Thu, 17 Dec 2026 05:48:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72BB510E4D2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:47:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E8B4F61FA9;
 Thu, 17 Dec 2026 05:47:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23D01F01568;
 Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486470;
 bh=oNaI+SuETvGkGa8VGu6LvdW9FKIaQewLpIuh6JO6G0A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ROEaDOFQiXKpACUHeJa7oXYLdqD1jUCvrhcwFD8knOmOgybgm5xULfAyemzChtEKD
 AXm3PWcJuoB8Wea82zPVDzr+Zk1WJeCYBoVK+ajiIg/WDvAA6q3VwAsSIzLqGJHbJI
 Ny8UEQbRQQeZSXFQKiax/myB9QSgSABFUh5ipEvURfNhxjxhXIeE/+YCKFLQ2sBRPX
 k16b7Lklwpr2AFvNE4lFQsBUDwt6IwND6Cc6zJAU0XbBrLMwgc0qqryXm4sWqEVyjH
 Tk0wLpEhTscYvWEsCnuWrWlGBiaQ2dlVfRF2Bh4RnPcwe/56lm6p7+0IcMNoiRLa1R
 IEj4bByOl3rMg==
Message-ID: <sashiko-outbox-274536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/37] mm: Document zeroing by
 set_memory_decrypted() and update the fallback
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
In-Reply-To: <20261216053807.127524-11-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-11-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:48 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: stale no-op and arm64 notes in kernel-page-tables.rst
--

commit 5f3f82d7eb675de7408ad0c1862ea41635d549de
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

mm: Document zeroing by set_memory_decrypted() and update the fallback

This commit updates the kernel-doc comment in include/linux/set_memory.h to
state that set_memory_decrypted() clears the range even when no encryption
change is needed, and makes the generic fallback zero the memory with
memset().

> diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
> index 27c32fbabfec9..43ab0d62b87e4 100644
> --- a/include/linux/set_memory.h
> +++ b/include/linux/set_memory.h

[ ... ]

> @@ -21,7 +25,8 @@
>   *
>   * When an architecture does not implement these APIs they succeed witho=
ut
>   * doing anything, so a return value of 0 does not mean that the permiss=
ions
> - * were actually changed.
> + * were actually changed. set_memory_decrypted() also clears the range,
> + * including when no encryption change is needed.
>   *
>   * Callers that depend on the permissions being applied must ensure that=
 the
>   * architecture supports the required operation for the target addresses=
. The

[ ... ]

> @@ -186,6 +191,7 @@ static inline int set_memory_encrypted(unsigned long =
addr, int numpages)
> =20
>  static inline int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> +	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
>  	return 0;
>  }
>  #endif /* CONFIG_ARCH_HAS_MEM_ENCRYPT */

[Severity: Low]
Should Documentation/mm/kernel-page-tables.rst be updated alongside
include/linux/set_memory.h?

The "Unimplemented APIs silently succeed" section still states that the
generic stubs in include/linux/set_memory.h return 0 without doing any work,
which now contradicts set_memory_decrypted() zeroing the range.

Its arm64 section also still states that the memory encryption helpers are
effective only when the kernel runs as a confidential guest, whereas
set_memory_decrypted() in arch/arm64/mm/mem_encrypt.c (updated in commit
"arm64: Zero memory during private-to-shared transitions") now clears the
range even when crypt_ops is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D10
