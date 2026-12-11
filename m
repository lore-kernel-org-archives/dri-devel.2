Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794AB606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HJgv/rW/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC3E010E35E;
	Fri, 11 Dec 2026 16:21:56 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00DCF10E35E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:21:49 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb845433b8so2565e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797006108; x=1797610908;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
 b=HJgv/rW/wnIhjddki6qlEux8qijGtZWqTVcEQnHvW6+oQNWbSZZSItlFAETu4JfoaO
 OSVardwfeDi1ZGsN2jHZysXrIBeBNO+ckmmhqjwoxb/YmEC8Rm7GXELumkOPkGR5dq12
 vIMQVpYsGg0PLTJSjD9lkNY5eHpTeQPVgIu7KgwokBLIuqUMZUMGHQP/Mo7puIoaUVd6
 5b20hwqTljb3jQTcJVzm/Mx7fpQDBnG5tI9xmf4bXGdCWLl5ZqjRHJzbkLAE5klBtKif
 C/E0mQCdYxpIjHwxPyuA/EhJe5t7jgn0s6ZrW6iDjVClcjVByr941D0QQkcDYde2o6Zm
 RU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797006108; x=1797610908;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
 b=gnEUu6bsOeK8XV1HNuaDgHOM4Kw1lDO3fZ1x9sXhc6v4Jzb3DMc4R6D8+qjwsQmkPY
 GvGuwD6YI330vOd7eyJuT1PHSe5NEu+SLVAxXs1+a1k6vK23AFDsxAgRB7yPgP6Oiob0
 n+YiKldJXdqUlxzRMCngnHQw/8BaL1RDfKX5JicWi9htI9wuE68DnaUVRmFaKOAHGpgS
 yZ/pu7fTsnnokeSyAfDXKOzXqlj38VQX2I10ajlFRP4xkmVrmY5ZuDQsnKHwrsf2ljQG
 PnlHSaalMALsM3ogyJcKAfdHExmvs3PbmQR17BW0jA9+zuspWKyI5ntdmNXIBbzeS2uP
 pcsA==
X-Forwarded-Encrypted: i=1;
 AL+hErHu2CJ9Su+CG6wl/dEap9jybt/JuXUb2mzL5iAq1jdu1VDsa3hwjWrj+Myf7rUwNMkIDKnbtuM8Cks=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+RDJj3LKg1b5QyfkAVkDyTHUMmwx14ZJvcg37Dd4ox21nJM1C2
 gzQ22D12I5BJRcBL2oYoDk1COszLmvLLWJ7QhoCJyKCI1yK8MgqNbq5+x0n74rcyDA==
X-Gm-Gg: AZFdTZd1v7t1Pg07sPL5zPpSUP1DM+ypSopN1TPM8n7yQ1LK9ZkQs+73J9sClpdfJQx
 6uMT433K2r8HIQFCqnXGa0uBCA0ShUOMIH6vHXaZOf72cAm42+VbeduSi/FjVmOcYGl1HWcAgHE
 SOaMX23Ygu1804l0lJwExQ3U5EStrfT7obrUjM0iJExxMlsRSI4xxw2nAa+qd9ZcH7q5RczUA+s
 jSd8dQG+qRiOlrrM3y2+anv0Q9ww/hQLiuQkaSLNMB6TBszb4GJVncBKUeSQOiLyf5DcaDvfFan
 A2MkwnyBUylHCQJoL5mdFoFP9ti5LSWSflIXDiW1LfJwhl1QRZ9rJfgWTcLwXAFW0XRjYPeayzO
 8AwE1xAZiOKA9I4ZF5XVgxHr00/3YNxAsBe2lkMc6zMyMtfXfWjx59wxAFrtkMwtzCkDDByNAf1
 e1gMS1Xstir6bmOa180OZemO1JcLWoYp1wmzk5iXuJqjKVEUOXRUKnODCg6DD2pjUV1D2+pZnc8
 RUSXq9JFrBBCD8eYh/gl0H1FSL/sGo2BCLYRD5ev/KHgRlqey+yCTuHSRw+D4KePkEJ9BkHHurn
 A3wl2/iuXPJjTrL4ggARPzfuCkG09j+m4PlG6vGAZIcZDC72yNV+OselVfEhwhUC054Yc+uPc4y
 VJJedtQu4F+hdio+E
X-Received: by 2002:a05:600c:4012:b0:4bb:eafe:2c7b with SMTP id
 5b1f17b1804b1-4bc2e1d32ccmr175725e9.33.1797006107750; 
 Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com.
 [35.189.192.250]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bd69c2sm31178475e9.1.2026.12.11.08.21.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Date: Fri, 11 Dec 2026 16:21:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>,
 Guanghui Feng <guanghuifeng@linux.alibaba.com>,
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
Message-ID: <axwjFu_nRV1CAh5K@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
 <20261208194411.GZ1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:
> 
> > There's a further idea I had in mind but didn't mention, but chatting with
> > Mostafa earlier apparently he's been thinking about too, is that for
> > iommu_dma_unmap() and probably various other "do the thing for every PA we
> > want to unmap" cases we'd rather not have an extra walk at all, if only we
> > could give this same "walk" callback to iommu_unmap() itself, to call for
> > each PTE as it's removed. Plus that starts to look quite attractive for all
> > those partial-unmap-failure handling cases to be able to inherently know
> > that they have definitely done the thing for whatever was unmapped, and not
> > done it for what wasn't...
> 
> So Fred was working on this:
> 
> https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    
> 
> Should we try and focus on that instead?

Yes, that is very similar to what I was thinking of as I replied to
thread.
I think that would be the more suitable direction here also, the main
benefit of iommu_iova_to_phys_length() is that it can distinguish
phys 0 from a failure, but not sure if worth it.


Thanks,
Mostafa

> 
> Guanghui, I forget your motivation, does Fred's approach help you too?
> 
> I think the API design here is a useful one to offer from the core
> 
> +extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
> +					     dma_addr_t iova,
> +					     dma_addr_t last_iova,
> +					     size_t *mapped_length);
> 
> But with Fred's version you wouldn't need this.
> 
> The upside here compared to Fred's series is that it is much easier to
> retrofit iommu_iova_to_phys_length() into older drivers and to provide a
> helper that uses existing drivers.
> 
> Jason
