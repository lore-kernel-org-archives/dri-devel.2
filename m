Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AD2606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k9v2poj+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4891B10F483;
	Mon, 14 Dec 2026 12:41:29 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id CCBB510F58C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:41:22 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8C3A2143D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:41:19 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 044903F628
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797252082; bh=+LfiK38BpT7nNN77HrTjJXLfZKEcRrrzpCrCJWPMW4c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=k9v2poj+2aJs6k1Spy5ntay2Mc1EGH8BzLBl4VyZN5yBeL5vk+GTpo5xKHk+bZbhc
 wQq+sexKxv+VxtYRo90YC8n689pCZ2poiGIpl178Oo9Aq019oSsdhlwy0qc83KjrDL
 uT8NJg/5J1agdpDQkM0K6H8NBL3QJ/599kYd2gTc=
Date: Mon, 14 Dec 2026 12:41:13 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and
 CACHEABILITY faults.
Message-ID: <ax_j6VkwscHd9Dmp@e142607>
References: <20261211174144.259762-1-liviu.dudau@arm.com>
 <20261214100118.5c33295d@fedora-25.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214100118.5c33295d@fedora-25.home>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:01:18AM +0100, Boris Brezillon wrote:
> Hi Liviu,
> 
> On Fri, 11 Dec 2026 17:41:44 +0000
> Liviu Dudau <liviu.dudau@arm.com> wrote:
> 
> > On GPUs before v15 the FAULT_ADDRESS information reported when
> > a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> > should not be trusted. Zero the value before printing it.
> > 
> > Related to CVE-2025-14818.
> 
> Here it says the physical address is disclosed, and the spec seems to
> confirm that, so it's not really a corruption, more something we don't
> want to expose through kernel logs.

Yes and no, see below.

> 
> > 
> > Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
> 
> We should probably have a Fixes tag here.

Will add.

> 
> > ---
> >  drivers/gpu/drm/panthor/panthor_gpu.c | 10 +++++++++-
> >  1 file changed, 9 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> > index d5666264c1fe6..7bc272c1b211e 100644
> > --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> > +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> > @@ -104,9 +104,17 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
> >  	if (status & GPU_IRQ_FAULT) {
> >  		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
> >  		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> > +		u32 exception_type = fault_status & 0xFF;
> >  
> > +		/*
> > +		 * For GPU_SHAREABILITY_FAULT and GPU_CACHEABILITY_FAULT
> > +		 * address data is corrupted and cannot be trusted
> 
> It's not so much that they are corrupted, the problem is that this register
> reflects a physical address instead of a virtual address.

The HW report that started everything said the address data was corrupted.

Both statements are true up to a certain version of the hardware, with the
older GPUs corrupting the address and existing code exposing the physical
address data that turns out to be valid from Arch15 onwards.

> 
> > +		 */
> > +		if (exception_type == DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT ||
> > +		    exception_type == DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT)
> 
> Hm, it seems that GPU_BUS_FAULT and SYSTEM_SHAREABILITY_FAULT are also
> exposing a physical addresses. I'd rather make this an opt-in so we don't
> have more of these "physical address exposed by mistake" situations:
> 
> 		u64 va = 0;
> 
> 		...
> 
> 		switch (exception_type) {
> 		case TRANSLATION_FAULT_0..TRANSLATION_FAULT_4:
> 		case PERMISSION_FAULT_0..PERMISSION_FAULT_3:
> 		case ACCESS_FLAG_0..ACCESS_FLAG_3:
> 		case ADDRESS_SIZE_FAULT_IN:
> 		case ADDRESS_SIZE_FAULT_OUT0..ADDRESS_SIZE_FAULT_OUT3:
> 		case MEMORY_ATTRIBUTE_FAULT_0..MEMORY_ATTRIBUTE_FAULT_3:
> 			va = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> 			break;
> 		default:
> 			break;
> 		}
> 
> 
> > +			address = 0;
> 
> nit: can we add a blank line here.

Will fix in v2.

Thanks for the review!

Best regards,
Liviu

> 
> Regards,
> 
> Boris
> 
> >  		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> > -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> > +			 fault_status, panthor_exception_name(ptdev, exception_type),
> >  			 address);
> >  	}
> >  	if (status & GPU_IRQ_PROTM_FAULT)
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
