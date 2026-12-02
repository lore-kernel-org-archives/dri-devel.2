Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404C7606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=awqEJIkf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F7C710E9F2;
	Wed,  2 Dec 2026 13:55:25 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F6B610E5A2
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:55:19 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-55b8cd4e2abso132002261cf.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796219718; x=1796824518; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
 b=awqEJIkfHlV0Ob+UIb4wAvVuzPfwc9fSrRxUFrq/CveMfKZqdvRpu3CKJwZG4y8cju
 8sKkb+QlkZgMfApYCch4sM/byeblcHRwlWoN1lnv5DSaTXLkwFbsbSULX/b8S5N55tjc
 dS/I4QUio5/eW+TX3OqZG+NEmOX1ZLNXxdyh5/vSZbUUVtc2ftGqHCuU2Y/Ozzwv6kqa
 0AmSdt9XyKTP0yg32XOTLvCc1AwYzWJGDTkOUcECwLcYCQbkFhfI4EeLcLVosbqKMZLy
 r7CX8W3q0NjNE913mK0+SE/uuPeSmu2VY3v0Zk3bsRta9nFyc5oT26qIPDDe/CDd22xy
 ZUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219718; x=1796824518;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
 b=2KlVMH7gMg8088WBaDSQS27psniW5O4Sp9A4ssVxC2BYqOjtyzD5fWXMuWjEhRN2dR
 3PLEnvlAu8q/XPvdsAaJWnOmaJXi7ix3wAyjY+env4fn5bS82OrIewF/1UFzS4+w99UU
 lPyLH1k26ogMRKfaf1sfnHxPaWXI7ZahhylYwBa3V0PUZDHsw2sc6Ap1POp5wJZRgnt5
 uUNNLe7TDuF3iC2ykruq4L60iRAONCOs5VJO5yu47hjGBM37U+q6NJyFVdPl/lvaRo+6
 M61u0EXXxQ9KJrL+BWeARKrS9VpULR1G1t5K8xX33UcMqPV7Me0qyeUMKw8fod7DW69K
 rpYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEwSYcx19g90eCdkiNpCtubdFDDe8v6Ky8218IrrdCx2JSRF5rlKUkuGg9aecHDtulphpvUnkzu9Z4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+FYgECHfcEtNcPE14AYoPDeW3UXbbl7yKgU/bTzxvcdnzkqpMb
 ItDLPSW4/TVc73d31YMJb7cZyr8xQpPbrYPGNKf4d8z+bXoJzimfEU2x/6TdpuGaXGA=
X-Gm-Gg: AZFdTZf57EG4AO6JxESkVYPNDEWQCnxINWoHrAhMTv3hPlAanPuSIjUOpRxk5PuPfsf
 Tk2J3D/Ak8SrqVcgy2F4s07OOTsFr9F4gmZR5c/LUaExagNlzgWYCtmRqVPsWSAkNrhPHb86FDf
 Ht7Yyb5MWQTvYiNTLjNS9fDgMVFiL7toGGpc5rVaEYLMw6gPhPuN1hEeTzEL+s7xHwYGsJ+DLUP
 jj5+en9JPtFFTFZ4fjXnids2hrcOUK3Wcl0s1TJcUc2c3lt7XzFGwcIKxSmBDLAgjyiuJhJEAWm
 TOydHxv3JosWzLHO4LruwWmsFwhxuJVmEPLjuH3TdOAYEE0hqD0Bb9uUZAmn94rlSHA1IFDirDU
 Jcniqp/bi1ynApZ6C41nHNzvaxftCJy55Z8a/+phdBJs+AFI5h7Dl+bRs8rG3GcWyvChxtvul8w
 Dsq1+1UEfyW4UMOHbL+cqY+/9W39ydr1UYRIRVGgXPSgW2b//z2dqU3SFX2xibiJ3lRK9P6FgqS
 Y1Zv3IqcY7XHxN6TQNwMnKkspb7k/hETYaikapmMVwfOatenypRozi8cUoNFGudscMQoFdn481h
 zoyY
X-Received: by 2002:a05:622a:2609:b0:55a:df3b:38d4 with SMTP id
 d75a77b69052e-55d76b5b9b8mr723301701cf.75.1796219718275; 
 Wed, 02 Dec 2026 05:55:18 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7889f8b6sm342462761cf.28.2026.12.02.05.55.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:55:17 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYknl-00000003faS-0UWv;
 Wed, 02 Dec 2026 09:55:17 -0400
Date: Wed, 2 Dec 2026 09:55:17 -0400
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
Message-ID: <20261202135517.GF351887@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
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

On Wed, Dec 02, 2026 at 02:47:54PM +0100, Christian König wrote:
> On 12/2/26 14:28, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> > 
> >> So what I'm hearing is that the exporter should be unmapping as a defense
> >> against bad importers. I can definitely understand why that might be useful,
> >> especially as some kind of debug thing, but I don't think we should be basing
> >> the whole API design around the concept we can't trust importer to implement the
> >> contract correctly. Especially as that defense might not actually exist in a lot
> >> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> >> trust the importer got things right.
> > 
> > +1
> > 
> >> I also sense there might be a deeper belief that the mapping of a resource
> >> (ie. the IOVA) is something owned by the resource rather than the user of that
> >> resource. 
> > 
> > Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> > API is owned by its bound driver. In the kernel it is *never* owned by
> > the memory object being mapped by it.
> 
> Yeah I think that pretty much nailed the disagreement.
> 
> IOMMU was invented in the first place because both HW as well as
> it's SW driver is not trustworthy.
> 
> So for system memory the IOVA should be owned by the core memory
> management and not the SW driver who wants to use it.
>
> The same is true for P2P mappings where the exporter who provides
> the backing store should handle the lifetime of the IOVA for an
> importer.
>
> Letting the importer manage the lifetime is like putting the fox in
> charge of the henhouse and IOMMU pretty much looses its purpose.

It is a valid perspective.

Obviously it is not what Linux implements, how the iommu subsystem is
designed, or how the DMA API works.

Nor do I think the difference in a monolithic kernel is as large and
important as you are making it out to be.

Jason
