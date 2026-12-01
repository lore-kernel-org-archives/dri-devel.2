Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7138F606A32E
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DzicuxUV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD75E10FA90;
	Tue,  1 Dec 2026 16:22:46 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F163410FA92
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:22:40 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-5366ae57896so121319801cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
 b=DzicuxUVcH0rN9Ktk5oD4pEsN33Czo3PH60H45UXHVwjktb8AfziN8BRgfhnAHcnLb
 kw+VzxEZ/JJ1MS0fj3FiGM3/nhXJBr4eQRvg+5isxZqvmF5OPgyYkdZ2/BPs9e7aCQrT
 87zFvGOrWJSbogqE4iWVCChwIeEiRXv5zve9FnZiW3g/rtwj47IkC/rMk+cJuf2aux7d
 BPLuku1cpztOlL97BFLUoR5R6s/QG8LURwy3t0tKZUlJN5WIYFk1xCaQZ++QoHvmkRUU
 VtOcR9Wz/Qgt78/QTebzUYMwwyRaBFlABtCdIizOy2J3f/D/huxJmINIVA8uG3HaOhGP
 R5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142160; x=1796746960;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
 b=oigtGt7FY3QctFuwEqIQvyAwvyENs6Sw/SZGy8B5fbO5oQMpDs3x4CBM+6NlVxJ6Jo
 do2/LXcykrv3Rqg07eK8AbvKMSY9j69bL3kg+WYXRnsKhk61BkvpawD9j7xFTBE0QaP5
 P5wxADJh9s6MaA0HrBQp0/G/Nxpm2IL4JES5beBDM/PvEOwxXHDwJ1kKJy5VPz4GRQGE
 umfU7aNCaVc1GeFB3ENowFNUOtEEhHTY+j7QR47z9srl+93Ger7CTDkKiL4tNtwTzQZO
 /0hMa5Hkw7Ite3LCXgv6bpuNq0YK/JcbnyZiDVy9Ef5JANNGfME8OG4oOrWPVQlnalvW
 ojSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEB2dnxU4iadoIXDbSbALmsFjXS/B7HESIpRORKrivwhbPNuRRqNVhwIhgSyTgrE8F2aarjA5s5aDM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+nYfigePwXXlpwstZf8N+nwtMHAo1/EgsvuNivbXkkRiKLTzFB
 ieDr3orqU6VxBUNMCPd5WTmTzYWXUx/3js2Zvrj7VZo6OY9r7FeK3xZNR3PvmFdMDHM=
X-Gm-Gg: AZFdTZeL7fWmZAkm0x/yt1fZKH8FVaDiWxmfB0VOpnWtGyWUPOD/0wCMJfY7Sud55HR
 EjVdAiWjTK/ByeOemC8V5SG+kqJ8OrHk9Br5Ozdpgs4XX5FbuliypiQEw4cg0YwVlqhXVnujKRx
 2UKu+lERCoVlxiUw/qYoVfpjIwlreJL8lBvNwsd3URNsRdBUw60h+D4wEO0KL0k2mkRCPj9fAy+
 e1y5QFZgUQ0m7K/uGdS7RcX1Abms/IETJTyErTCxo1fmIRERQt9b55AXI7scjo93hSW/YE+ENtu
 4edEMQLT0D/cdr38Jm1kGoMOhOyD2sRXKdMMHt2wqphqiHeVj8DNj1FH/kJoZ0TlPYn7iF7HCY3
 yxklkix18CJesyAjcP4LP3Hyw3R+v3Qu1JYE7/po9RjmQFPyszupRHtFqu/eOPAU/CIlo2U6FTO
 WyAowrxvhISZDeIAN/F+cle5jJKcP+hSMs4Y8GHGZS3HXVbxxFJlNAVc74E2E5eKqqeOKD1nI8H
 iXlF58sTAWNI0o14GZD3+JvsmGqIx73dPj3wK4zEAY7JIdyz/KpcwLfC1F6J7EMWla39PqjFYdN
 n1I4Gyayne1knJvYNywUZ1VbKQ==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id
 d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801; 
 Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYQco-000000019hR-2jDf;
 Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
 Matthew Brost <matthew.brost@intel.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, Kevin Tian <kevin.tian@intel.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Baolu Lu <baolu.lu@linux.intel.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
 Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
 treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
 Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason
