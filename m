Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0673C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BKbQUx6p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72BCE10FAB9;
	Tue,  8 Dec 2026 13:58:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C9D410FAA4;
 Tue,  8 Dec 2026 13:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796738280; x=1828274280;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=1ryPfeS0A47GzsI6ATvl6uAeROh532KtUN+nwjgpGUQ=;
 b=BKbQUx6p7o2CSsoDQVhBeDVNpMZRDGHW2JBeB/VeqMqs8X0xnzY0k4ys
 s45NTks/YKF95UP5DG6qTdHvnB+0zuNOp5G5ezW6wfzcM/VJYTRnML/ra
 BPNUHZfspbQRD1pvMVbl1PizxhrHbY/CRmtPGOYNDTWlr4XwnuEXRBnj9
 M02dKQXU8Pqn8GnNalWSMhdBUyfHo3kz89RsvDFhNQkkjMK7r+WLFpeIx
 BYBs+KnitlwkDaJvJeN+LaqZ66pwk9jDOnIhNVkoDDUxg1yv5mWQws9pH
 tEI6DmqUB4LIlHbxKzlfB43w00m7xC74sD8pZshEqlsDbGhFt5NiL2o3d w==;
X-CSE-ConnectionGUID: 7r5GO3/nQcuQsVP0YpfASA==
X-CSE-MsgGUID: 4w1Nr/WTTZmWZ6iUuOUDww==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687805"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5687805"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:57:59 -0800
X-CSE-ConnectionGUID: ipZphySxTiy7I9QUIVOIpQ==
X-CSE-MsgGUID: Rzo/KY7lRY2nd2CYdjNFow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15582879"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO [10.245.244.170])
 ([10.245.244.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:57:57 -0800
Message-ID: <7ae5b306-442e-4433-b794-12501bcf25ba@intel.com>
Date: Tue, 8 Dec 2026 13:57:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/20] drm/xe/eudebug: Add ufence events with acks
To: Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: simona.vetter@ffwll.ch, matthew.brost@intel.com,
 christian.koenig@amd.com, thomas.hellstrom@linux.intel.com,
 joonas.lahtinen@linux.intel.com, gustavo.sousa@intel.com,
 jan.maslak@intel.com, dominik.karol.piatkowski@intel.com,
 rodrigo.vivi@intel.com, andrzej.hajda@intel.com, maciej.patelczyk@intel.com,
 gwan-gyeong.mun@intel.com, michal.wajdeczko@intel.com,
 dri-devel@lists.freedesktop.org
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-13-mika.kuoppala@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261109135549.4128280-13-mika.kuoppala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/11/2026 13:55, Mika Kuoppala wrote:
> When the vma is in place, the debugger needs to intercept before
> userspace proceeds with the workload, for example to install
> a breakpoint in an EU shader.
> 
> If the ufence is part of a bind sequence, attach the debugger in
> xe_user_fence. When the ufence signal is about to be delivered,
> check if this ufence needs to be tracked by the debugger.
> If so, stall the delivery of the ufence signal until the
> debugger has acked the ufence (event), with the ack ioctl.
> 
> v2: - return err instead of 0 to guarantee signalling (Dominik)
>      - checkpatch (Tilak)
>      - Kconfig (Mika, Andrzej)
>      - use lock instead of cmpxchg (Mika)
> v4: - improve ref handling and no ufences nodebug binds
> v5: - remove overzealous warn_on on bind_ref_seqno (Christoph)
>      - remove superfluous signalled (Mika)
>      - fix double free on bind sequence (Mika)
>      - Don't fill op fields if no debugger (Maciej)
> v6: - rework to align with xe_eudebug_bind_execute()
> v7: - fix setting signalled before debugger acks (Jan)
> v8: - explicit debugger set and clears (Mika)
>      - take reference for tracking check (Mika)
>      - fix leak of ref in handle_ack (Mika)
> v9: - enforce mbz on user_arg.type (Sashiko)
> v10: - avoid double signal if not tracked (Sashiko)
>       - clear bind ref seqno if no debugger (Sashiko)
>       - add reserved field
>       - avoid referencing ack after dropping lock (Claude)
>       - clear bind ref if tracking fails (Claude)
>       - use GFP_KERNEL for ack allocation
>       - don't starve discovery wq (Claude)
> v11: - clear bind ref if detached late (Sashiko)
> v12: - drop the debugger ref when not tracking (review-prompts)
> v13: - ack tree under the debugger lock (Mika)
> v14: - ack and its event added under one lock (Sashiko)
> 
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> ---
>   Documentation/gpu/xe/xe_eudebug.rst   |   9 +
>   drivers/gpu/drm/xe/xe_eudebug.c       | 391 +++++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_eudebug.h       |   9 +
>   drivers/gpu/drm/xe/xe_eudebug_types.h |   9 +-
>   drivers/gpu/drm/xe/xe_sync.c          |  47 ++--
>   drivers/gpu/drm/xe/xe_sync.h          |   3 +
>   drivers/gpu/drm/xe/xe_sync_types.h    |  29 +-
>   include/uapi/drm/xe_drm_eudebug.h     | 117 +++++++-
>   8 files changed, 573 insertions(+), 41 deletions(-)
> 
> diff --git a/Documentation/gpu/xe/xe_eudebug.rst b/Documentation/gpu/xe/xe_eudebug.rst
> index 71a8441e04cf..fbee568d44be 100644
> --- a/Documentation/gpu/xe/xe_eudebug.rst
> +++ b/Documentation/gpu/xe/xe_eudebug.rst
> @@ -74,3 +74,12 @@ Resource Event Types
>   
>   .. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
>      :identifiers: drm_xe_eudebug_event_vm_bind_op_debug_data
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :identifiers: drm_xe_eudebug_event_vm_bind_ufence
> +
> +Acknowledging Events
> +--------------------
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :identifiers: drm_xe_eudebug_ack
> diff --git a/drivers/gpu/drm/xe/xe_eudebug.c b/drivers/gpu/drm/xe/xe_eudebug.c
> index c6d08b27042d..934dc116120e 100644
> --- a/drivers/gpu/drm/xe/xe_eudebug.c
> +++ b/drivers/gpu/drm/xe/xe_eudebug.c
> @@ -22,6 +22,7 @@
>   #include "xe_hw_engine.h"
>   #include "xe_macros.h"
>   #include "xe_sriov_pf.h"
> +#include "xe_sync.h"
>   #include "xe_vm.h"
>   
>   /**
> @@ -290,10 +291,130 @@ static void xe_eudebug_put(struct xe_eudebug *d)
>   	kref_put(&d->ref, xe_eudebug_free);
>   }
>   
> +struct xe_eudebug_ack {
> +	struct rb_node rb_node;
> +	u64 seqno;
> +	u64 ts_insert;

ktime_t ?

> +	struct xe_user_fence *ufence;
> +};
> +

<snip>

> +
> +/**
> + * struct drm_xe_eudebug_ack - Deliver ack for an event
> + *
> + * If event base.flags has DRM_XE_EUDEBUG_EVENT_NEED_ACK set,
> + * then the associated resource processing is held for client and
> + * thus held for the debugger. In order to release the client,
> + * ack needs to be delivered with DRM_XE_EUDEBUG_IOCTL_ACK_EVENT.
> + * Each such event is acked once. When the connection is disconnected,
> + * including by the debugger closing it, everything still held is
> + * released as if acked.
> + *
> + * The ioctl returns -EINVAL if @seqno is not that of an event waiting for an
> + * ack, which includes one already acked, and -ENOTCONN once the
> + * connection has been disconnected.
> + */
> +struct drm_xe_eudebug_ack {
> +	/** @type: Type, must be zero */
> +	__u32 type;

Should this be DRM_XE_EUDEBUG_IOCTL_ACK_EVENT or something instead of 
MBZ? Seems a little odd to have a type but then never use it? Or maybe 
this could just be pad?

> +
> +	/** @flags: Flags, must be zero */
> +	__u32 flags;
> +
> +	/** @seqno: Seqno of event that is to be acked */
> +	__u64 seqno;
> +
> +	/** @reserved: Reserved field, must be zero. */
> +	__u64 reserved;
> +};
> +
>   #if defined(__cplusplus)
>   }
>   #endif

