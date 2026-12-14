Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91EF606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HYzBC/Ce
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28EFC10E221;
	Mon, 14 Dec 2026 12:18:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9737810E221
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797250699; x=1828786699;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=J2oAaYjg1Btz3+IHhyW5euIejSZAp6jHergeIRLWhLw=;
 b=HYzBC/Cemz8jx+reTwvYwSdjA2wS+iz/5m9L1yaz9r+oBcZWRs/Asqe5
 stZAPBESmdP33JiUbPsaSm2NzXq34L1Tgc0nu9+hd8Y81ixMZ28oF48+I
 Pk1FVeYX2n1tcezbiV6LFwR1GMoV3PzbvVBSEDjmzX9AHjzE3Mx8jBEcS
 dSUDtL60VxeogW29yAUC/aF1ptumvitFtJZExyuHeKLNQ5okfcZZlEXf8
 98oSsvxe6qYMdQV+yr8DGOnbfAjO+WGInZgLSqoyBu8uwymVfcaN/b1UK
 uO6bY/7SD8JLIsMCTionmjU5X1HBX+AXIDdsW1TFwpKkOgSj8K+zjAsg/ w==;
X-CSE-ConnectionGUID: /v8kR2YKTa6m6c4WpMBqMg==
X-CSE-MsgGUID: OPls5HegQEux1B8z8BmHLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6221131"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6221131"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:18:19 -0800
X-CSE-ConnectionGUID: Vq2xFH1BTTKnN0g9VjEokg==
X-CSE-MsgGUID: YTrL24dgTeGtDQGZ0hYahQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16515511"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO [10.245.245.207])
 ([10.245.245.207])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:18:18 -0800
Message-ID: <f8600163-4d6c-4f53-8202-0bd525a25701@intel.com>
Date: Mon, 14 Dec 2026 12:18:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm: fix kernel-doc issues in include/drm
To: Jani Nikula <jani.nikula@intel.com>, dri-devel@lists.freedesktop.org
References: <20261211114837.236296-1-jani.nikula@intel.com>
 <20261214092806.885381-1-jani.nikula@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214092806.885381-1-jani.nikula@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 09:28, Jani Nikula wrote:
> Fix a handful of kernel-doc issues in include/drm.
> 
> Found using 'make HEADER_CHECK=include/drm headercheck'.
> 
> v2: Remove @peer from struct drm_pagemap_owner_list (Sashiko)
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
