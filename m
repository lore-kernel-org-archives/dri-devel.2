Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041A4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVJ5HZTG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07D5B10E222;
	Tue, 15 Dec 2026 04:11:34 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59C0B10E222
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:11:27 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38a1c3c51bfso398604eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797307886; x=1797912686; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
 b=XVJ5HZTGXKHAhCV4MuPbPO1JesPCR0Qk/OsYTnYzwJ1Zmrfyk+WZ6vRlDpZ1OCdeNK
 TMXI7+60WPX8IdkhzMsT18NkFfNRgaDPruLoIZw8ZEfmdZbmTYvZTCKLhCUtTpSrEgWU
 4jzYJIsAXWneStNPAIHhWVAQeHbme8X1Z6pLh8t/z7DlPCVrtOodisvlbdN9MiSkXpD+
 xztpNKUxdVjeoYtX0eLDpynKWxfXsX0GBBAyOTFnTiXgMaW7ynpMOJYoG6TEAeNTFQHZ
 eSmiQd4Hf3F5WqQ7Wmurp28oxo8BykHSbqbUz8b/Q1RDFx2t7G6o8osD2XlE1qeg8DlH
 iUdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797307886; x=1797912686;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
 b=Z2oiJjclbU7WlBOaR0FWjbINCBcwJ3Mlark1wAD8KS8mETuBGKByUHjCNcIi+qlKfe
 XF7ackIi+xlnV0zkJU2vG74P/BDOh5AyMlWq4Q/6/O4d6MX8b/Ne4o54tg0nY6DRdSkR
 JI9FJ7Nx74lPBRjtYa8Gjgv676TFia8kc+8crhFlYOjLHy8rMeUvG0dqp7k0r7HJQ0Ww
 XXonvDZM8y9fB0yC4AbE+XjCmbRsK06x45cm8youMrJHr3L0+2OsvQreQ0woLCoIjjMD
 G/G5b3pRtOmdGIUTLLmwrhSs0C0g4RR3qGzWTLNiLCDXdaybWa1PGe7S6EmWf6dIw/g4
 Lx/A==
X-Forwarded-Encrypted: i=1;
 AL+hErEBfWG+tyxQ/Du3svpu3eu1bCa9oypcEplTu6e/r//Iwsl0KHr6yZfp5eYa6UQ/IPn22UoHruEZvZQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+7BCTX0lqH4Ukugw9iYhX8i1ZgTvXSDZ+zmUa484lphOpqZUTb
 ADpqTx+HkE4F/YZ2nLBUgbcUcx68+pbv4QKu+GGOpIUhgy7eHN4dvqWZ
X-Gm-Gg: AZFdTZfOAKkPDHgzIpdDC3vspNIxdYE9lImEBkCNcPvH8IU2aOPjvdjizwnYSC0+lnd
 qosc3K10mVbJCemDph8PPo1ej4LrIaGchebowhlx6j/cKVFY+1nCBitNpMobJ0C6OR2a/HRu6z1
 9s53lr3RqhhADArU26TtjVoO+fB/BUbjGDZK/PZjBevvcfxftR+5Pr+MR/iK6ICkKkug0eDD7iC
 HmKEAwpESIAsD8/Na/1Z5Xiry/aDDwLUwinEUr+0uKcAjAhbRDw6v0bUeGXD+/Iesw/MJ/P+6yj
 8WZxhyLS/4cvwzQWk/Ejg/qpBa/jOEM0TdpP+LNAUpgovEWdzCSln8kUAMFw43ZaxsQ30pQlV2g
 +/ilPZTn5WBgkw+qUPUy/0dcqil1x6z8215JhR6PvE9ovqbTSH/7w/lMMrRn3LZm1jZJ47nC/+w
 X893Nr1RX8OzOrUimK2lhK36U7hHweEnjK9HXVkqippJ1yCaAYOy+ICdqqfdgTaVjnM6wfvhOWV
 I6jkXnBjpnk5mnk9cgqaY+d0bLmulqTn6vtEJtWy0Heihtp5LYMq4+9mtnFwCpwiZr6oN1g9rL3
 8xDmJQ5nXqWJGU+Nk4X4i58MtVUT0yM7VtUhdxPeRfn6NfYH2P9S968d
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-389fc92e725mr9091758eec.6.1797307885909; 
 Mon, 14 Dec 2026 20:11:25 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a417b1343sm1689481eec.3.2026.12.14.20.11.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:11:25 -0800 (PST)
Date: Tue, 15 Dec 2026 13:11:23 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Cc: Zhi Wang <zhi.wang.linux@gmail.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
Subject: Re: [PATCH v2] drm/i915/gvt: validate LRCA-derived guest context range
Message-ID: <ayC96xPzDlx-jKVh@dell-wzy>
References: <20261126102857.2719890-1-n.zhandarovich@fintech.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126102857.2719890-1-n.zhandarovich@fintech.ru>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:28:54PM +0300, Nikita Zhandarovich wrote:
> The GVT execlist context handling code derives GGTT page addresses from
> desc->lrca in several places:
>  - intel_vgpu_create_workload()
>  - populate_shadow_context()
>  - update_guest_context()
> 
> These paths translate addresses based on desc->lrca + page_index, but do
> not first verify that the referenced guest context range fits in 32-bit
> GMA space.
> 
> If desc->lrca is close enough (0xFFFFE, for instance) to the top
> encodable page value, the page addition can exceed the representable
> 32-bit GMA range before the value is shifted and truncated for address
> translation.
> 
> Fix this by validating the full LRCA-derived context range once during
> workload creation, based on the engine context size, and reject invalid
> descriptors before any GPA translation is attempted.
> 
> Also, use the same context page count helper in
> populate_shadow_context() and update_guest_context(), so validation
> and the later context accesses share the Broadwell RCS0 special case.
> 
> Found by Linux Verification Center (linuxtesting.org) with static
> analysis tool SVACE.
>

I don't think this check is practically useful, as we already check if
lrca's ring GMA address really belongs to target vGPU, although we
don't check full context page range...but even adding that check would
be better than this one.

> Fixes: 28c4c6ca7f79 ("drm/i915/gvt: vGPU workload submission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: 
>  - Reuse the page count helper in both context copy paths, as suggested
>    by the automated review of v1 [1].
>  - Clarify the two-page minimum and simplify the range check.
> 
> Important note: v1 was ignored, I imagine, due to the fact that
> i915.CI.Full tests did not all have PASS status [2]. Since v1 patch
> only touched GVT-g workload creation and tests showed new issues
> on GLK, TGL and DG2, there is a significant chance that the issues
> were unrelated to the patch.
> 
> [1] https://lore.gitlab.freedesktop.org/drm-ai-reviews/review-patch1-20260529132430.1636603-1-n.zhandarovich%40fintech.ru/T/#m10cace1cbe046c03d2e77ed02d37ab9e9114b2ac
> [2] https://lore.kernel.org/all/178012771442.26597.9069021566063616599@6beec6c84f66/
> 
>  drivers/gpu/drm/i915/gvt/scheduler.c | 41 ++++++++++++++++++++--------
>  1 file changed, 30 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/gvt/scheduler.c b/drivers/gpu/drm/i915/gvt/scheduler.c
> index 15fdd514ca83..42cae61d3e79 100644
> --- a/drivers/gpu/drm/i915/gvt/scheduler.c
> +++ b/drivers/gpu/drm/i915/gvt/scheduler.c
> @@ -68,6 +68,28 @@ static void set_context_pdp_root_pointer(
>  		ring_context->pdps[i].val = pdp[7 - i];
>  }
>  
> +static unsigned long
> +intel_vgpu_context_page_num(const struct intel_engine_cs *engine)
> +{
> +	if (IS_BROADWELL(engine->i915) && engine->id == RCS0)
> +		return 19;
> +
> +	return engine->context_size >> PAGE_SHIFT;
> +}
> +
> +static bool
> +intel_vgpu_lrca_range_valid(const struct intel_engine_cs *engine, u32 lrca)
> +{
> +	unsigned long context_page_num = intel_vgpu_context_page_num(engine);
> +
> +	/* Workload creation always accesses the page at LRCA + 1. */
> +	if (context_page_num < 2)
> +		return false;
> +
> +	return context_page_num - 1 <=
> +		(U32_MAX >> I915_GTT_PAGE_SHIFT) - lrca;
> +}
> +
>  static void update_shadow_pdps(struct intel_vgpu_workload *workload)
>  {
>  	struct execlist_ring_context *shadow_ring_context;
> @@ -135,7 +157,6 @@ static void sr_oa_regs(struct intel_vgpu_workload *workload,
>  static int populate_shadow_context(struct intel_vgpu_workload *workload)
>  {
>  	struct intel_vgpu *vgpu = workload->vgpu;
> -	struct intel_gvt *gvt = vgpu->gvt;
>  	struct intel_context *ctx = workload->req->context;
>  	struct execlist_ring_context *shadow_ring_context;
>  	void *dst;
> @@ -220,11 +241,7 @@ static int populate_shadow_context(struct intel_vgpu_workload *workload)
>  		return 0;
>  
>  	s->last_ctx[ring_id].valid = false;
> -	context_page_num = workload->engine->context_size;
> -	context_page_num = context_page_num >> PAGE_SHIFT;
> -
> -	if (IS_BROADWELL(gvt->gt->i915) && workload->engine->id == RCS0)
> -		context_page_num = 19;
> +	context_page_num = intel_vgpu_context_page_num(workload->engine);
>  
>  	/* find consecutive GPAs from gma until the first inconsecutive GPA.
>  	 * read from the continuous GPAs into dst virtual address
> @@ -980,11 +997,7 @@ static void update_guest_context(struct intel_vgpu_workload *workload)
>  	vgpu_vreg_t(vgpu, RING_TAIL(ring_base)) = tail;
>  	vgpu_vreg_t(vgpu, RING_HEAD(ring_base)) = head;
>  
> -	context_page_num = rq->engine->context_size;
> -	context_page_num = context_page_num >> PAGE_SHIFT;
> -
> -	if (IS_BROADWELL(rq->i915) && rq->engine->id == RCS0)
> -		context_page_num = 19;
> +	context_page_num = intel_vgpu_context_page_num(rq->engine);
>  
>  	context_base = (void *) ctx->lrc_reg_state -
>  			(LRC_STATE_PN << I915_GTT_PAGE_SHIFT);
> @@ -1646,6 +1659,12 @@ intel_vgpu_create_workload(struct intel_vgpu *vgpu,
>  	u32 guest_head;
>  	int ret;
>  
> +	if (!intel_vgpu_lrca_range_valid(engine, desc->lrca)) {
> +		gvt_vgpu_err("invalid guest context LRCA: 0x%x\n",
> +			     desc->lrca);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
>  	ring_context_gpa = intel_vgpu_gma_to_gpa(vgpu->gtt.ggtt_mm,
>  			(u32)((desc->lrca + 1) << I915_GTT_PAGE_SHIFT));
>  	if (ring_context_gpa == INTEL_GVT_INVALID_ADDR) {
> -- 
> 2.43.0
