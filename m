Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD617606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyeF8oh0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 268CD10E4A4;
	Tue,  8 Dec 2026 14:54:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFB8910E0B1;
 Tue,  8 Dec 2026 14:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796741666; x=1828277666;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=EOKdAKM5holmiWGBxBbWVek3LyAMScy/q7c1MFtPZj4=;
 b=jyeF8oh0EWnvY3w92XUTU46ou0aYAxBJGfkHzbTqsfyZTJu2P2VsKDn6
 LKy0TyFrJVewBPRxF4GIrhg5MqZ30CgFpQMmQVJT5lzBdoNUOou0hmeas
 xDq4duBdrkP+x7mfNHsiZA7frmdsrqLkEaZmkC/d/6fnecz9QS1F5pIM2
 K5QLLdRA0muJTNImg+PU8N4gDwDbRZ+1XNkIc4u6B4LRuXr9SBdypV+N9
 GRo9Oz8vZ7XFzuORsk4JZCU1ANMVtOCEZ+oL2WLCCVR9z8+0QuuLUVKiU
 yvQV401brQS52O+ePc1oP1p0aWYDtKqMd3KQ6SjwHAHaf0k97IYpPRV5v g==;
X-CSE-ConnectionGUID: IL1+VNYZRQej1rbn2Lmh3Q==
X-CSE-MsgGUID: NQZiWi/FSAmIgx23VPbiTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5589431"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5589431"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:54:25 -0800
X-CSE-ConnectionGUID: +FxEGynwRXOphvzEsTiUBQ==
X-CSE-MsgGUID: xpmXb0BXRa2kDYhl/O4q9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6477420"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO [10.245.244.170])
 ([10.245.244.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:54:22 -0800
Message-ID: <7785ebef-04b5-4367-b5e1-4f4b011ef2c2@intel.com>
Date: Tue, 8 Dec 2026 14:54:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 16/20] drm/xe/eudebug: Track debuggable exec queues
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
 <20261109135549.4128280-17-mika.kuoppala@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261109135549.4128280-17-mika.kuoppala@linux.intel.com>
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
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/11/2026 13:55, Mika Kuoppala wrote:
> Attention handling, added with the EU control interface later in the
> series, has to find the exec queue that raised attention. Track the
> debuggable exec queues in a device wide list instead of walking the
> exec queues of every client with a debugger attached.
> 
> v2: - enabled check under eudebug.lock, document return (Mika)
> 
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

