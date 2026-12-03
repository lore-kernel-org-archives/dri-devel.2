Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48302606A68F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RnoBY5dk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB5A010E937;
	Thu,  3 Dec 2026 17:57:35 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 778B310E922;
 Thu,  3 Dec 2026 17:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:
 From:Reply-To; bh=qA+54ysYd9akq/rOR7HMWxgbzOHCHEeB1hbJTz37YDo=; t=1796320649; 
 x=2111680649; b=RnoBY5dkbyGIvxugX30zmb5lo4WJ8nOF0wG82kyEAtxAPYOSCcWS2gf2jL8E4
 mvCFd5yKDYnNUlhHt6qkVJ410z6SqX4r4ZQynrk4QgkP/26+8CcqYLDIpKmnfkt4Eujg0zeCEzcbb
 vI5rVp2qMWHDw5Z9GW7cmVP4QbjENnLaENtJUhAicllpmxoHFeMmQdFdMGjGzl/K/urXnk57hZTX9
 o7SnVherz9kGfqelk0NW10cCCYNPsJHTKOKOBwoppMBTiWy1739Ix26Q6aoawsEp0CCldp8WckgdV
 A27JfBA3za8s9FnRark4rQV+lGFgOUMRsMIlavNSF+YB57fKJA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with utf8esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tursulin@igalia.com>) id 1xZB3c-00000001kvk-1xgo;
 Thu, 03 Dec 2026 18:57:24 +0100
Date: Thu, 3 Dec 2026 17:57:23 +0000
From: Tvrtko Ursulin <tursulin@igalia.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>,
 Lucas De Marchi <lucas.demarchi@intel.com>,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dim-tools@lists.freedesktop.org
Subject: [PULL] drm-intel-gt-next
Message-ID: <axGtg4R154GO8PXp@localhost.localdomain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Dave, Sima,

A few cleanups landed since last week so this is the last drm-intel-gt-next
pull request for 7.5.

Apart from a security fix for read-only userptr objects, there are
improvements and fixes to large object allocations and shmem folio code,
and finally some stolen memory selftest improvements and fixes too.

Tvrtko

drm-intel-gt-next-2026-12-03:
Driver Changes:

Fixes/improvements/new stuff:

- Reject relocation writes to RO userptr (Joonas Lahtinen)
- Fixes and improvements for large object allocation and folio handling  (Krzysztof Karas)

Miscellaneous:

- Stolen memory selftests fixes and improvements (Sebastian Brzezinka)
The following changes since commit 4e9db08db75f55c920986ac929cfd82a4ee99f41:

  drm/i915/gem: Reset err for each fence entry (2026-10-29 09:40:26 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-gt-next-2026-12-03

for you to fetch changes up to 71c055728b729a412e71d38daad6e1baf4739d7e:

  drm/i915/selftests: take error_mutex in stolen reset test (2026-12-02 16:47:10 +0100)

----------------------------------------------------------------
Driver Changes:

Fixes/improvements/new stuff:

- Reject relocation writes to RO userptr (Joonas Lahtinen)
- Fixes and improvements for large object allocation and folio handling  (Krzysztof Karas)

Miscellaneous:

- Stolen memory selftests fixes and improvements (Sebastian Brzezinka)

----------------------------------------------------------------
Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Krzysztof Karas (6):
      drm/i915/shmem: Validate max_segment
      drm/i915/gem: Count mapped pages in a folio
      drm/i915/gem: Free sg table on failure to acquire second folio
      drm/i915/gem: Pull out size validation into a separate function
      drm/i915/gem: Read and shrink memory in a separate function
      drm/i915/gem: Remove iterator and use while loop

Sebastian Brzezinka (3):
      drm/i915/selftests: Fix unlocked mm.stolen in reset selftest
      drm/i915/selftests: Limit stolen reset test to usable stolen
      drm/i915/selftests: take error_mutex in stolen reset test

 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c |   4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c      | 169 +++++++++++++++----------
 drivers/gpu/drm/i915/gt/selftest_reset.c       |  52 +++++---
 3 files changed, 142 insertions(+), 83 deletions(-)
