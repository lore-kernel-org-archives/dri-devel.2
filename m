Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7D5606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdIyNUDP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 394B210EBC3;
	Fri,  4 Dec 2026 12:47:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D87710E828;
 Fri,  4 Dec 2026 12:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796388459; x=1827924459;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=mjfj9FIWvP3lANC09jsKoyo2b9QNEtnB6qF25Pece7E=;
 b=VdIyNUDPvS9yDdAC4nvYCuCxb02un6SaFStl3TDdtHd3PhFo0AffaTRy
 iKws5l92TXHetpUuph4FLQdMRqUaLvm6mKPSQKS0DP2E36JYRyW7CbQRP
 fKNXtVY8Obayh9bEekOdRwQ/Ck446TDJQz1tIDpig/UyYsHPn9KGMrnEb
 D1xfr/GrHfTpB1Rj/tyi80bPI769IBasmOUdDNfsBgzyHrrapHRa2lvX1
 UdUuw1P33wpU2tpZpfkt0hrTEI16xDHRNPC/zV/PJTDCSpIIATXxczy52
 sLuMIiJgcUUZ38S1zOZjBX7xhC7CjTdP8zd8w/q4BVv9qXImhhVHX10w0 Q==;
X-CSE-ConnectionGUID: 49JLOvtQTOakkIwFr5kvsQ==
X-CSE-MsgGUID: pej9ztq3RLal1WgtLu5I8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5272890"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5272890"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:20:55 -0800
X-CSE-ConnectionGUID: f5nljDJsQQmd+MC+/pjVcQ==
X-CSE-MsgGUID: 6FoM6wFGTSS17sjcx2CafA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14231468"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.244])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:20:51 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: "Shankar, Uma" <uma.shankar@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Linus
 Torvalds <torvalds@linux-foundation.org>, Dave Airlie <airlied@redhat.com>,
 Simona Vetter <simona.vetter@ffwll.ch>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, "Vivi, Rodrigo"
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas
 =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Thomas
 Zimmermann <tzimmermann@suse.de>
Subject: RE: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
In-Reply-To: <BL1PR11MB5383C45EE1F4057C53C07426F44A2@BL1PR11MB5383.namprd11.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <BL1PR11MB5383C45EE1F4057C53C07426F44A2@BL1PR11MB5383.namprd11.prod.outlook.com>
Date: Fri, 04 Dec 2026 14:20:48 +0200
Message-ID: <9f2e205ec6489278fe7218fdc9ee6955dbc5cb19@intel.com>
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

On Fri, 04 Dec 2026, "Shankar, Uma" <uma.shankar@intel.com> wrote:
> Thanks Jani for all the contributions as maintainer and guide to Intel
> team and the community in general. Big shoes to fill, will try to keep
> up the standards you have set.

All the best in your new role!

Just remember, you're not alone. There's a lot of maintainer and
developer experience around you, both at Intel and in the
community. They got your back.

You'll make mistakes. Don't worry about it. We've been there, done
that. We just call it "experience" now.

Years and years ago, I set the topic on our maintainer chat, and it's
been there ever since, sort of as a guiding principle. You'll see it
yourself soon enough, but here goes:

"There isn't a problem that can't be made worse by rushing a solution."


BR,
Jani.


-- 
Jani Nikula, Intel
