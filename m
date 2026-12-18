Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91884606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hWWKSrfI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE2F7113576;
	Fri, 18 Dec 2026 10:24:02 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 0D217113575
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:23:56 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D3C18143D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:23:52 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 4D58F3F86F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797589435; bh=5fXVouJf1OEO8NPSlYCKxNYdeASMQiEo2r6302aPas8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=hWWKSrfIB1yUZZVqDW81uwmfAjpY5DgrymmWAmtGROXj5B6O7ncNsBeNtSykVNUvb
 KE2zNwOODSw7CWwI++FoaV5lytpJkP21r/WQyWuNv/rqhSialw7mlvwRa4FazABQAU
 TeTQz+XXPPRZCGWWkr+9+mnXzLC2GpKNg+SKBk18=
Date: Fri, 18 Dec 2026 10:23:46 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/panthor: Don't disclose the fault physical address.
Message-ID: <ayUJsvsPPle4Xc0j@e142607>
References: <20261215153339.509670-1-liviu.dudau@arm.com>
 <20261215171920.746a0ccc@fedora-25.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215171920.746a0ccc@fedora-25.home>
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

On Tue, Dec 15, 2026 at 05:19:20PM +0100, Boris Brezillon wrote:
> On Tue, 15 Dec 2026 15:33:39 +0000
> Liviu Dudau <liviu.dudau@arm.com> wrote:
> 
> > GPU_FAULTADDRESS register contains the physical address of
> > the instruction that caused a global fault. Printing that
> > in the kernel log is a security issue.
> > 
> > In addition, on GPUs before v15 the information reported when
> > a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> > should not be trusted.
> > 
> > Fix for CVE-2025-14818.
> > 
> > Fixes: 5cd894e258c4 ("drm/panthor: Add the GPU logical block")
> > Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
> > ---
> > Changes in v3:
> > - Use a switch instead of bit mask, as pointed out by sashiko.
> > - Link to v2: https://lore.kernel.org/dri-devel/20261215141602.489845-1-liviu.dudau@arm.com
> > 
> > Changes in v2:
> > - Don't read the address at all, printing it is a security issue anyway
> 
> Ah, yeah, I was confusing the trace we have in panthor_mmu.c with this
> one. Indeed, there's no good reason for printing the address here.
> 
> > - Add a mask with the expected types of faults, print a warning if
> >   we see other types.
> > - Link to v1: https://lore.kernel.org/dri-devel/20261211174144.259762-1-liviu.dudau@arm.com
> > 
> > ---
> >  drivers/gpu/drm/panthor/panthor_gpu.c | 19 ++++++++++++++-----
> >  1 file changed, 14 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> > index 2e1b00e86cdea..ea9cb9b53e1e7 100644
> > --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> > +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> > @@ -102,11 +102,20 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
> >  
> >  	if (status & GPU_IRQ_FAULT) {
> >  		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
> > -		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> > -
> > -		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> > -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> > -			 address);
> > +		u32 exception_type = fault_status & 0xFF;
> > +
> > +		switch (exception_type) {
> > +		case DRM_PANTHOR_EXCEPTION_GPU_BUS_FAULT:
> > +		case DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT:
> > +		case DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT:
> > +		case DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT:
> > +			drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s)\n",
> > +				 fault_status, panthor_exception_name(ptdev, exception_type));
> > +			break;
> > +		default:
> > +			drm_warn(&ptdev->base, "Unexpected GPU Fault 0x%08x (%s)\n",
> > +				 fault_status, panthor_exception_name(ptdev, exception_type));
> 
> Let's add a break here, for consistency.
> 
> Other than that, this is
> 
> Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

Pushed to drm-misc-next.

Best regards,
Liviu

> 
> > +		}
> >  	}
> >  	if (status & GPU_IRQ_PROTM_FAULT)
> >  		drm_warn(&ptdev->base, "GPU Fault in protected mode\n");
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
