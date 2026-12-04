Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B88606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kjJLpuPF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77F5C10EB21;
	Fri,  4 Dec 2026 13:01:23 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93A0B112F58
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-3874cf36e63so1189254eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
 b=kjJLpuPFe6GFhqXUjdipnkjveU2uH5YdLesM35tQXpS/fXB3vB8fGlZ1N2G9l+gZg1
 8XPlNQ5iA+DuPukFxl6tBe8NEP72TPe9qhek0ZEvHKU1PH7Y2jL/ja2fTdpxKw7oakhm
 pCtD+9vlBz8Hz4K3g2c+YoGng2Gp3+MHKPvzm0wQY7eOzVHOewlPIZ8iQZybN/Cm/fJU
 N77mqH+Uut2BuGO6xEayJuXoLgWJMM0qHxuT6tPWIZ9Rj+oaw58fUuN4hYxkd29y/Was
 Q1RRIq1X3shsaqSSqL3W2UJEphXeRiixtOhmHaBZIOx5DT/VoaKNaKc6MUhwtE1t4Xyq
 lJCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389277; x=1796994077;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
 b=DJY8dpSzQLhjH1baa+6TBO139fUrWQfM3nSwIhR16bVYv1Tz/PQ4Ckd1XF6BTTIQA3
 tbVeXUduqVXSvDo399c4vjfxZCq9pvveEs7GwuSTSVFMWGy5hH3Ov1JuCeQ1VdegJDs6
 tfOwr2yvZovsarrThcnK9MqNPAp6SZeF3zzTDYqoa/oDPTk8QcGO3W+pBkPhy5DuNDUg
 VF/5M1uU1/cBf6Mf/mVO8cK5xDqEfiqN3bnS94SoErRVziQ51cxh9dvmdnMEqp/lz51B
 zcuAnTZqz064Gb07MA5wSRH2tj/nSbC4VCdO1sjUrFprVw/1QVDKIdnbLgW3m6gAD4gF
 yN9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGds/ncoW2svEnD8NLSflziqsOaxaXIzOp79f3lhG7EcxSAl8Z3je5U5J0MTYUqdCXMd6lJxePnI3g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/QDdeAP+Phic5MRMFgKmnk3c+8hEg2c6WvXDGLZkzQTjFQ05ct
 SLcXQLOMZDm6lVEa4a+JrTjvFel5dSE1DfXF04+g7/w+SBkMGDCV2PWrpne5Zh3ZEOE=
X-Gm-Gg: AZFdTZfrUarX8GKtyHCAIilsygVknU1m4SMfoSHZJBVTONoTW923TNRMDq2QsRzoZ/s
 9eZ8EPsjl+0gqowvuGLqzE8HackwC3aZ5t9vod8beYiydd7jiff3sfIknF55W9uL+jnpnxllkPK
 5wmJ3KS6HF6BnmTMBVHMh8AjwkZPpHt8PDnksAXcpUvbJblC5y/vcwW5F0bygOGUQH+Np7vb9Cy
 qeWcpsZXBU6vfAiUoYtpMBYBufy7ebaowuHYvRrtIzacuhHQgvFDKSzSeyMujOmKC886tlGJih1
 4QSW+HycBGEy0DxuoIdiOyPM6TjtQbebZBXhAeZNUMfjvBIz/ESNeK/OnPu776BVMBuUSNXhgtz
 FQzKOKVPTRUSGXM8GFjIQhy8azV37rHpi1QBcpyIHG32pRYIwh8uv3uITbeRR0gkeGhGAD+Ndo0
 gKGo3u7wB+9jEjKWDNkjB8ft9bAauiwqzOQ3WEf9Mrl86AC1coIm9+eIVfsU91XbbuKbnQuOVrT
 OPJqI7iM7iyAzL9ZpnrGhYKAq6BjpB4RZFnlC0PkbnBsVjJSrPHr7DsPlopg3A2GNJON3FaQqFl
 0zo=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id
 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099; 
 Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xZSuY-00000009FUI-1gIH;
 Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
 Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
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
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
