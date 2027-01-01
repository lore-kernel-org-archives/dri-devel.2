Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C3D606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=O4G8ZUzy;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j35Ktc0A;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=O4G8ZUzy;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j35Ktc0A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0421110E552;
	Fri,  1 Jan 2027 14:05:15 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FD9010E0E2;
 Fri,  1 Jan 2027 14:05:03 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 8DEC61F74B;
 Fri,  1 Jan 2027 14:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1798812301; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=fCcMNe6GBJFyR81sxMmHciXYzpPw8y8XoQ+KjQCedyg=;
 b=O4G8ZUzy65iuxY+rdlFH4YLcNAwTrpWvZGFhtgh1+4AEB9xTWwgLmRmu0yWNzQcRewgCrO
 hdFhGDGokh7pklAC3cVy7fKmsKIhs/eCkdxN0l6Z9MPF2FaI5CFaPdUWz8MYe4D90TMzOu
 rLkefVwg4Txzpf+KKbrUK9gNTfOU80U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1798812301;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=fCcMNe6GBJFyR81sxMmHciXYzpPw8y8XoQ+KjQCedyg=;
 b=j35Ktc0AGsUxfzunqrGFPbaCbt6yZ5gweqOrNp4HZeSVcwjgt8HklithX+Xwi04FrfReUU
 T3IwaqhpLNMgr+AA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=O4G8ZUzy;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=j35Ktc0A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1798812301; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=fCcMNe6GBJFyR81sxMmHciXYzpPw8y8XoQ+KjQCedyg=;
 b=O4G8ZUzy65iuxY+rdlFH4YLcNAwTrpWvZGFhtgh1+4AEB9xTWwgLmRmu0yWNzQcRewgCrO
 hdFhGDGokh7pklAC3cVy7fKmsKIhs/eCkdxN0l6Z9MPF2FaI5CFaPdUWz8MYe4D90TMzOu
 rLkefVwg4Txzpf+KKbrUK9gNTfOU80U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1798812301;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=fCcMNe6GBJFyR81sxMmHciXYzpPw8y8XoQ+KjQCedyg=;
 b=j35Ktc0AGsUxfzunqrGFPbaCbt6yZ5gweqOrNp4HZeSVcwjgt8HklithX+Xwi04FrfReUU
 T3IwaqhpLNMgr+AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 09BF0134A7;
 Fri,  1 Jan 2027 14:05:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id +zLtN4yyN2uVUwAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Fri, 01 Jan 2027 14:05:01 +0000
Date: Fri, 1 Jan 2027 15:04:59 +0100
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
Message-ID: <20270101140459.GA13251@linux.fritz.box>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 MIME_GOOD(-0.10)[text/plain]; MX_GOOD(-0.01)[];
 FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_TO(0.00)[gmail.com,ffwll.ch];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 ARC_NA(0.00)[]; RCPT_COUNT_TWELVE(0.00)[16];
 MIME_TRACE(0.00)[0:+]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_TLS_ALL(0.00)[]; DKIM_TRACE(0.00)[suse.de:+];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MISSING_XM_UA(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim, imap1.dmz-prg2.suse.org:helo,
 imap1.dmz-prg2.suse.org:rdns, suse.com:url]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 8DEC61F74B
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima,

a Happy New Year to both of you. This is the first pull request from
drm-misc-fixes in 2027. It has the usual set of small driver fixes.

Best regards
Thomas

drm-misc-fixes-2027-01-01:
Short summary of fixes pull:

bridge:
- dw-mipi-dsi: Fix disabling
- inno-hdmi: Fix SYNC polarity; Fix hotplug reporting; No OF node for
  DDC adapter
- lt9611: Fix sleeping
- tda998x: Fix CEC calibration

ethosu:
- Add read fence for input buffers
- Fix NPU ID checks

imx:
- dc: Fix interrupt regmap locking; Disable invisible planes

nouveau:
- Revert GPU-quiescence fix
The following changes since commit a937be36652714990f2cef7c31e5e321345414a8:

  accel/amdxdna: Fix GEM lookup use-after-free in aie2_config_cu() (2026-12-22 08:43:38 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-fixes-2027-01-01

for you to fetch changes up to 4d4037e1b5ea09666552b2c8f4ee79b312c021d1:

  Revert "nouveau: pci: quiesce GPU on shutdown" (2026-12-31 21:46:47 +0100)

----------------------------------------------------------------
Short summary of fixes pull:

bridge:
- dw-mipi-dsi: Fix disabling
- inno-hdmi: Fix SYNC polarity; Fix hotplug reporting; No OF node for
  DDC adapter
- lt9611: Fix sleeping
- tda998x: Fix CEC calibration

ethosu:
- Add read fence for input buffers
- Fix NPU ID checks

imx:
- dc: Fix interrupt regmap locking; Disable invisible planes

nouveau:
- Revert GPU-quiescence fix

----------------------------------------------------------------
Icenowy Zheng (1):
      drm/bridge: dw-mipi-dsi: fix cmd mode transition when disabling

Liu Ying (1):
      drm/imx: dc-plane: Disable plane when it is invisible

Marek Szyprowski (1):
      drm/bridge: lt9611: Don't override ADDR strap when strapped low

Marek Vasut (1):
      Revert "nouveau: pci: quiesce GPU on shutdown"

Michal Wilczynski (3):
      drm/bridge: inno-hdmi: fix swapped HSYNC and VSYNC polarity
      drm/bridge: inno-hdmi: Report hotplug through drm_bridge_hpd_notify()
      drm/bridge: inno-hdmi: Don't give the DDC adapter an OF node

Nguyen Cong Thanh (1):
      accel: ethosu: Read the NPU ID before configuring AXI

Nhat Tran (1):
      drm/bridge: tda998x: Fix CEC calibration with lazy IRQ disable

ShanShanZhang (1):
      drm/imx/dc: use raw spinlock for interrupt regmap

Suyuan Wang (1):
      accel: ethosu: Add read fences for input buffers

 drivers/accel/ethosu/ethosu_drv.c             | 13 ++++++-
 drivers/accel/ethosu/ethosu_job.c             |  8 +++-
 drivers/gpu/drm/bridge/inno-hdmi.c            | 24 +++++++-----
 drivers/gpu/drm/bridge/lontium-lt9611.c       | 24 ++++++++++--
 drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.c | 23 ++++++++----
 drivers/gpu/drm/bridge/tda998x_drv.c          | 14 ++++++-
 drivers/gpu/drm/imx/dc/dc-ic.c                |  1 +
 drivers/gpu/drm/imx/dc/dc-plane.c             | 54 ++++++++++++++++-----------
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 32 ----------------
 9 files changed, 113 insertions(+), 80 deletions(-)

-- 
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
