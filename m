Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32942606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LW/YXCzW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97DCB10E656;
	Tue,  8 Dec 2026 14:35:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E511C10E656;
 Tue,  8 Dec 2026 14:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796740504; x=1828276504;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=qeL0CzYIwas+2C2XcBu7jgRdOwgj9kyXJPUVGskZYSo=;
 b=LW/YXCzW7gyVKIWE+9FylUnA8neiUCjE28Av+/mdCuGlEvDVeZctzkea
 nt/fCEEQUahikiiN6zyIg9iyWmC400ob5aSe+O7hlUJ2kIdr+TwaXpNS2
 pRhnTgRTZIroScyfcttbcv4m+bE49a7w8w02dPrbqQIHO9d2ASOnbKKHi
 +w0tFMDVzzd066XeDhKA/IxfA9yuwJcNQF868BeBMZV9AdKGaVk+wvAsX
 lNP+KFjFOnldH7zcYY2LUZAZ1R+vG0lx++tfKf1eYSgwrLWtIlXbt21/2
 Xr9Dby7i0hU1TivS3CXY+HX/RgyOcS5b8Hea3tyaltg+aUryID/tWcu2/ A==;
X-CSE-ConnectionGUID: yXy1zrChQcOfQWU6TFzs+Q==
X-CSE-MsgGUID: YQ5TAXU5QryQt9DeM8+K0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5686419"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5686419"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:35:04 -0800
X-CSE-ConnectionGUID: 5coiVzB4TcCHB1w9IW8Qnw==
X-CSE-MsgGUID: dSx82SgyQM2yfvSY8A03Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16726194"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO [10.245.244.170])
 ([10.245.244.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:35:00 -0800
Message-ID: <2f3ecede-0f06-47cf-9409-3c9e4638a135@intel.com>
Date: Tue, 8 Dec 2026 14:34:58 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/20] drm/xe/eudebug: Add vm open/pread/pwrite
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
 <20261109135549.4128280-14-mika.kuoppala@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261109135549.4128280-14-mika.kuoppala@linux.intel.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/11/2026 13:55, Mika Kuoppala wrote:
> The debugger needs access to the client's vm to read and write, for
> example to inspect ISA/ELF and set up breakpoints.
> 
> Add an ioctl to open the target vm with the debugger client and
> vm_handle, and hook up pread/pwrite support.
> 
> Open will take a timeout argument so that standard fsync
> can be used for explicit flushing between cpu/gpu for
> the target vm.
> 
> Implement this for bo-backed storage. userptr will
> be done in the following patch.
> 
> v2: - checkpatch (Maciej)
>      - 32bit fixes (Andrzej)
>      - bo_vmap (Mika)
>      - fix vm leak if can't allocate k_buffer (Mika)
>      - assert vm write held for vma (Matthew)
> v3: - fw ref, ttm_bo_access
>      - timeout boundary check (Dominik)
>      - don't try to copy to user on zero bytes (Mika)
> v4: - offset as unsigned long (Thomas)
>      - check XE_VMA_DESTROYED
> v5: - drm_dev_put before releasing debugger (Mika)
> v6: - stop flushing on first error (Mika)
> v7: - deny access on debugger disconnect (Andrzej)
> v8: - correct offset calc in ttm_bo_access (Sashiko)
>      - overzealous warn removed (Sashiko)
>      - check param.extensions (Sashiko)
>      - avoid hitting assert (Sashiko)
>      - fix detach race on open (Claude)
>      - build assert on ioctl cmd (Claude)
>      - reject >u32 on vm lookup (Claude)
>      - allow smaller vmallocs before fail
> v9: - take runtime pm (Sashiko)
> v10: - bound the fsync timeout (Sashiko)
> v11: - no -EBUSY on discovery, lookup needs no eudebug.lock (Mika)
> v12: - reject imported dma-bufs with -EINVAL (Sashiko)
> 
> Cc: Andrzej Hajda <andrzej.hajda@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> ---

<snip>

> +static const struct file_operations vm_fops = {
> +	.owner   = THIS_MODULE,
> +	.llseek  = generic_file_llseek,

Are we meant to use fixed_size_llseek() here instead? The inode size is 
zero AFAICT, so are we not rather meant to pass in the vm->size 
manually? Maybe double check that. Assuming we can't just drop llseek?

> +	.read    = xe_eudebug_vm_read,
> +	.write   = xe_eudebug_vm_write,
> +	.fsync   = xe_eudebug_vm_fsync,
> +	.release = xe_eudebug_vm_release,
> +};

