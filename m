Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D29606A339
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZKlcNzEX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD30C10F8A9;
	Tue,  1 Dec 2026 13:21:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 411ED10F8A9;
 Tue,  1 Dec 2026 13:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796131286; x=1827667286;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=stEASU8GBmaM7ptJDiryxwZYmWWO27MTs4BPY2iocY0=;
 b=ZKlcNzEXsqchKrx9XWMS7h3v6r5wwFc7SMecoFl6aRmZnmSvTIUjoFtP
 Frd4/VZEdd1F2pu6DY5KA4ix/twvb6eoTM/TxpfDwNow9gX7FKWkfwwSz
 xLrxWOQCt1ZaQGQfodW95XwmpGXbG841Gw6OCfc3aVBC/oU0jCO/HH+Qx
 Tw57LFBn69OsqccK8Bx+fdbwNZW5eazeB9W21sbIZ2LNkO89IXnQVYX3M
 UCaNZNnov67O8n9X/7P01SiuO8+znBMZ60rXd1WUpRxIb+rmWkS5UjGgg
 5B6xDjQB7HWlL8oG5Oq+GFhvVrzneIYmsHcFJ+ufDOAj2RKYG+3Ba9aOH g==;
X-CSE-ConnectionGUID: p9kMolt4QyypACgVKoXObg==
X-CSE-MsgGUID: iPWlw/CSSBOVXwdrdD8iRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5012208"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5012208"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:21:23 -0800
X-CSE-ConnectionGUID: yBV+GaDBTsSQWlLamoYTNQ==
X-CSE-MsgGUID: 9k9THNwsSS+Ea+t648XpUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4695649"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.245.0])
 ([10.245.245.0])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:21:19 -0800
Message-ID: <1b07b1f6-8186-431c-98b2-9e8a9ca87dfa@intel.com>
Date: Tue, 1 Dec 2026 13:21:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/20] drm/xe/eudebug: Add documentation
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
 <20261109135549.4128280-4-mika.kuoppala@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261109135549.4128280-4-mika.kuoppala@linux.intel.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/11/2026 13:55, Mika Kuoppala wrote:
> Add core documentation for connection setup and events.
> Follow-up patches can then incrementally add their workings.
> 
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> ---
>   Documentation/gpu/xe/index.rst      |  1 +
>   Documentation/gpu/xe/xe_eudebug.rst | 56 +++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_eudebug.c     | 19 ++++++++++
>   3 files changed, 76 insertions(+)
>   create mode 100644 Documentation/gpu/xe/xe_eudebug.rst
> 
> diff --git a/Documentation/gpu/xe/index.rst b/Documentation/gpu/xe/index.rst
> index 0247a255f7e6..8d4abdfe71a7 100644
> --- a/Documentation/gpu/xe/index.rst
> +++ b/Documentation/gpu/xe/index.rst
> @@ -36,3 +36,4 @@ The display, or :ref:`drm-kms`, support for drm/xe is provided by
>      xe_configfs
>      xe_gt_stats
>      xe_sigid
> +   xe_eudebug
> diff --git a/Documentation/gpu/xe/xe_eudebug.rst b/Documentation/gpu/xe/xe_eudebug.rst
> new file mode 100644
> index 000000000000..a73f8bd9a8e9
> --- /dev/null
> +++ b/Documentation/gpu/xe/xe_eudebug.rst
> @@ -0,0 +1,56 @@
> +.. SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +
> +===================================
> +Xe EU Debug (eudebug)
> +===================================
> +
> +.. The uapi header is also included in full by driver-uapi.rst, so keep
> +   the structs pulled in here out of the global C namespace to avoid
> +   duplicate declaration warnings.
> +
> +.. c:namespace:: xe_eudebug
> +
> +Overview
> +========
> +
> +The EU Debug (eudebug) subsystem provides an interface for debugging
> +Execution Unit (EU) workloads on Intel Xe GPUs, independently from
> +CPU process debugging. This enables tools like GDB (via gdbserver-intelgt)
> +to debug GPU compute workloads through the Level-Zero Debug API.
> +In practice, this allows SYCL/DPC++ workloads submitted by the
> +compute-runtime to be debugged interactively.
> +
> +
> +Connection Establishment
> +========================
> +
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
> +   :doc: Connection Establishment
> +
> +Events
> +======
> +
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
> +   :doc: Events
> +
> +Reading Events
> +--------------
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :doc: DRM_XE_EUDEBUG_IOCTL_READ_EVENT
> +
> +Base Event Header
> +-----------------
> +
> +The debugger receives events with the DRM_XE_EUDEBUG_IOCTL_READ_EVENT
> +ioctl on the eudebug file descriptor. Every event has
> +:c:type:`drm_xe_eudebug_event` as a header.
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :identifiers: drm_xe_eudebug_event
> +
> +Resource Event Types
> +--------------------
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :identifiers: drm_xe_eudebug_event_vm
> diff --git a/drivers/gpu/drm/xe/xe_eudebug.c b/drivers/gpu/drm/xe/xe_eudebug.c
> index 0a57d99fc5e8..61572c006d22 100644
> --- a/drivers/gpu/drm/xe/xe_eudebug.c
> +++ b/drivers/gpu/drm/xe/xe_eudebug.c
> @@ -19,6 +19,25 @@
>   #include "xe_macros.h"
>   #include "xe_vm.h"
>   
> +/**
> + * DOC: Connection Establishment
> + *
> + * To debug a target DRM client, the debugger must first establish
> + * a connection using :c:type:`drm_xe_eudebug_connect`.
> + *
> + */
> +
> +/**
> + * DOC: Events
> + *
> + * Resource creation/destruction and hardware state changes are
> + * delivered as events to the debugger.
> + *
> + * To read an event, ioctl DRM_XE_EUDEBUG_IOCTL_READ_EVENT command
> + * can be issued with prefilled :c:type:`drm_xe_eudebug_event` as argument.

Perhaps more clear if we write as something like:

"To read an event, ioctl DRM_XE_EUDEBUG_IOCTL_READ_EVENT can be issued 
with prefilled :c:type:`drm_xe_eudebug_event` header which has @len set 
to the buffer size, @type set to DRM_XE_EUDEBUG_EVENT_READ, and all 
other fields zero."

Either way,
Reviewed-by: Matthew Auld <matthew.auld@intel.com>

> + *
> + */
> +
>   #define cast_event(T, event) container_of((event), typeof(*(T)), base)
>   
>   static const struct rhashtable_params rhash_res = {

