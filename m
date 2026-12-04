Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49857606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gwNiFaEu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84C1E112EB2;
	Fri,  4 Dec 2026 11:41:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19F07112EB2;
 Fri,  4 Dec 2026 11:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796384489; x=1827920489;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=zXg8/DzlGXf4lQlW6jHPay0B8dqxPqyr5N7aDRRDVRQ=;
 b=gwNiFaEu1bijjKA2kmdHFYtsYs3mQO0lUNbLh/X/BgbR/LXuHP3o5Klj
 BrAey0WJHfXEkfFBq/D61mlH2iDlCnS7GNF61oMBcWCO8u2aGLp8euyqH
 PL7qAGGyNhXKxQtvW4/3QsGlDZ7ZkDVexxA5iIEaqzJ3O1/bhG6jnB939
 o82oKLjhVFkefXrtA6zNCjaaf0ZRQ+RfvkkYbnPbJLKusW+V14NpGpgnG
 sO4/SOU0bDMEPepgLfxeIhpt0gbzTlxN5WT33U4q721sn7slT+FUt032d
 lsa5dfDcJQNzNbWcT1Fruz9Es1XEKUBR13Uf2Pbr4oqnahJpdymWAVDaW A==;
X-CSE-ConnectionGUID: FZdLa8m5TYCz9Oa87yNGkQ==
X-CSE-MsgGUID: aN8WuSlJQUm59fLXjjhnzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5301636"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5301636"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:41:29 -0800
X-CSE-ConnectionGUID: fLFVwpN8T5WxvX1jq3RYRg==
X-CSE-MsgGUID: B6MD6j+NTfCVbXuHEzmHBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15708978"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.244])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:41:26 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Simona Vetter <simona.vetter@ffwll.ch>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Dave Airlie
 <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>
Subject: Re: [PATCH 2/2] CREDITS: Add Jani Nikula
In-Reply-To: <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <20261203204011.28738-2-jani.nikula@intel.com>
 <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Date: Fri, 04 Dec 2026 13:41:24 +0200
Message-ID: <ca4d0d1d3ddd0d54a025693a868e2a614f0e7b92@intel.com>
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

On Fri, 04 Dec 2026, Simona Vetter <simona.vetter@ffwll.ch> wrote:
> Thanks a lot for all the work and care you poured into this, really
> appreciated working together with you over the past more than a decade!

Likewise!

Reflecting on it, we did achieve some pretty good stuff, expanding first
from one to two maintainers, and eventually to the whole shared
maintainer/committer model, with the drm-tip integration tree and the
tooling around it all.

It was a good run.

> And all the best for your next endeavour, wherever that may lead you!

Thanks!


BR,
Jani.


-- 
Jani Nikula, Intel
