Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FC4606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jK0L1eku
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F2DC10E28F;
	Tue,  1 Dec 2026 16:14:52 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AC4B10E28F
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796141684;
 bh=rL3lyFMZG+i7mq5j9OA/1SzZ5A+o4oaRfCNyebHc6fw=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=jK0L1ekuO+NAdvZFAdM0hw5dAUbF5HDIonZKjTIAlQ2IRulXSl6FB9KI6bBLuMDSX
 Epl+io15A5IdM4tRYxKU0nrrTRcZ9GFz2o14et1nEfMlNABfgU1sq8WVt9OM559WgX
 z1LVNuWXXqHHWhUq0jbJFPvb16JrrxGJW9nV0Wq00rJsdcp1fxz7bqs+FuL26w6VJh
 6eKJ00t3Z78L3pbqmSpvzVznXKa4ZEhhMtyM+XNhDZ1Axwi6GBFBvBJ9BVuqluWejI
 rHjhTOSAsNmd7dmy12Vib4eIXGzq414dfcp7UT572uycvlWqPvseYQS3nE2oLtGU5t
 YKOANOgByjRhQ==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id CBD7617E0657;
 Tue, 01 Dec 2026 17:14:43 +0100 (CET)
Date: Tue, 1 Dec 2026 17:14:38 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand
 <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner
 <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
Subject: Re: [PATCH] drm/panthor: Skip job dependencies when we can
Message-ID: <20261201171438.504a0ccd@fedora1.home>
In-Reply-To: <e8831f94-a948-41c0-83c2-6e006731493a@ursulin.net>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
 <e8831f94-a948-41c0-83c2-6e006731493a@ursulin.net>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 14:11:23 +0000
Tvrtko Ursulin <tursulin@ursulin.net> wrote:

> On 01/12/2026 13:58, Boris Brezillon wrote:
> > If a job is passed a dependency that's coming from the same queue the
> > job is targeting, we can get rid of the dependency because of the
> > implicit serialization provided by the queue. This will allow us to take
> > benefit of the pipelining provided by the ring buffer (no extra
> > MCU <-> CPU round-trip to have the job pushed to the ring buffer).
> > 
> > Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> > Cc: Xianzhong Li <xianzhong.li@nxp.com>
> > ---
> > Some recent effort to improve job pipelining [1] showed that the
> > MCU <-> CPU round-trip that lets us signal job fences adds a
> > non-negligible overhead, and this problem seems to be easier and
> > more systematically fixed if it's addressed at the KMD side, so
> > here's a patch doing exactly that.
> > 
> > [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
> > ---
> >   drivers/gpu/drm/panthor/panthor_drv.c | 41 +++++++++++++++++++++++++++++++++++
> >   1 file changed, 41 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> > index dc8d0191aef4..cfffb9e2dec8 100644
> > --- a/drivers/gpu/drm/panthor/panthor_drv.c
> > +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> > @@ -7,6 +7,8 @@
> >   #include <asm/arch_timer.h>
> >   #endif
> >   
> > +#include <linux/dma-fence-array.h>
> > +#include <linux/dma-fence-chain.h>
> >   #include <linux/list.h>
> >   #include <linux/module.h>
> >   #include <linux/of_platform.h>
> > @@ -591,6 +593,40 @@ panthor_submit_ctx_push_fences(struct panthor_submit_ctx *ctx)
> >   	}
> >   }
> >   
> > +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_fence *fence)
> > +{
> > +	if (!fence)
> > +		return true;
> > +
> > +	/* This fence comes from our queue, and the serialization happening at
> > +	 * the queue level makes it so we can skip the CPU wait.
> > +	 */
> > +	if (fence->context == job->entity->fence_context ||
> > +	    fence->context == job->entity->fence_context + 1)
> > +		return true;
> > +
> > +	if (dma_fence_is_chain(fence)) {
> > +		dma_fence_chain_for_each(fence, fence) {
> > +			if (!can_skip_dep(job, dma_fence_chain_contained(fence)))
> > +				return false;
> > +		}
> > +
> > +		return true;
> > +	} else if (dma_fence_is_array(fence)) {
> > +		struct dma_fence *sub_fence;
> > +		u32 index;
> > +
> > +		dma_fence_array_for_each(sub_fence, index, fence) {
> > +			if (!can_skip_dep(job, sub_fence))
> > +				return false;
> > +		}
> > +
> > +		return true;
> > +	}
> > +
> > +	return false;
> > +}
> > +
> >   /**
> >    * panthor_submit_ctx_add_sync_deps_to_job() - Add sync wait operations as
> >    * job dependencies.
> > @@ -637,6 +673,11 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
> >   				return ret;
> >   		}
> >   
> > +		if (can_skip_dep(job, fence)) {
> > +			dma_fence_put(fence);
> > +			continue;
> > +		}
> > +
> >   		ret = drm_sched_job_add_dependency(job, fence);
> >   		if (ret)
> >   			return ret;  
> 
> Alternatively you could do:
> 
>    dma_fence_unwrap_for_each(..)
> 	drm_sched_job_add_dependency(..)
> 
> And no can_skip_dep would be required.

Yeah, I guess unwrapping things before adding deps works too and avoids
open-coding the is-this-the-same-queue logic. Thanks for the suggestion.
