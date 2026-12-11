Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978C5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kwNAXTF8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N/yNNSG/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XxqvXzWZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLjioNcR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0594D10EA02;
	Fri, 11 Dec 2026 16:12:18 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35D1010EA02;
 Fri, 11 Dec 2026 16:12:07 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 79EA921E11;
 Fri, 11 Dec 2026 16:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797005524; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/sab7sgEBkSCById0FK6TJjMypcUoSyodzeaQ8F139Y=;
 b=kwNAXTF8ismSjcUBoHnU/y9F7iTJInFh+gbZ/LaKRK/EEJa7g/AhWLzKEjdNHadJnSNA6q
 CmRlvS40BV3mAxTqZx9xSxqG6d/O7yLD0aJGA/88KHGGteCbfp+ddOXb52B8KsjfKZlR+2
 xVcU3k5jvHJQQQko5uQ17LPZyfeVQMY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797005524;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/sab7sgEBkSCById0FK6TJjMypcUoSyodzeaQ8F139Y=;
 b=N/yNNSG/hNs4n+xcXGR2yq+hcFlB5KNkaVMDo278ot8PUeFVL7Kj4fiTlRoPBQedDMOBch
 sI0wy/U8unYPmMCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797005523; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/sab7sgEBkSCById0FK6TJjMypcUoSyodzeaQ8F139Y=;
 b=XxqvXzWZYXRxPdwb2ccHWSm/21LhyhAgcOevwikOZAe+kZmJCQAJCERN1MiRpaesRUyJ8K
 dzBjefQY+MoGoKNTm97HClf5Mnuyk0n5Ch4meFUoGGdqJ+EbSG0zX97Uk+1mUKetBsMAdE
 TW+8rQIntI1XP0/oEqG0LAoog6hFptc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797005523;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/sab7sgEBkSCById0FK6TJjMypcUoSyodzeaQ8F139Y=;
 b=QLjioNcRnJiEpXuL0vBXfZ1ARu4QymWd7lLYCCc1VXMKhRrZuH19wX1yJ8i7vuNB9L4WzI
 C8XOz/e1fKiVqgBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BC817132D3;
 Fri, 11 Dec 2026 16:12:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Zmx2F9IgHGvpFQAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Fri, 11 Dec 2026 16:12:02 +0000
Date: Fri, 11 Dec 2026 17:12:01 +0100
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
Message-ID: <20261211161201.GA143199@linux.fritz.box>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
 DBL_BLOCKED_OPENRESOLVER(0.00)[gitlab.freedesktop.org:url, suse.com:url,
 imap1.dmz-prg2.suse.org:helo]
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

drm-misc-fixes-2026-12-11:
Short summary of fixes pull:

Hi Dave, Sima,

here's the PR for this week's drm-misc-fixes. Apologies for being
a bit later than usual.

Best regards
Thomas


core:
- atomic: Reject colorop updates in async flips

etnaviv:
- Handle scheduler entity errors
- Reset core during PM

meson:
- Limit regmap range to available registers

msm:
- Handle scheduler errors

nouveau:
- Do not unmask hardware interrupts while unarmed
- Replace incorrect divisions
- Resolve Kconfig dependencies

stm:
- Add plane blend-mode property
- Select REGMAP_MMIO

verisilicon:
- Fix plane atomic-state handling
The following changes since commit ae720e1e682846a3c23ba572d96a38f46709bef0:

  drm/nouveau/intr: do not unmask hardware interrupts while unarmed (2026-12-03 21:11:56 -0500)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-fixes-2026-12-11

for you to fetch changes up to 38dd616ae9bc2994e75329bd2401c298f8c51257:

  drm/etnaviv: hold the core in reset while runtime suspended (2026-12-10 22:45:47 +0100)

----------------------------------------------------------------
Short summary of fixes pull:

core:
- atomic: Reject colorop updates in async flips

etnaviv:
- Handle scheduler entity errors
- Reset core during PM

meson:
- Limit regmap range to available registers

msm:
- Handle scheduler errors

nouveau:
- Do not unmask hardware interrupts while unarmed
- Replace incorrect divisions
- Resolve Kconfig dependencies

stm:
- Add plane blend-mode property
- Select REGMAP_MMIO

verisilicon:
- Fix plane atomic-state handling

----------------------------------------------------------------
Armin Wolf (1):
      drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Dario Binacchi (1):
      drm/stm: ltdc: create blend mode property

Frédéric Mahé (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained

Icenowy Zheng (4):
      drm/verisilicon: disable the output before enabling it
      drm/verisilicon: nuke planes' atomic_enable hooks
      drm/verisilicon: check old state CRTC in plane atomic_disable
      drm/verisilicon: nuke planes' atomic_disable hooks

Jerome Brunet (1):
      drm/etnaviv: hold the core in reset while runtime suspended

Joey Lu (1):
      drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN

Luděk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Lyude Paul (2):
      Revert "drm/nouveau/intr: do not unmask hardware interrupts while unarmed"
      drm/nouveau: Update my email in MAINTAINERS

Melissa Wen (1):
      drm/atomic: reject colorop property changes in async flips

Pengpeng Hou (1):
      drm/stm: select REGMAP_MMIO

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Tvrtko Ursulin (3):
      drm/msm: Check drm_sched_entity_init() return value
      drm/etnaviv: Release context id on failure
      drm/etnaviv: Check drm_sched_entity_init() return value

Zinan Zhou (1):
      drm/meson: constrain the DW-HDMI regmap range

 MAINTAINERS                                      |  2 +-
 drivers/gpu/drm/drm_atomic_uapi.c                |  8 ++++
 drivers/gpu/drm/etnaviv/etnaviv_drv.c            | 26 ++++++++----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c            | 15 ++++---
 drivers/gpu/drm/meson/meson_dw_hdmi.c            |  4 +-
 drivers/gpu/drm/msm/msm_submitqueue.c            |  9 ++++-
 drivers/gpu/drm/nouveau/Kconfig                  |  2 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c          |  2 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c          |  1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c         |  5 +--
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c  | 10 +++++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c |  3 +-
 drivers/gpu/drm/stm/Kconfig                      |  1 +
 drivers/gpu/drm/stm/ltdc.c                       |  1 +
 drivers/gpu/drm/verisilicon/vs_bridge.c          |  8 ++++
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c    | 42 ++++++++------------
 drivers/gpu/drm/verisilicon/vs_primary_plane.c   | 50 ++++++++++--------------
 17 files changed, 110 insertions(+), 79 deletions(-)

-- 
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
