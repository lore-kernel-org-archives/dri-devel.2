Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AECF606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CGeXmU4j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7A2910E785;
	Fri,  4 Dec 2026 12:39:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32B7710E0D5;
 Fri,  4 Dec 2026 12:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796387993; x=1827923993;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=145Q1onjJ32OUEjILTrtHC/TR5EdwmCUglW1bTDrh+s=;
 b=CGeXmU4jUJbLi4h91iHleO5RMR09o8oXSBAT+H6iJFwYkFHrnd87mq15
 y8gCo9f4FeJdUIGLFwzMrq+YTZyItZMhKs1ZqLzPVO5mdJHvHcWUio+5+
 UufA0nlwc9yqshz0jl6/hDHJuPJ13/K1KUGWFJO3yM5iVdTvwQ0YD/3RV
 XSlIsA4Ibdm2Arc8SZnpYljHsV7IKEeWEMBP1h23lQLyVOsTGdAfm+ml9
 KyMpsbpO4W/XMRD3ugMW4QRFXr62wFkUN0U0WkGLKE5pLEPPXJEmr7ET7
 SHhniqjcwnGH4ekKaj5yn+YB8BmDibaeR014pNMFAmqwIm4yjdfArMQTs A==;
X-CSE-ConnectionGUID: 9EvCICt8QtOgAvAFoKND3w==
X-CSE-MsgGUID: ipWJWinHTcKYCu4kKvmqPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5251796"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5251796"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:21:51 -0800
X-CSE-ConnectionGUID: uy3B1oYcQf2c5w9pw2WeAg==
X-CSE-MsgGUID: i87O38tVR0mJl8LkTjEIbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15822589"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.244])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:21:47 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org, Linus Torvalds
 <torvalds@linux-foundation.org>, Uma Shankar <uma.shankar@intel.com>, Dave
 Airlie <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas
 =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
In-Reply-To: <70e4a049-a7bb-40fb-ad57-4b63661495e7@suse.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <70e4a049-a7bb-40fb-ad57-4b63661495e7@suse.de>
Date: Fri, 04 Dec 2026 14:21:44 +0200
Message-ID: <876f212b5617f1e4a5cad2e1049c087766a12731@intel.com>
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

On Fri, 04 Dec 2026, Thomas Zimmermann <tzimmermann@suse.de> wrote:
> Thank you Jani for all the amazing work you've done here. Best of luck 
> in whatever you do next.

Thanks, much appreciated!

BR,
Jani.


-- 
Jani Nikula, Intel
