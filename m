Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B38606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlJADRMM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FF1B10E79D;
	Thu, 24 Dec 2026 16:35:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2B0A10E79D
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 16:35:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8CA5542DF2;
 Thu, 24 Dec 2026 16:35:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127E01F000D9;
 Thu, 24 Dec 2026 16:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798130131;
 bh=9xVR4Y/sEhggtZKH5jj31YJt2Jv0+dgua3NKwv71syA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nlJADRMMUHo+WLYSHVTjjB8YjirfGmAXqY0bPRw6BFYN002r3qnU9FJ9xsACF/Lwj
 dWN2BYBN48vi/H1Heze9CmBeAtLWbVCdXwiA1EA3KsnpvqLQKUMusRRArfDz4AyYT3
 U5rp2Sg9tEXfr++LsIqYYs1EPl9/+8VyYAtT8mfCjyZYT9dp/Mg058ihwOE94u9dII
 ZEhUQN51MuYs8tqUK9ZHycV1mgFHGg98eKEAnL8iEmPReDhkbCubhkH9tfHv2nBq/l
 R85DN+QKCVge6v9ZuTbYjYqAqoPt5rUU27wF+DZP2xXszOEbgclXmy6jJNw5XgM6cl
 IiiOzHsCG0udQ==
Message-ID: <sashiko-outbox-287510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dma-buf: heaps: system: zero pages after
 set_memory_decrypted()
To: "Ying Xiao" <eagleshaw@google.com>,
 "Sumit Semwal" <sumit.semwal@linaro.org>, 
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 "T . J . Mercier" <tjmercier@google.com>, "John
 Stultz" <jstultz@google.com>,
 "Benjamin Gaignard" <benjamin.gaignard@collabora.com>, "Brian
 Starkey" <Brian.Starkey@arm.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>,
 "Jiri Pirko" <jiri@nvidia.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jacob Moroni" <jmoroni@google.com>, "Xuehao
 Hu" <xuehaohu@google.com>, media-ci@linuxtv.org
In-Reply-To: <20261223163412.2131173-1-eagleshaw@google.com>
References: <20261117155431.1654298-1-eagleshaw@google.com>
 <20261223163412.2131173-1-eagleshaw@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 16:35:20 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-buf: missing cond_resched() in system_heap_allocate()
  zeroing loop
--

commit 7ffbb3b4d8d1516ef224f8a3b9bb68ccca6e9bfe
Author: Ying Xiao <eagleshaw@google.com>

dma-buf: heaps: system: zero pages after set_memory_decrypted()

This commit zeros each page in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds so confidential computing guests do not
leave ciphertext in newly shared buffers.

> diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/=
system_heap.c
> index c8959eadc71d1..08881bf76e748 100644
> --- a/drivers/dma-buf/heaps/system_heap.c
> +++ b/drivers/dma-buf/heaps/system_heap.c
> @@ -72,11 +72,19 @@ static int system_heap_set_page_decrypted(struct page=
 *page)
>  	int ret;
> =20
>  	ret =3D set_memory_decrypted(addr, nr_pages);
> -	if (ret)
> +	if (ret) {
>  		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p=
\n",
>  				    page_address(page));
> +		return ret;
> +	}
> =20
> -	return ret;
> +	/*
> +	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
> +	 * from when the page was encrypted. Zero it now that it is decrypted.
> +	 */
> +	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);

[Severity: Medium]
Can this memset() cause scheduling latency spikes or soft lockups during
large system_cc_shared allocations?

dma_heap_ioctl_allocate() passes userspace-requested sizes directly to
system_heap_allocate() without an upper limit, and system_heap_allocate()
calls system_heap_set_page_decrypted() for every scatterlist entry in a
for_each_sgtable_sg() loop without calling cond_resched().

Under cooperative preemption (CONFIG_PREEMPT_NONE, or
CONFIG_PREEMPT_VOLUNTARY on arm64 pKVM and s390 where set_memory_decrypted()
never yields), decrypting and zeroing a multi-gigabyte buffer can trigger
RCU stalls or soft lockups.

Calling cond_resched() in the loop would avoid monopolizing the CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223163412.2131=
173-1-eagleshaw@google.com?part=3D1
