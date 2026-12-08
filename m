Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AF4606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HeN1XsIG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A63110EAF2;
	Tue,  8 Dec 2026 00:01:37 +0000 (UTC)
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com
 [209.85.219.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EC7F10EAF2
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 00:01:31 +0000 (UTC)
Received: by mail-qv1-f42.google.com with SMTP id
 6a1803df08f44-9213f004a14so56262646d6.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 16:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796688090; x=1797292890; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
 b=HeN1XsIGFUhX5eWWWBKAq81qB4XNYP/yby/U5ZvmJ3hWg8/fle2koiBdYAiKDf3oLC
 gLecoUgWDIFEYqmhxxLw+gY426mKLQpSCKUXICWsPmoG6Xv+A33JUKyPn2bz6x7Yc9rY
 FqijApQIkqkvMlh0pyx2gw+w/Z2Ioz3J5dWFqDhrSz0tsvitJHWOmvbDoh/bJem196dl
 qofEotT0/K29Wi4MxaMb7VXNiSMSrsPlqVN56bCAFD9d3cN1zWQVPGG2w4Z+u4Bvv4xi
 i+9qwVAMxgPfes22WXUxmwpThqkhG42SO7wcLIJyqz+6pZAONd2Wy49EmhFzErgcRNxp
 fncg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796688090; x=1797292890;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
 b=vDQD9C52hGQMvv/aoJhahev0rti8V3POCTLarLgmf6WU6QYSuJiuk/yqvpapwU1SaI
 iYCBVOuFln03Vz7N8lP2PZwL9LsvIjwdhklWQTNbYBlBD3T7k7bHE5S9BXxuZxGtKfva
 ryvMgzwhzPMGJuo1hCS4cr2RR/Z3tr+vUxx+DcFA6AombYovJaXy17rBXwAgU8fODfNJ
 SnmEU9emwoV1DZ1r5cZB7SRvqy17txnl6NCdkun3c5Zzt4B6i5R3B7m3fQXZ9xpEiS7i
 f1FX7axR927eSK4HgyxI4YDwDftiaF4g/ZLjwxNLC1cb/9BP06hQTTsws6AQ0ejuoGmT
 /1iA==
X-Forwarded-Encrypted: i=1;
 AL+hErEa1hhd8NbfF68Jzu1hpKZHr4HdBUKulsSp0tZNPtGxF2Ajv8dCdnGh9e2aF46SvG5aRzVm1LBwSlU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8nx9VC74WsmSg6C+UxjKe0lGI+pgSydktpeWBZx5jxNO8QB5or
 /ZddzOfnWUsI9clvEF8o/iVEi+jy9YJkLPsoWncHsCo6QNSIHE9kPtKpDTanX+sj0bk=
X-Gm-Gg: AZFdTZemqtaCVSPtNks7AGWbP27/LncAObzLrbiD93tGlo1yP98jLH/SvK7iJkWqzPp
 bdoH5Lyy1cMW51StsvMI4jWu+q7goh4pp3VNv3+66A4DTla60c043fIVsRWnEDCj0QkTq+vP3lu
 sgB+ifsLfXqSwAqXGqCq6H2/SMDe2uaCbnXhzrOGmmU7mKnTqs8mH5zISQ1jb00lBxl4ulmt88U
 wEfLHJPhdRh4p/ySN5vTf1pbMddQQ+8QLn/ma5CYVjadRbpmIodnHLp8vyR1uq8d7AjToTG1F8p
 ts32Vyam/5sxGG82gMnJ3TzqI3KW+8KlimACyNOWRG7RUOxJ/yOURjNRVjecmqQFh12viyRLpoS
 rdCp7VZsI9MstAgrwQYmv/eOgEdc2YLn3fN537icNebguZh66pElYzswAqL7MNOQVLJfA4ALZWH
 62yzoCcsOxyA9Qmvw801JrDB8unIrWq4Ork21OBej1c1Z9FayyJ4rguGCB/oFX+Yg3K4PDd3lba
 fKvEcMfXl4/pNiwnGvZz8mivlgSyxeMyUW+ZsKSdjBtnfD4pZMadpujvmZY860cGcrOWL/lLlQC
 aHnvYpF8fGRqF4TEfXJFm8zFBzVX5byhdJyUGjXRWMwFrQumFtYsp9jaRKelhcJ9jfp8gq5YlwF
 R+L6IfUdN
X-Received: by 2002:a05:622a:a19:b0:55d:846f:ca79 with SMTP id
 d75a77b69052e-55e38d73324mr190205291cf.55.1796688089859; 
 Mon, 07 Dec 2026 16:01:29 -0800 (PST)
Received: from ziepe.ca
 (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net.
 [142.68.97.81]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05b6264sm101372636d6.43.2026.12.07.16.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:01:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xaie7-00000001Zcv-3Q8H;
 Mon, 07 Dec 2026 20:01:27 -0400
Date: Mon, 7 Dec 2026 20:01:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
 adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208000127.GQ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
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

On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
> On 07/12/2026 11:56 am, Guanghui Feng wrote:
> > This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
> > that returns both the physical address and the length of the maximal
> > physically contiguous mapping starting at a given IOVA, bounded by a
> > caller-supplied endpoint. This allows VFIO and iommufd to efficiently
> > traverse large IOVA ranges by actual mapping granularity instead of
> > fixed PAGE_SIZE steps.
> > 
> > The core IOMMU layer accumulates across entries for drivers that only
> > report single-entry lengths, so callers always get the maximal
> > contiguous range from a single call.
> 
> I can't say I'm much of a fan of churning all the drivers with a fiddly
> interface which only helps one very specific usage, which most of those
> drivers will never do anyway...

IIRC the DMA API had one of these loops too, so I think is it more
broad that just vfio.

> We already have the pgtable_walk interface in io-pgtable, so why not just
> generalise that up to the IOMMU API level, and have VFIO accumulate physical
> ranges with its own callback?

I wanted to do this additionally.

> reducing the number of IOMMU API calls, then surely having the ability to
> accumulate multiple physical ranges within a single walk call, without
> having to restart walking each time, and then make just one combined unmap
> at the end, is the ultimate?

It is, but it is more tricky since you have to journal the ranges and
then be able to restart your walk. Or maybe unmap can be done inside
the walk without disturbing it, or something.

Not sure how much benefit it brings, many vfio cases are large page
and just being able to read the large page alone is already a huge
optimization.

Even if we had a walker I'd still want to offer a better interface for
getting back the iova with a size since that seems to be a common ask
and is easy to use.

> obviously be trivial), so initially you'd only need to bother with the
> VFIO-relevant drivers, but I could see a complete conversion of all the
> other "embedded" drivers being of some potential benefit to iommu-dma too.

You see a use case there for walking?

That said, I'm also not keen on seeing all the drivers converted like
this. It is interesting to look at, and maybe fine, but we should
start out smaller by adding the new API and then implementing in on
top of the existing ops, and then optimizing it, possibly only in
iommupt..

Then if we add the walk op the call just becomes implemented that way.

Jason
