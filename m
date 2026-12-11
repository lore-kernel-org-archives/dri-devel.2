Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67523606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d7V+1TXE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C701A10E8B9;
	Fri, 11 Dec 2026 10:34:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44D491131AA;
 Fri, 11 Dec 2026 10:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796985277; x=1828521277;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=WUal96Fvr/eou6j4S/HL6nYkVJMkHslI3XNGW3a3XXk=;
 b=d7V+1TXE8x1GL2VNhP+4n/sCLjPPDQ5OnQw3vGXPHMx2B4pXsI5Denlq
 DGC6nWlTZG0iG5HFh/pOw8Er5yZIxYYtOFKZgLrYGHqq23mYU8UQ8SN/E
 wKToPsTmx9XqRwZ4kyjDz1vz2Rp3S3dDMIXAyzDuL7O9xcFUzwawZsNcn
 ZRqIirObCVsL8+bBvYJmf/pk8RWsA1BuAiiVsbY/mcry3yhMrhcMOJrg0
 QAG6OqhWz/yF8uB3jL7BqrDyaCor8oflSN95Tq/7IqkmrhyiYDyaEgysQ
 s28huioqGtaayVjAblHgLxNhEcoGTfCwcpGIfcmVMisSTEOdct3XfJprS g==;
X-CSE-ConnectionGUID: XGtQcWCBRe679n6qTU0PrA==
X-CSE-MsgGUID: 9TBFFZs2RKGhAikci6fDEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5909594"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5909594"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:34:37 -0800
X-CSE-ConnectionGUID: MzhJDR14Sb6GMaFCRsH2+w==
X-CSE-MsgGUID: XpPMLV0NR66S4+o8nzDc9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15874265"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.244.194])
 ([10.245.244.194])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:34:35 -0800
Message-ID: <e51fdb4d-8cff-43e5-96bb-d10919869cbb@intel.com>
Date: Fri, 11 Dec 2026 10:34:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle
To: lsobala1@gmail.com, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lucas De Marchi <demarchi@kernel.org>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 22:37, Łukasz Sobala via B4 Relay wrote:
> From: Łukasz Sobala <lsobala1@gmail.com>
> 
> Commit be7eeaba2a11 ("drm/xe: handle flat ccs during hibernation on igpu")
> evicts all user BOs from TT to SYSTEM on igpu with flat CCS, because the
> CCS state lives in stolen memory, which is not part of the hibernation
> image. The eviction runs on every system suspend though, including
> suspend-to-idle, where all memory keeps its contents and the CCS state
> survives.
> 
> This costs some speed, growing with the amount of user BO memory in TT.
> On a Lunar Lake laptop (Zenbook S 14) shortly after boot, 651 MiB of BOs
> were evicted on suspend and moved back on first use in the ~8 seconds
> after resume. With more GPU memory in use, the PM notifier phase of
> suspend took 6-7 seconds and the desktop was unresponsive for about 5
> seconds after every resume.
> 
> Skip the TT eviction when entering suspend-to-idle. xe_pm_suspend() uses
> pm_suspend_target_state. The PM notifier runs before that is set, so it
> checks the default mem sleep state; if that guess is wrong,
> xe_pm_suspend() still evicts. Hibernation, S3, runtime D3cold and dgfx
> are unchanged. With this change the desktop responds immediately after
> resume. S3 could not be tested, as this laptop does not resume from it.
> 
> An AI coding assistant (Claude Code, Claude Opus 5.5) found the cause
> from kernel logs and an xe_bo_move trace and wrote the code change. I
> reviewed it, rewrote parts of this message and tested s2idle and
> hibernation.
> 
> Fixes: be7eeaba2a11 ("drm/xe: handle flat ccs during hibernation on igpu")
> Cc: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>
> ---
> This affects all integrated GPUs with flat CCS (Lunar Lake and newer).
> This is my first kernel patch, so please let me know if anything about
> the submission should be done differently.

Patch looks correct. However, there is already something similar to this 
in drm-tip (with some extra stuff). See: 
https://patchwork.freedesktop.org/series/177963/

Which tree was this patch based on? Anyway, might be good if you could 
grab drm-tip and confirm the new suspend stuff is working for you?

If all good, please go ahead and send a fix for the VF thing from 
sashiko on top of drm-tip. I think just a small change to 
xe_pm_needs_bo_evict() is needed.

> ---
>   drivers/gpu/drm/xe/tests/xe_bo.c |  2 +-
>   drivers/gpu/drm/xe/xe_bo_evict.c | 17 +++++++++++++----
>   drivers/gpu/drm/xe/xe_bo_evict.h |  6 ++++--
>   drivers/gpu/drm/xe/xe_pm.c       | 15 ++++++++++++---
>   4 files changed, 30 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_bo.c b/drivers/gpu/drm/xe/tests/xe_bo.c
> index 6a17e13d58cf..fad7be8881c1 100644
> --- a/drivers/gpu/drm/xe/tests/xe_bo.c
> +++ b/drivers/gpu/drm/xe/tests/xe_bo.c
> @@ -469,7 +469,7 @@ static int evict_test_run_tile(struct xe_device *xe, struct xe_tile *tile, struc
>   			goto cleanup_external;
>   		}
>   
> -		err = xe_bo_evict_all(xe);
> +		err = xe_bo_evict_all(xe, false);
>   		if (err) {
>   			KUNIT_FAIL(test, "evict err=%pe\n", ERR_PTR(err));
>   			goto cleanup_all;
> diff --git a/drivers/gpu/drm/xe/xe_bo_evict.c b/drivers/gpu/drm/xe/xe_bo_evict.c
> index 7661fca7f278..24ad5e6c4522 100644
> --- a/drivers/gpu/drm/xe/xe_bo_evict.c
> +++ b/drivers/gpu/drm/xe/xe_bo_evict.c
> @@ -107,12 +107,14 @@ void xe_bo_notifier_unprepare_all_pinned(struct xe_device *xe)
>   /**
>    * xe_bo_evict_all_user - evict all non-pinned user BOs from VRAM
>    * @xe: xe device
> + * @s2idle: entering suspend-to-idle, so igpu flat CCS state survives and
> + *          user BOs in TT do not need to be evicted
>    *
>    * Evict non-pinned user BOs (via GPU).
>    *
>    * Evict == move VRAM BOs to temporary (typically system) memory.
>    */
> -int xe_bo_evict_all_user(struct xe_device *xe)
> +int xe_bo_evict_all_user(struct xe_device *xe, bool s2idle)
>   {
>   	struct ttm_device *bdev = &xe->ttm;
>   	u32 mem_type;
> @@ -130,8 +132,13 @@ int xe_bo_evict_all_user(struct xe_device *xe)
>   		 *
>   		 * This can be further improved by only evicting objects that we know have actually
>   		 * used a compression enabled PAT index.
> +		 *
> +		 * During suspend-to-idle all system memory, including stolen memory, keeps its
> +		 * contents, so the CCS state survives. Evicting there only costs time on suspend
> +		 * and stalls userspace on resume, when every BO has to be moved back on next use.
>   		 */
> -		if (mem_type == XE_PL_TT && (IS_DGFX(xe) || !xe_device_has_flat_ccs(xe)))
> +		if (mem_type == XE_PL_TT &&
> +		    (IS_DGFX(xe) || !xe_device_has_flat_ccs(xe) || s2idle))
>   			continue;
>   
>   		if (man) {
> @@ -147,6 +154,8 @@ int xe_bo_evict_all_user(struct xe_device *xe)
>   /**
>    * xe_bo_evict_all - evict all BOs from VRAM
>    * @xe: xe device
> + * @s2idle: entering suspend-to-idle, so igpu flat CCS state survives and
> + *          user BOs in TT do not need to be evicted
>    *
>    * Evict non-pinned user BOs first (via GPU), evict pinned external BOs next
>    * (via GPU), wait for evictions, and finally evict pinned kernel BOs via CPU.
> @@ -157,13 +166,13 @@ int xe_bo_evict_all_user(struct xe_device *xe)
>    * This function should be called before the device goes into a suspend state
>    * where the VRAM loses power.
>    */
> -int xe_bo_evict_all(struct xe_device *xe)
> +int xe_bo_evict_all(struct xe_device *xe, bool s2idle)
>   {
>   	struct xe_tile *tile;
>   	u8 id;
>   	int ret;
>   
> -	ret = xe_bo_evict_all_user(xe);
> +	ret = xe_bo_evict_all_user(xe, s2idle);
>   	if (ret)
>   		return ret;
>   
> diff --git a/drivers/gpu/drm/xe/xe_bo_evict.h b/drivers/gpu/drm/xe/xe_bo_evict.h
> index e8385cb7f5e9..7a40bd43452e 100644
> --- a/drivers/gpu/drm/xe/xe_bo_evict.h
> +++ b/drivers/gpu/drm/xe/xe_bo_evict.h
> @@ -6,10 +6,12 @@
>   #ifndef _XE_BO_EVICT_H_
>   #define _XE_BO_EVICT_H_
>   
> +#include <linux/types.h>
> +
>   struct xe_device;
>   
> -int xe_bo_evict_all(struct xe_device *xe);
> -int xe_bo_evict_all_user(struct xe_device *xe);
> +int xe_bo_evict_all(struct xe_device *xe, bool s2idle);
> +int xe_bo_evict_all_user(struct xe_device *xe, bool s2idle);
>   int xe_bo_notifier_prepare_all_pinned(struct xe_device *xe);
>   void xe_bo_notifier_unprepare_all_pinned(struct xe_device *xe);
>   int xe_bo_restore_early(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index d95f0d128ed4..e96fe3db1751 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -194,7 +194,7 @@ int xe_pm_suspend(struct xe_device *xe)
>   	xe_display_pm_suspend(xe);
>   
>   	/* FIXME: Super racey... */
> -	err = xe_bo_evict_all(xe);
> +	err = xe_bo_evict_all(xe, pm_suspend_target_state == PM_SUSPEND_TO_IDLE);
>   	if (err)
>   		goto err_display;
>   
> @@ -460,12 +460,21 @@ static int xe_pm_notifier_callback(struct notifier_block *nb,
>   	{
>   		struct xe_validation_ctx ctx;
>   
> +		/*
> +		 * The target sleep state is not known yet at this point, so
> +		 * assume the default one. If that guess is wrong and eviction
> +		 * is skipped here, xe_pm_suspend() still evicts, since
> +		 * pm_suspend_target_state is accurate by then.
> +		 */
> +		bool s2idle = action == PM_SUSPEND_PREPARE &&
> +			      pm_suspend_default_s2idle();
> +
>   		reinit_completion(&xe->pm_block);
>   		xe_pm_block_begin_signalling();
>   		xe_pm_runtime_get(xe);
>   		(void)xe_validation_ctx_init(&ctx, &xe->val, NULL,
>   					     (struct xe_val_flags) {.exclusive = true});
> -		err = xe_bo_evict_all_user(xe);
> +		err = xe_bo_evict_all_user(xe, s2idle);
>   		xe_validation_ctx_fini(&ctx);
>   		if (err)
>   			drm_dbg(&xe->drm, "Notifier evict user failed (%d)\n", err);
> @@ -648,7 +657,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>   	xe_display_pm_runtime_suspend(xe);
>   
>   	if (xe->d3cold.allowed) {
> -		err = xe_bo_evict_all(xe);
> +		err = xe_bo_evict_all(xe, false);
>   		if (err)
>   			goto out_resume;
>   	}
> 
> ---
> base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
> change-id: 20261210-xe-s2idle-no-evict-86d75e22d0b6
> 
> Best regards,

