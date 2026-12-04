Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AA2606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HOjokULb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8B3C10E7E6;
	Fri,  4 Dec 2026 12:22:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05D6810E224;
 Fri,  4 Dec 2026 12:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796386963; x=1827922963;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=2b22PSaMA7jCeGaLnqBph4BPEb6cq0wxdN85I9gODJQ=;
 b=HOjokULbEjSjR6/pBXT13a+xBVwCOU5/VGKpwVvrrw3lfXyyVk7T/B14
 OE4MuoubJwK1Mq4sTzwxe6aj87JKbE3nmuDE8cta8tNSC1BrSroGHYrhU
 w7+wwYKlUkUXTYwiwdtIA0jnfa2/WkTcAAa57Vf5cF3ixzqZn0/lIGouE
 sU2VH231tdfe3PcxOPEr0NI7FzD+KgcFk7he7kmEBP/HhISRf8cMbVTcP
 07uEWzebQRgeWrs41Fwsh8V12E1Zv16YgFeK49qpZnUMpuEla+3GW5M2q
 +nLDMOAXvhYD8wVPUMMc9jWh/1MFPgDCOvxtjfZfOecKmc5oGrAMx8GLM Q==;
X-CSE-ConnectionGUID: Yr4h2x/fQVWOw/qzFkcWGA==
X-CSE-MsgGUID: 3nDGagWURja0Gp0CrxafkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5412078"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5412078"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:22:42 -0800
X-CSE-ConnectionGUID: 31nOiU6BTkSJUokWiBgjrQ==
X-CSE-MsgGUID: EYfS2glTSveMFiEylBvYLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14383355"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.244])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:22:37 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Linus
 Torvalds <torvalds@linux-foundation.org>, Uma Shankar
 <uma.shankar@intel.com>, Dave Airlie <airlied@redhat.com>, Simona Vetter
 <simona.vetter@ffwll.ch>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Thomas =?utf-8?Q?Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
In-Reply-To: <axKJOZiBEbKyIBIO@houat>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <axKJOZiBEbKyIBIO@houat>
Date: Fri, 04 Dec 2026 14:22:34 +0200
Message-ID: <086edada2073c8e9bae3e7c51314f81f8954e126@intel.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026, Maxime Ripard <mripard@kernel.org> wrote:
> Thanks a lot for all the work you've been doing over the years, and good
> luck wherever you go next.

Thanks, much appreciated!

> And congrats Uma :)

Indeed!


BR,
Jani.


-- 
Jani Nikula, Intel
