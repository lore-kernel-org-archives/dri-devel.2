Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4834F606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j6SUJRAz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E4210E585;
	Mon,  7 Dec 2026 12:01:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E566A10E585
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796644893; x=1828180893;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=kSuD85hsbHVA7OISrAnRaXKTPcS3W9ISzexmmgXE9Xo=;
 b=j6SUJRAzyOG2638lyxF8AxxPq00DahZYJv7lxjd2sjCC7AZaLZE+ghf+
 su8IAv3an8xLJ3nkXn/aJRvWfUjxgjtPWg9QQfJ/D6sbyBUGYZwlumYU0
 idra6WOiW5l3uOFAdwlIBPb6PqiGXGWhgGOsWL/FgyUlSqpS33uPT5XIK
 bC0c9quJgbOKDR4AwAfNvRL8+lvsuO6cziL6joZdQPlErF8CK3i8x4Xnt
 btNGz2Ud3VZ0sM9UYzUdZPQcn4kxNvGbxfclMKqg521Y+uBuXKlwelDBt
 AeGBxjw/ipSyzvKzpq/GMIgWgQEWkSCIfcUCSaobDygyMc/57Iu8TeNvI g==;
X-CSE-ConnectionGUID: j6rCLLGDQzaSOnpzu4SYPA==
X-CSE-MsgGUID: M/PM1HpaTDGhsBICwZKxwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5572575"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5572575"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:01:33 -0800
X-CSE-ConnectionGUID: UiqGOSgEQUCIG/D4BBneHA==
X-CSE-MsgGUID: QtuaLJ3TRLG/MU313V58qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14929691"
Received: from soc-5cg4396xfb.clients.intel.com (HELO [10.102.88.217])
 ([10.102.88.217])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:01:31 -0800
Message-ID: <05d121f2-c77a-42b0-8ec2-6a8d2b68e307@linux.intel.com>
Date: Mon, 7 Dec 2026 13:01:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] accel/ivpu: Remove ctx->lock on MMU context unmap
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com
References: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
Content-Language: en-US
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 4:01 PM, Dawid Osuchowski wrote:
> This series reduces lock contention during IVPU BO teardown and avoids a
> direct-reclaim deadlock by separating VA-node locking from page-table
> operations. In BO free, bo_list_lock is held only for the final list removal.
> 
> Jozef Wludzik (3):
>    accel/ivpu: Avoid taking the context lock when unmapping pages
>    accel/ivpu: Separate VA allocator locking from page-table locking
>    accel/ivpu: Shorten bo_list_lock hold time in BO free
> 
>   drivers/accel/ivpu/ivpu_gem.c         |  5 ++---
>   drivers/accel/ivpu/ivpu_mmu_context.c | 22 ++++++++--------------
>   drivers/accel/ivpu/ivpu_mmu_context.h |  5 ++++-
>   3 files changed, 14 insertions(+), 18 deletions(-)
> 

Applied to drm-misc-next as:
215a33db8347 ("accel/ivpu: Shorten bo_list_lock hold time in BO free")
40a1c7f3d85c ("accel/ivpu: Separate VA allocator locking from page-table 
locking")
91f10f0964ec ("accel/ivpu: Avoid taking the context lock when unmapping 
pages")
