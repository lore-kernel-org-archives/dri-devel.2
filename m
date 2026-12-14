Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9739606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqDkofCr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3ECA510E662;
	Mon, 14 Dec 2026 11:17:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7472010E546;
 Mon, 14 Dec 2026 11:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247048; x=1828783048;
 h=message-id:date:mime-version:from:subject:to:cc:
 references:in-reply-to:content-transfer-encoding;
 bh=1R3ZRt5ODguUVJW3enTYFtdk2yJbav65KY9h679VFAc=;
 b=XqDkofCrIDRBD34OXgKSrMLGbHHd33YhPnyLFgXRpFW/4HdTyxcOdEGT
 GsD95sKht1xryBKBVBsN19zgXrFQ54cFkHC10HHYaHE1RodZc3eBSbhmb
 mhQKx48zsZ8EKl+uTczsG8pQNMU2pJf38y6dJnLtjW+GZHcxM3hS8N83o
 /sgSyf4xnTtXc4aCUkHZcdzmcArtXOpceyBykgEZJhYWTGCYVFCyVCAgw
 fXfKPQrxaAs6CnRbL5/XBXvK6jUG9V/c38cyISdit11pEUfTZrVBV8V10
 hm591ai9yvn6CrS5kzp6rAMqHxN2n+0UsLDA87cgqoHuvRXozpq8A7/dK w==;
X-CSE-ConnectionGUID: yVf6SgnhQLyVy4QY8jax/A==
X-CSE-MsgGUID: QlRVs1q8SM+tdY9weZYlag==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="127114"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="127114"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:17:28 -0800
X-CSE-ConnectionGUID: 6dQ19KKUToCwVOYIPJ9yRw==
X-CSE-MsgGUID: qzFpBvmiQq6VAsNiisy2qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16400009"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO [10.245.245.207])
 ([10.245.245.207])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:17:26 -0800
Message-ID: <9bfcd88e-d1c2-4569-80f2-f81b57df97c7@intel.com>
Date: Mon, 14 Dec 2026 11:17:24 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Matthew Auld <matthew.auld@intel.com>
Subject: Re: [PATCH] drm/xe/pm: Keep BO eviction for VFs on non-hibernation
 sleep
To: lsobala1@gmail.com, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261211-xe-pm-vf-evict-v1-1-7e4f71637384@gmail.com>
Content-Language: en-GB
In-Reply-To: <20261211-xe-pm-vf-evict-v1-1-7e4f71637384@gmail.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 13:46, Łukasz Sobala via B4 Relay wrote:
> From: Łukasz Sobala <lsobala1@gmail.com>
> 
> Commit be082ef8157b ("drm/xe/pm: skip BO eviction on iGPU for
> non-hibernation sleep") skips BO eviction on iGPU unless entering
> hibernation, since system RAM and stolen memory keep their contents.
> 
> A VF needs the eviction anyway. On suspend the GuC is soft reset, which
> drops the CCS save/restore contexts the VF registered for migration.
> They are only registered again on resume. If the VM is migrated in
> between, the flat CCS state of BOs left in TT is not saved and is lost.
> 
> Keep evicting on VFs, as before that commit.
> 
> The Sashiko AI review found this issue in an earlier patch of mine [1]
> that made a similar change. An AI coding assistant (Claude Code, Claude
> Opus 5.5) wrote the code change. I reviewed it and tested drm-tip with
> it on a Lunar Lake laptop, where it has no effect. I have no means
> to test the VF case myself.
> 
> Link: https://lore.kernel.org/all/sashiko-outbox-262182@kernel.org/ [1]
> Fixes: be082ef8157b ("drm/xe/pm: skip BO eviction on iGPU for non-hibernation sleep")
> Suggested-by: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>

Should hopefully exactly restore the old behaviour for VF flow. For sure 
did not intend to mess with that! Thanks.

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

> ---
> Follow-up to my earlie patch, which should be dropped, as suggested
> by Matthew Auld:
> https://lore.kernel.org/all/20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com/
> ---
>   drivers/gpu/drm/xe/xe_pm.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 19a46f3907fa..8bac2d3301b2 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -175,7 +175,11 @@ static void xe_rpm_lockmap_release(const struct xe_device *xe)
>    */
>   bool xe_pm_needs_bo_evict(struct xe_device *xe, bool hibernate)
>   {
> -	return IS_DGFX(xe) || hibernate;
> +	/*
> +	 * A VF loses its GuC CCS save/restore contexts on suspend, so the
> +	 * flat CCS state would be lost if the VM were migrated meanwhile.
> +	 */
> +	return IS_DGFX(xe) || hibernate || IS_SRIOV_VF(xe);
>   }
>   
>   /**
> 
> ---
> base-commit: c5778c6366dde1c876e72d116475178242030578
> change-id: 20261211-xe-pm-vf-evict-24441e09c257
> 
> Best regards,

