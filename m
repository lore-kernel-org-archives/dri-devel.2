Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D595D606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPofdwx/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 435A810EA90;
	Mon,  7 Dec 2026 14:48:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7116F10EA90;
 Mon,  7 Dec 2026 14:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654899; x=1828190899;
 h=from:to:cc:subject:date:message-id:mime-version;
 bh=r+IZxgMULEPrFO6twEPBPUtZGsV3oesNVSrXYV4ipnM=;
 b=jPofdwx/CTJ07VGUl4uxfIsuO2GQHp7DqxWUphfBcTZXJVxF8uDY4eMh
 5RPK3Vpqx+ZSRqkThtUz8U+tkRmn/u60IjOYGDxUIVO396Hb3RLQ+3xg4
 NUvH0sYiFYxzE5S/ZgIZ1Fu/Gq4IuJhdW4zNYT/dE4nPnBXhxz10YB8Tz
 B7azMbkIo87KXVMIKr3GhyLRPmdWNiVUGUDudwLXBNCNm4itxwOKUWN7y
 3gSFEUtJ75BfdNCX/X4iaqsBTCplUFFzXE0YFwwVYWw2nvZMkaNAReru8
 CTJ4cyx72d3wyf1ENOD+3PP4vR/FfofxhQzVKrjR6dxWP/Yi4o1JemJbW w==;
X-CSE-ConnectionGUID: HoglsE5SSFyF3j/nAYDd4g==
X-CSE-MsgGUID: nJ6X4z5nRtGcTlXZICSZug==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5484819"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5484819"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:48:18 -0800
X-CSE-ConnectionGUID: E7gWYyrqTsWg5RBlvr5msw==
X-CSE-MsgGUID: PpDaVQsdRTq3IuGK3gP/9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14513783"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:48:15 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 Nathan Chancellor <nathan@kernel.org>, linux-kbuild@vger.kernel.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: kconfig transitional symbol woes
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Date: Mon, 07 Dec 2026 16:48:12 +0200
Message-ID: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


I'm trying to use the "transitional" kconfig symbols, seems like a
useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfig
and drivers/gpu/drm/xe/Kconfig.

Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
block, and that is in turn included from drivers/video/Kconfig inside an
"if HAS_IOMEM" block.

It took me a while to realize those if clauses were the cause for the
"error: transitional symbols can only have help sections"
messages. Apparently they effectively turn into dependencies for the
transitional symbols which you can't have. The error messages weren't
really helpful at all, but I figured it out.

The bigger problem is that I'd have to move the relevant kconfig symbols
somewhere pretty detached from the driver Kconfig files to not have the
dependency. It's ugly, and I fear they'll also be forgotten there.

Is there a way to ignore the dependencies for transitional symbols that
are not immediately in the kconfig description itself? I think we'd want
to use the feature all over the place in the drm subsystem, but as it
is, this requires a separate "Kconfig.transitional" dumping ground
Kconfig files included somewhere high up or similar.

BR,
Jani.

-- 
Jani Nikula, Intel
