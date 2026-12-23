Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BF5606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Pc9dxJw7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=88NX7YNJ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Pc9dxJw7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=88NX7YNJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23AFA10E5B2;
	Wed, 23 Dec 2026 20:53:41 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FF8D10E5B2;
 Wed, 23 Dec 2026 20:53:30 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 8CDDF221B2;
 Wed, 23 Dec 2026 20:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1798059207; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=BnT7RiIDylHvwX5Sb2nmYhqZmFw596Rp4jRIY0uqmHc=;
 b=Pc9dxJw738696s/1tWeE0iBjKP/P9fTMUfNzpnMNKiVsVUeIAOSTL1gPthpdwaJhlVIAyx
 i5gJnoOoUjMUSTYu6qIy1B/3E5HH2ShohT8/YoQKP7FhcC9fSp7P+2jM5TvcJwEymhCURz
 E9mgahGIwT+jLefEgRtFHNPUovirxcU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1798059207;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=BnT7RiIDylHvwX5Sb2nmYhqZmFw596Rp4jRIY0uqmHc=;
 b=88NX7YNJt4WF7p+0AON7Q/7mZJov6YhzrLM1GNBaAwH2k2tYoVinVh2H5MMqBDSXj6Kf0e
 OKd+q+jff1V3hABA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1798059207; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=BnT7RiIDylHvwX5Sb2nmYhqZmFw596Rp4jRIY0uqmHc=;
 b=Pc9dxJw738696s/1tWeE0iBjKP/P9fTMUfNzpnMNKiVsVUeIAOSTL1gPthpdwaJhlVIAyx
 i5gJnoOoUjMUSTYu6qIy1B/3E5HH2ShohT8/YoQKP7FhcC9fSp7P+2jM5TvcJwEymhCURz
 E9mgahGIwT+jLefEgRtFHNPUovirxcU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1798059207;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=BnT7RiIDylHvwX5Sb2nmYhqZmFw596Rp4jRIY0uqmHc=;
 b=88NX7YNJt4WF7p+0AON7Q/7mZJov6YhzrLM1GNBaAwH2k2tYoVinVh2H5MMqBDSXj6Kf0e
 OKd+q+jff1V3hABA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D3FEB13523;
 Wed, 23 Dec 2026 20:53:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id KqPTLsY0LGucRAAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Wed, 23 Dec 2026 20:53:26 +0000
Date: Wed, 23 Dec 2026 21:53:25 +0100
From: Thomas Zimmermann <tzimmermann@suse.de>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-misc-fixes
Message-ID: <20261223205325.GA13314@linux.fritz.box>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MISSING_XM_UA(0.00)[]; RCPT_COUNT_TWELVE(0.00)[16];
 ARC_NA(0.00)[]; FREEMAIL_TO(0.00)[gmail.com,ffwll.ch];
 FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:url,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 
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

Ho Ho Ho,

A pull request on Christmas night,
fixing problems left and right.

This is the weekly PR from the drm-misc-fixes branch. I'm sending this out a bit earlier than usual, so that is doesn't interfere with the upcoming holidays. Next week will go back to the regular schedule.

Best regards
Thomas


drm-misc-fixes-2026-12-23:
Short summary of fixes pull:

amdxdna:
- Fix several use-after-free problems

core:
- sched: Preserve entity->rq when no schedulers are ready
- vblank: Fix vblank count jumps

vkms:
- Do not lock up with multi-CRTC commits
The following changes since commit d5e920f93daaafb80aa52a2b915e7c722705de71:

  drm/vkms: widen the packed pixel offset to size_t (2026-12-17 09:24:27 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-fixes-2026-12-23

for you to fetch changes up to a937be36652714990f2cef7c31e5e321345414a8:

  accel/amdxdna: Fix GEM lookup use-after-free in aie2_config_cu() (2026-12-22 08:43:38 -0800)

----------------------------------------------------------------
Short summary of fixes pull:

amdxdna:
- Fix several use-after-free problems

core:
- sched: Preserve entity->rq when no schedulers are ready
- vblank: Fix vblank count jumps

vkms:
- Do not lock up with multi-CRTC commits

----------------------------------------------------------------
Kory Maincent (1):
      drm: of: Fix drm_of_get_data_lanes_count_remote() return value documentation

Li Sheng (1):
      drm/sched: Preserve entity->rq when no schedulers are ready

Oarora Etimis (1):
      drm/vkms: fix CPU lockup when a commit spans two CRTCs

Quinn Valencia Cecil (1):
      drm/vblank: Fix vblank count jumps from early restore timestamps

Ziyue Luo (2):
      accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()
      accel/amdxdna: Fix GEM lookup use-after-free in aie2_config_cu()

 drivers/accel/amdxdna/aie2_ctx.c         | 42 +++++++++++++++++++++++++++-----
 drivers/accel/amdxdna/aie2_message.c     | 34 ++++----------------------
 drivers/accel/amdxdna/amdxdna_ctx.c      |  3 ++-
 drivers/accel/amdxdna/amdxdna_ctx.h      | 12 ++++++++-
 drivers/gpu/drm/drm_of.c                 |  4 +--
 drivers/gpu/drm/drm_vblank.c             | 21 +++++++++++++---
 drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c         | 18 +++-----------
 8 files changed, 85 insertions(+), 63 deletions(-)

-- 
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
