Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C46606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=lZs7IkuD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A53210E569;
	Tue,  8 Dec 2026 19:44:19 +0000 (UTC)
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com
 [209.85.219.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4CD310E569
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:44:13 +0000 (UTC)
Received: by mail-qv1-f44.google.com with SMTP id
 6a1803df08f44-9213fddb596so2335626d6.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796759052; x=1797363852; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
 b=lZs7IkuDFqjrt1pE4I7Im+lg1HYrei9VTQw0m54z6e5Ax6jnZMYroImwU0A1Q8aE2p
 xuCrtuQmPojJLiDtHbRolCP1ACyU7xxTtCc+YBaLtGBOFU6mnsyyuDgYKp0ZebNqVMtF
 Yjfbc2G0FW1y8bMM89Pz+dC31KbT/TTM2i6VA9gQR9cVMRUGnrn7fhY5uS3LIGIIRsI1
 T7EFczeQDjy9uJFeZBAdw+eRLAFM7hQ+UCv/x5PQt776RbC7SGetga5ltutOcWwhHH3I
 92pbGRJb3SbHZoqB2DMCcgJperrLKnaw+/hazGNlc3BO+U4B9GcntWEPD1isSRSTuiXE
 fzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796759052; x=1797363852;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
 b=IY8+hFkALyDBjB4q5ZcJzYsthk3fzxeHOstDCT69L6BdsW5jl0OevoPwP1waJjyyZo
 HWrOFjdRKpozxMNhij0qsPg9b8nHG6+Sqd24agrqpmCBnP9APlUD4zgZl2ZM2qhiRtyE
 gV9F8KIBNTFriIKbsr8pNOG4fLTAhaHVnIzXiWYPP6iUj0JPzgfoLQTsLBX3twlXJGk2
 hM7PEOR+OeAbrDXRoZAw81zXd9Mh5y3QvxFvYBUaTxxWEaK7DqIiyIucU9Od5TnOXv2j
 5ImLnxGkldS/WSD3IV5qOeQfT1IUx1POP/jrYYIOqnclcKI7ly5AQ9e+YNOdegJJ8gco
 o8NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH0sc6fCqTJLEv2vDlycbGz3tDlhsTYoZFMgKCSzCPRvdhFGNH6UaPoeFUp5fYj6n8v0kfThKvPN4A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFqp6V/NRoc4ydWL1+BlUbV9Y5dVs+We1bOTlBkK4VTWMpJz2Lv
 VTyDmospGXugL0Iq65DApt8CiyYiEaH7QZ5TWz/xWM8zvvZPMsya5ACXnh7llSsXn0Y=
X-Gm-Gg: AZFdTZeaPcI6fv8SSEU0rlt6wLF4r1IZ7dEfMpEmM9wyXH5oLcbuWJah8Gjia//39c0
 pnqelCu/7ZN6e1/mbFDb62vjlf0RtQOXc8/cfKw9PrUBnyRImWHVToiL1VnOU18KYMWMsp40kTm
 lXhw6nT5c6Cbn1w/v5w4phdhowztSWv8j6oK19m090zMhsxOtEFkwecyLzleV1Y9env2J9AdZV/
 j3FnrO2KJWDliLHFgxtbT0oqvzi+KLk6ixw065gAz1CGM8XIXMkERxKctxnY/GgaKJNH/Zv5g5z
 mZG7vojFUeq1Ke9/1HF/l1aJpndftaFPRHoRa6YmVMoFLI1p2xvaSYhoasuidhQ7C/2O1KmuYd0
 AVGH3YD/xWu2mCndyA6Vo3Kh8Ii1vapb1XpW+rp3vDkWVOhu4AmbVVMPShw1k/J+260minrIvIj
 WwUtorovRaqgmOejf2sxifEkwM0vt5jW1noEVwFzYtgSenOL+gmoNejuGzws/xK+jUzVyczJj9T
 uKOGz9xyY7SnjQG4FSuRumJ73Ibi02t0jArcwPL7BlQ5zhOFVEipc50AzoGUMG7pLlYua5c1EA/
 U/uEYTqWeBxaRWS9ixrwoW/4S/NXrI0YzWfxDYlAg1Dren8vyrDMNxy1K+jsG0bFC4uwYVzJnrI
 b1l5Hgxsj
X-Received: by 2002:a05:6214:3186:b0:921:d4c4:9e6b with SMTP id
 6a1803df08f44-923c36e16d5mr2594936d6.58.1796759052561; 
 Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from ziepe.ca
 (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net.
 [142.68.97.81]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c318bc62sm2269136d6.40.2026.12.08.11.44.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xb16h-00000004fJ2-1Kag;
 Tue, 08 Dec 2026 15:44:11 -0400
Date: Tue, 8 Dec 2026 15:44:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>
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
 wei.guo.simon@linux.alibaba.com, will@kernel.org,
 xlpang@linux.alibaba.com, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208194411.GZ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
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

On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:

> There's a further idea I had in mind but didn't mention, but chatting with
> Mostafa earlier apparently he's been thinking about too, is that for
> iommu_dma_unmap() and probably various other "do the thing for every PA we
> want to unmap" cases we'd rather not have an extra walk at all, if only we
> could give this same "walk" callback to iommu_unmap() itself, to call for
> each PTE as it's removed. Plus that starts to look quite attractive for all
> those partial-unmap-failure handling cases to be able to inherently know
> that they have definitely done the thing for whatever was unmapped, and not
> done it for what wasn't...

So Fred was working on this:

https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    

Should we try and focus on that instead?

Guanghui, I forget your motivation, does Fred's approach help you too?

I think the API design here is a useful one to offer from the core

+extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+					     dma_addr_t iova,
+					     dma_addr_t last_iova,
+					     size_t *mapped_length);

But with Fred's version you wouldn't need this.

The upside here compared to Fred's series is that it is much easier to
retrofit iommu_iova_to_phys_length() into older drivers and to provide a
helper that uses existing drivers.

Jason
