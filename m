Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACB2606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUv9e4+f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBEA7112562;
	Wed, 16 Dec 2026 08:34:44 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEAF210E5D5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:19:46 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so352343a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797344386; x=1797949186; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
 b=tUv9e4+fjAi+F5bUPaUUNByi/nL7kSDHgwEE442Ox4+8NfcaPe0EGI/V7VHB4HeL79
 geNOyvgzsh4Izy8TN33KQ4V7k8iCEWMBa6whVCyPw1thq+mW5vChnq7Wqyec5SC7QvfW
 B+lPHKbYjvpXbSG6K+R9tmT+toS+L5A3HsRQIhq5rRWib9NF7ueXNwGPYnYUlDYYnodx
 b/1SHwjunu1l5Bmgch+EjCJJbWfZb3V4VxExs1i+D0w792gsYjeQXljeOsmczIgmoq3w
 1cdEC02XdhkZm2s2f+pxuCMheK4B1gw+f3oUnBjYKOSRlOePQqIqhJk8172S8aqzQqlt
 6bUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344386; x=1797949186;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
 b=Xp0/WKmOs5S8MOJOdhKE4rsegB4RQG7QiS3J2RsmdNdHt291zJH2ACQNekLXRdhisN
 WCAaOwEPJBoxV8WTCgGwbxCnDEqL6E5y+/vqqbW6QqhLACNqDseoansDuzgGU3dtDOqL
 XgW+hcqQ3uSQdbxrRqtfVtBa4q9VQ/INif2g1pbwbesbVJZahPLVrHUd+ZEutrYlHJc5
 sgfVIsUCE4QxxA9Yu8n07WfbcskSrPfrvFsoYVkVNLIDO17TTXQxsZGjZH8RxPpBTlDV
 RYO9cO5FGjRWMu4jpndUWSpjTcQ9+iDrGfVTSdsrGhKuPHZcCPmmQ7ekd7HnPYJsIfJh
 pzwg==
X-Forwarded-Encrypted: i=1;
 AL+hErE5iYwTwZlnh9juNnxPkIZLTf2FdqI+GymmxY4NDbBN6uqAWplHPI3RoWqyu1iCk4SPkd8j4yAFpnA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJRc+LybFii83czccaxou+yKmXsrDQhMJLh+zJYROcEH0cbTjA
 e1fn3TfnPhUW8omHntvtM8OJkvWZmBCzX8LXRvZI3ALckafAMauNjkaw
X-Gm-Gg: AZFdTZd3qwt3xyVRly0A4slWKCWKVmWyZI/xPfYdzxc+g+LeJJS0u1HIf/q5IRo83Ui
 /V1BHMkC+ZkBZPritR0CMJ+ENKPN06GplDjko8ljrShQ7EPedWmSDq6xWAyBHhu8YgRmA7BZiKM
 y0juwd4tYaYUWgbLY0xpmzVZW5X8/U5OFxjWWgon5cIH4krAjblpk24OPtxdSx9h/l/vm5QxdLT
 UVsBLnwwrdyNz+QEhNGzEkNJQLyqLEYcHwKClREndNSFfgh510wwEQbYdfnAkJDysMn6LN/JkyR
 utiBr8ZkLHBtb6uFdBzxFVoK9y6W6Udu2PGtaxI5yAo9PO00UhtiNfbdKKkzEjc1JT3k5lYAPNp
 aX5mDK1tdOJnj394cjjipbvZGvJHNeLenn0QnyalTPgZKXzaAklSLno6staU3sCd3HjexO37j5X
 l14ban2JoEYBbUopLew2Vj0a0M+SYhudiYRABRY7ikqzQcBD5aGCifKQi3ssZnGsZlBoCeICAmn
 tF1wtMB8XvMvz/NZ+pkloUIbtFanaRehKw6sLS5jqqwFiEXsD6rPr31ZZyPywC5lXGlOF0R8RnT
 0w7dQLx0L5zRuwOIeSD8/Bv+9mJF5jOQJaZJdyMJWy8IsSHtJQ==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id
 98e67ed59e1d1-3b93147a250mr1972311a91.20.1797344386119; 
 Tue, 15 Dec 2026 06:19:46 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc43a4b3sm14301244a91.4.2026.12.15.06.19.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:19:45 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Kevin Tian <kevin.tian@intel.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-mm@kvack.org,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:19:24 +0800
Message-ID: <20261215141926.23005-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
References: <20261213005548.9685-1-dingf3ng@gmail.com>
 <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 21:54, David Hildenbrand (Arm) wrote:
> Do both of these interfaces allow for passing in a read-only file?

Yes. udmabuf checks the seals of the memfd but not its access mode, and
exports the dma-buf O_RDWR. With an fd opened O_RDONLY, for example
through /proc/self/fd, UDMABUF_CREATE succeeds, and a shared writable
mmap() of the dma-buf stores into the file. iommufd accepts an O_RDONLY
fd for IOMMU_IOAS_MAP_FILE with IOMMU_IOAS_MAP_WRITEABLE, and the device
can then write to the file.

> I don't quite like the WRITE indication, because it gives users the
> opportunity to mess up :)

> Ideally we'd just not support read-only pinning ...

The one user is iommufd: IOMMU_IOAS_MAP_FILE with only
IOMMU_IOAS_MAP_READABLE accepts a file that is open read-only today. If
Jason is fine with requiring a writable file for every
IOMMU_IOAS_MAP_FILE, the flag can go away.

> I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
> spelling that out.

It does not call memfd_pin_folios(). It takes its own references to hand
the contents to the next kernel, and nothing writes to the file through
them. v2 says so in the commit message.

> s/will/may/ ?

Done.

> But also, why do we have to specify that only this flag is for
> memfd_pin_folios?

The comment meant that the flag goes to memfd_pin_folios() and not into
gup_flags. The type says that now, so in v2 the comment only says what
the flag means.

> We should probably have a dedicated __bitwise type for that. See
> fop_flags_t as an example.

Done: memfd_pin_flags_t.

> This function is getting ever longer and uglier :(
>
> Any chance we can move that into a helper?

v2 leaves the pinning code as it was, renamed to __memfd_pin_folios().
memfd_pin_folios() is now a short wrapper: memfd_pin_writable() does the
two checks and raises i_mmap_writable, and the wrapper lowers it after
the pins are taken. The kernel-doc moves down to the wrapper.

Thanks for the review. v2 follows.

Ding Feng
