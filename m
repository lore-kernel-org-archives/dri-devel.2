Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8602606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lHPQVGUU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3UHbYYq7;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lHPQVGUU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3UHbYYq7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A5F610E508;
	Fri,  4 Dec 2026 07:54:30 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E4B510E1DB;
 Fri,  4 Dec 2026 07:54:18 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id AF5C734AED;
 Fri,  4 Dec 2026 07:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796370856; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uqqg2nJW1Kah/j2NWEVYvMg+W+zS3/2zN1Rs5kmYFdY=;
 b=lHPQVGUU5p4GwmNHcEnZM+rJY64ogKTtOTyaVhwwmuIlbk8gbxwkeOYP55dn6K4TWodd+5
 KSc12Jwvyx4YqaWKSN4wSJ/+oGb7ric0ADDsAFcFcIS+YDWDDFaonUxyOB3foomKkUU+3o
 3edUOKA1Z/QvcNsPmvo2VcJxTRkKc7Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796370856;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uqqg2nJW1Kah/j2NWEVYvMg+W+zS3/2zN1Rs5kmYFdY=;
 b=3UHbYYq7nrnR6neDGGP3GVMxfaM7gTLtbEUk3x3iqZqPhJEbJyzNJqCg8pclYfXAW+LUF0
 rp4orE91kq3GuPAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796370856; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uqqg2nJW1Kah/j2NWEVYvMg+W+zS3/2zN1Rs5kmYFdY=;
 b=lHPQVGUU5p4GwmNHcEnZM+rJY64ogKTtOTyaVhwwmuIlbk8gbxwkeOYP55dn6K4TWodd+5
 KSc12Jwvyx4YqaWKSN4wSJ/+oGb7ric0ADDsAFcFcIS+YDWDDFaonUxyOB3foomKkUU+3o
 3edUOKA1Z/QvcNsPmvo2VcJxTRkKc7Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796370856;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uqqg2nJW1Kah/j2NWEVYvMg+W+zS3/2zN1Rs5kmYFdY=;
 b=3UHbYYq7nrnR6neDGGP3GVMxfaM7gTLtbEUk3x3iqZqPhJEbJyzNJqCg8pclYfXAW+LUF0
 rp4orE91kq3GuPAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1A6031352B;
 Fri,  4 Dec 2026 07:54:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id zKAIMadxEmtVMwAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Fri, 04 Dec 2026 07:54:15 +0000
Date: Fri, 4 Dec 2026 08:54:14 +0100
From: Thomas Zimmermann <tzimmermann@suse.de>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-misc-fixes
Message-ID: <20261204075414.GA15805@linux.fritz.box>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 MIME_TRACE(0.00)[0:+]; FREEMAIL_TO(0.00)[gmail.com,ffwll.ch];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCPT_COUNT_TWELVE(0.00)[16];
 ARC_NA(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; MISSING_XM_UA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:url]
X-Spam-Score: -13.30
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima,

here's the drm-misc-fixes PR with the usual changes that happen in -fixes.
It's a bit on the larger side for drm-misc-fixes. Note that there are also
small changes to dma-buf and gpio, besides DRM.

Best regards
Thomas


drm-misc-fixes-2026-12-04:
Short summary of fixes pull:

amdgpu:
- Fix timestamp misordering

bridge:
- lt9611uxc: Fix firmware update verification
- nwl-dsi: Fix DSI disable logic
- tc358762: Fix reset gpio handling

core:
- edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
- sched: Fix timestamp handling
- ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

dma-buf:
- dma-fence: Fix timestamp misordering

exynos:
- hdmi: Put bridge on errors

imagination:
- Fix leaks in HWRT data set handling

nouveau:
- Do not unmask hardware interrupts while unarmed

panel:
- raydium-rm68200: Set prepare_prev_first

panthor:
- Fix NULL deref in syncobj handling
- Fix partial unmaps
The following changes since commit bf57105b00e32d37b666c029c8c6b8708391da20:

  drm/nouveau/devinit/gf100-: fix double vbios init checks (2026-11-26 10:19:56 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-fixes-2026-12-04

for you to fetch changes up to ae720e1e682846a3c23ba572d96a38f46709bef0:

  drm/nouveau/intr: do not unmask hardware interrupts while unarmed (2026-12-03 21:11:56 -0500)

----------------------------------------------------------------
Short summary of fixes pull:

amdgpu:
- Fix timestamp misordering

bridge:
- lt9611uxc: Fix firmware update verification
- nwl-dsi: Fix DSI disable logic
- tc358762: Fix reset gpio handling

core:
- edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
- sched: Fix timestamp handling
- ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

dma-buf:
- dma-fence: Fix timestamp misordering

exynos:
- hdmi: Put bridge on errors

imagination:
- Fix leaks in HWRT data set handling

nouveau:
- Do not unmask hardware interrupts while unarmed

panel:
- raydium-rm68200: Set prepare_prev_first

panthor:
- Fix NULL deref in syncobj handling
- Fix partial unmaps

----------------------------------------------------------------
Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

Arun Iyengar (1):
      drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred

Boris Brezillon (5):
      drm/panthor: Avoid false positives in iova_mapped_as_huge_page()
      drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs
      drm/panthor: Consolidate the is-huge-page-mapping test
      drm/panthor: Actually check huge-page mapping on sparse regions
      drm/panthor: Remove redundant panthor_fix_sparse_map_offset() call

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Liu Ying (1):
      drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Maxime Ripard (1):
      MAINTAINERS: Add Luca Ceresoli as bridge maintainer

Philipp Stanner (3):
      dma-buf: dma-fence: Fix timestamp misordering
      drm/sched: Prevent overwrite of non-existing timestamp
      drm/amdgpu: Fix timestamp misordering

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Stefan Ghetu (1):
      drm/panel: raydium-rm68200: Set prepare_prev_first

Suyuan Wang (2):
      drm/imagination: Destroy the common FW object when HWRT data setup fails
      drm/imagination: Don't truncate the layer count in max_rts

Thomas Hellström (1):
      drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

Tuo Li (1):
      drm/panthor: Fix NULL pointer dereference in sync signal cleanup

Yige Jiang (1):
      drm/exynos: hdmi: put bridge reference on probe failure

 MAINTAINERS                                   |   2 +-
 drivers/dma-buf/dma-fence.c                   |   9 +++
 drivers/gpio/gpiolib-of.c                     |   7 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c       |   4 +-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c    |   3 +-
 drivers/gpu/drm/bridge/nwl-dsi.c              |   6 +-
 drivers/gpu/drm/bridge/tc358762.c             |   6 +-
 drivers/gpu/drm/drm_edid.c                    |   8 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c          |   6 +-
 drivers/gpu/drm/imagination/pvr_hwrt.c        |   2 +
 drivers/gpu/drm/imagination/pvr_hwrt.h        |   2 +-
 drivers/gpu/drm/nouveau/nvkm/core/intr.c      |   9 ++-
 drivers/gpu/drm/panel/panel-raydium-rm68200.c |   2 +
 drivers/gpu/drm/panthor/panthor_drv.c         |   4 +-
 drivers/gpu/drm/panthor/panthor_mmu.c         | 112 ++++++++++++++++++--------
 drivers/gpu/drm/scheduler/sched_main.c        |  15 +++-
 drivers/gpu/drm/ttm/ttm_bo_util.c             |  20 +++++
 include/drm/ttm/ttm_bo.h                      |  15 +---
 include/linux/dma-fence.h                     |   6 +-
 19 files changed, 167 insertions(+), 71 deletions(-)

-- 
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
