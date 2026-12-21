Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CCB606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OcEXrUH4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F0F710E126;
	Mon, 21 Dec 2026 15:48:00 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EB3810E8F1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:47:53 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-5604f82e240so47022401cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1797868073; x=1798472873; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
 b=OcEXrUH4cbJV3uTTjl8n0VrITORWxe5G22x/EMv34lMxKlJFZye0Po938OjZEpXQAm
 FdhkxWRtC0MdtsuKbewo/52337yzBSvSxqufJsV/l5YPliiy2Zk9848SzEKFZ7KLAoOx
 vQ/OgIwqg8WO6UB88lWWGbpjrGzzIGbqPOQQViNoYBqlb4B8vDCyA6KGar34xJnTodD0
 JXcQ78j2ANWbjxVoeXPf0khSp+BbuYfB2fb492KbPXRdFFCw/XomaFxbzhrqPH1fiWJN
 525GLKBRIBW3ZjERx9nbRkej274Ytx1M1xpc1V+pwLc7JiWHqiBs4s0K8TrkFXSDXVcH
 nKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797868073; x=1798472873;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
 b=QtwZ0bI2ecIcXKmzVhWNYkILmgKBRE0SytIujDeQxdZxiOw3dN2YfkWDUoRaJ0TRcQ
 IbplDNbkbNe4k/OxkX8WmOC+PijYfAZCt0qQ5u4fBKypQ+eLBmCDKKEuf0rBbuGcU1Fm
 Gl2e5tA8DjDxY5WHShzmNJ0mV1WMZjavaEKRt5ULJBi4xCvZ7OcB6JqIuNcHf9USt7ZY
 16uRUOVEtE/zwM/mw5f5MSnJ2s+c0lq5cllWweFskGqk47JVteNaZUSUwp1sb1jC62C5
 VVgUkZCd+jDur7kmnBjGMLG6uR1rUIJQKB2RryBkhnEon5qO5EfDM/iHE/PtBu3Krv6G
 T7hw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqOyR/Q4Vg65nr+HFEKgGF7jnwPPAEcHhEYRqkHh6nhyDPZKEQk0af30xLdoruq/qP9n1Ob3ZoehE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGqQ8E3ez/cDWxGSJVnHM8RbFfBG/uX0FSmUkrb5wSL+XKvl2xz
 j5AWlSPQsu/+aTxSqR4Zbds/i8D3Hk1hptVhDUZWAF8qO1/e8mYkv/U5nbO2p/X4QEE=
X-Gm-Gg: AZFdTZeG7NcqzAyZu3LIFdP0othAT6ZrhP7+YopfiLoozeEy3mXEaYnGTIb37SLSo2/
 SY5QwnGvV327um+sMxRfNFPtiyx0qdZ/FysVhsa0Qo/PzdXggIZKXW8KGkEMyaJHRTCkrbExgFM
 Bebr2Dfuovf5VT0a+OzhCLNNsVwQ1unqan8zBLK5qrhpzS3CpISoizy68+WDn+ykARnhA8Dfa3u
 S06elH/Pgc+v8dk8e5xSYzo5wgucLhq3evnUescdPKBPGegRVgr5SOCOxIXu4YRZrY6TeSGf3LK
 jC/xeVDYO4X/ce1mKFlwdB/26bGzIDpbBV98s/Kd7apKrd9Xuw7GPC7tan//pCmEV/PdgSXIoes
 LsFfqSDwhxwSsFFkOG5ols39/lq81iFfvVsEXvUQX2OatMWWtQgzWcLbQxoGpAaY0O4Zbox4Byp
 iNzeQwSF3u4Zmocf9wAENJtdoaszcCZVOZW5EgDoIs/r6WoXCYOlJRuI1DDTKSg/56DuoPU/Fnu
 F/Vl4RuUcwGWyWNZYoEmlt9mfwlYXzKkzOBwDEkMFL4OAslirPTHhDHvoyOvDaNMOuT5lWuWjt6
 iXEvDaGcE6tBW0C/kJmMveKbsiWGqXFAHcoT3kouDNCs+xYVEK3zEQF2LfEp8e45FxHXNm20oxv
 Ejwf72cGnvdzIJSb6EWMpP+WPfhWrqss=
X-Received: by 2002:ac8:5dc7:0:b0:536:61d4:cc6d with SMTP id
 d75a77b69052e-5606a620b24mr123630941cf.53.1797868072905; 
 Mon, 21 Dec 2026 07:47:52 -0800 (PST)
Received: from ziepe.ca
 (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net.
 [142.68.97.81]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a669940sm65125521cf.16.2026.12.21.07.47.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 07:47:52 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xffc7-00000000hHV-3nez;
 Mon, 21 Dec 2026 11:47:51 -0400
Date: Mon, 21 Dec 2026 11:47:51 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Carlos Llamas <cmllamas@google.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 "T.J. Mercier" <tjmercier@google.com>, kernel-team@android.com,
 linux-kernel@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
 Benjamin Gaignard <benjamin.gaignard@collabora.com>,
 Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>,
 "open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>,
 "open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>,
 "moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
Message-ID: <20261221154751.GB134039@ziepe.ca>
References: <20261217234536.2274583-1-cmllamas@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217234536.2274583-1-cmllamas@google.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:45:36PM +0000, Carlos Llamas wrote:
> In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
> DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
> attribute flags. The DMA API expects the flags to match as explained in
> commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
> released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
> as well to silence any "device driver frees DMA memory with different
> attributes" warnings reported with CONFIG_DMA_API_DEBUG.
> 
> Cc: Jiri Pirko <jiri@resnulli.us>
> Cc: Leon Romanovsky <leon@kernel.org>
> Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
> Signed-off-by: Carlos Llamas <cmllamas@google.com>
> ---
>  drivers/dma-buf/heaps/system_heap.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

I think other than debugging it has no effect..

Jason
