Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0B0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BYRGLG52
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B297B10EE5D;
	Mon, 21 Dec 2026 19:48:03 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BAA610EE9B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-94f7bb4890dso594868285a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
 b=BYRGLG52b68b1mAVVFUEgM4Nz1lI1/JqWZk2VWO0AZwfQcGnTQ1+ggQw8T6oJYF3bB
 goNJepiH2nkQbvWNjpuTI0l/dj6UZ006VAsnAwiKr5V5XVggSmQMvhV9FLfICqwaK8Ak
 CFT9ryitTQ8fY2kvAU/ohm/SEEuAwHQmgmV8Ml01X3G5lmNYUGRip/RGGuQlB9xBYA5n
 E6y3r/H/qcG/ntqo9LVo2R3h7dQDovZKjtEvrD7btX0joS8hBufIb+lUM3R36V5XUUZd
 CTs5/nAqyeSttxLdO4B1sGZ+915ktV0xdP9uHgErW+H11JUfgWIauXgK0VyofGZlf05G
 EfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797882476; x=1798487276;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
 b=Up2/Tx6XFAzcvy8x3k61zjKcvf2iPr/gu/Nk1Dfodm1JDAuZUoVXu0eLUq9dpxfSwA
 N3EqNGf+YdpAZzZodiVwjLQ9owPW//T2KotkwuBEq5AEYWWby0qlJ1sWaTG7O/ZTcOhR
 DI0jUCmPX1lDdbnU49uADEqwPzNXFP0UxToXLgsYSZYsg1SXDCy24aZ9JKT6nKDonTGf
 V0dGwHZTliMAuc+4K8vgYGGBrtbFx7NXDDt29AVsz3n+AmXEYbR3t6bhv3zCB6CQIZe+
 V8kPpcdNnwYA20/j2iKxDZkd0Fya3urCoGb/QZqjUcq1UQ8HotCopQbTFlHWD4UHthB4
 O7Mg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbDd8xIHTnmZaZBMI1Q+4R695Zpv+6NJesuD0xC4G8wEsg0je4/LJN+0FsztAVX+jgj1yLtoX6yQs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOOEu8LJ9kokmw+BoegvjcFQo8PF1LwdkRJUhvVI4vrH3++dW7
 VuqVw4mXGda7zyBJaFfkajcG6qlfy1tO65FC0vYfm6z8N9DLaanocgb0OQwABgKK+hk=
X-Gm-Gg: AZFdTZedKQcyDTVuqZ2G75Z0Ctv/I4r/LY/xC8nIHC1Zf1Z/j4upVElzjPGgCq3P+Vv
 vt2jQu5ru+R52h2QpxjhAkRpW34L1my8zrMEhGLWW5HJNcCxL50Wi5kUJbAF2+NlP34qZm2y5WN
 q7KojeNlY+XeygPs2+sBwj+Mp4YuRyUmo2rkYz7ZRcWgrJus6y3MJ7y/NwpZ39TLRmeAe6cFnme
 Nuyzx8dQF/YKX3TKsULycs0pbJ+GQyn9ZBMbln6n5ZbPg8sWaUptu4lIS3OWPe9rAyKw/0Uc9Jt
 c0Z5RB1TVeRKfYJbnueD2B3oZvYs9yMl82f6T1kMt/EtubfmlxQBDynUu8uqiBHluekT3P6LK6J
 cvzr39KMn6GqTaewbtqA2nX9d5Vp8MU5g6es+1bf8D8A/rX91pipjpDa02OWC5Iwy0/hMNqo4C8
 /GD+TLSwLJGbCFbaHRZZiscHJepQeSe67+yjE5vGdxmOCZs8/NczT7ohujHwKOzu/dW9yUqQCKj
 aXfFHkxVYxm8B+hgvwpug6+jqz1poafT21LnsWeTYpxVUTLO3aPejiIXH4+HZVK0pZLG3lJxyxP
 i503/wQyJ7JljMVFaZjL5LV3tzipC73NzOkp9ycwZs7amTvReJlY8GVcLQABMMWPwXwvDw+XD2P
 o9/YaPgqMoDXDhBrjU25UJYOwEYlAYq4=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id
 af79cd13be357-95571121151mr329571385a.71.1797882476362; 
 Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca
 (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net.
 [142.68.97.81]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xfjMR-00000001OJT-1BBs;
 Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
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
 Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
 linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason
