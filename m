Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E37606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZRmYM/c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BF9E10ED92;
	Wed, 30 Dec 2026 18:44:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E8E710E723;
 Wed, 30 Dec 2026 18:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798656247; x=1830192247;
 h=message-id:date:mime-version:from:to:cc:subject:
 content-transfer-encoding;
 bh=JoCoqLme/VE+jgXrRb/18Xt6y88YScTr5MD7XHnhPOQ=;
 b=nZRmYM/c3JhTBkFvLzbUQjF3T1SWcvZJGqAnNErkASmt6RoBM910Wd7g
 CqUFiFq33Opzin/28vui6LiVovk6anB90gdVh7VjnAyhVzDMvIcQ3g/2y
 D7IBIwi3fsDZl2xAFqsP+3AcxSluSGENEC2nBAVzmC/RV2y8wC1K5dk6D
 Q0XfeIeFCwi4zhwf8rcooxxCdtvtNtXDa7ruS3vwvz6blwF5xExC9Ij0s
 5bD+kROo77f/7sjmjp+aphYReYWlTb45Y4zck00gH92Kt/0yb95McmXrZ
 fFzkgqFxZxMwuEqFgDFUFengbtY+4RceCUxwf88n1VbDhT40OTQOSFrw7 A==;
X-CSE-ConnectionGUID: IVJXsg1YQcufmEzjKymtag==
X-CSE-MsgGUID: 8wtlXKQGQ7acgTHTwgEf7g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7530028"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7530028"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 10:44:06 -0800
X-CSE-ConnectionGUID: XcNGrlyJRMiTvkHfkeegkQ==
X-CSE-MsgGUID: PeOWBe4cRlifT1fshgL5mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21043131"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.244.115])
 ([10.245.244.115])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 10:44:02 -0800
Message-ID: <38856bb6-0a4e-4743-b4b3-08b76635c467@linux.intel.com>
Date: Wed, 30 Dec 2026 19:43:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Simona Vetter <simona.vetter@ffwll.ch>, Dave Airlie <airlied@gmail.com>
Cc: dim-tools@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Oded Gabbay <ogabbay@kernel.org>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Jani Nikula <jani.nikula@linux.intel.com>
Subject: [PULL] drm-misc-next-fixes
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima,

Last pull request for 2026! Happy newyear in advance!

Kind regards,
~Maarten Lankhorst

drm-misc-next-fixes-2026-12-30:
drm-misc-next-fixes for v7.5:
- Tegra fixes for fuse and GV11B.
The following changes since commit 43e52d5ab5d7e8ef6919de6e02f666e9716cdd01:

  Merge tag 'drm-misc-next-2026-12-12' of https://gitlab.freedesktop.org/drm/misc/kernel into drm-next (2026-12-14 07:36:39 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-next-fixes-2026-12-30

for you to fetch changes up to b5d6504e05b40523f14e69c1f591fc4eaba58f0d:

  drm/nouveau/tegra: Add device tree compatible for GV11B (2026-12-16 11:58:32 +1000)

----------------------------------------------------------------
drm-misc-next-fixes for v7.5:
- Tegra fixes for fuse and GV11B.

----------------------------------------------------------------
Mikko Perttunen (1):
      drm/nouveau/tegra: Add device tree compatible for GV11B

Sasha Levin (1):
      drm/nouveau/tegra: Keep the fuse clock enabled while the GPU is powered

 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |  1 +
 drivers/gpu/drm/nouveau/nouveau_platform.c         |  8 ++++++++
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 22 ++++++++++++++++------
 3 files changed, 25 insertions(+), 6 deletions(-)
