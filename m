Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41507606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KwyTLcnz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wShMZHo3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b35arpdU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+zs8q84U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F23410E5EC;
	Thu, 17 Dec 2026 12:18:59 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91D6610E5EC;
 Thu, 17 Dec 2026 12:18:48 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id E33DD1F38C;
 Thu, 17 Dec 2026 12:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797509927; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=mKRigh/mP/QPWpLHZvH03jQwGY+1SWd6nVz5QEy7Zc8=;
 b=KwyTLcnzWAspQCaVLJ4HRsyO+GDAKWeKw4ztwfz6uBXTsB42se/qaq2yJmkGveYdOTrPcK
 6xa8Un+w5WGBH7Lute+Wmu4tHdDeliZhSv0mBZGrna1bWBxjM08PrgLOZkxu/bIjuRuAj1
 k5n0l5esIHmMOH8HxlkBMUNbP+zqlik=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797509927;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=mKRigh/mP/QPWpLHZvH03jQwGY+1SWd6nVz5QEy7Zc8=;
 b=wShMZHo3/ir/SPNvVsBD4dPeOTC5CSeT9FRIjgkMuORGveOM2FnxHzBaqBDeFXg/SXif8b
 sE013Tsbh+xAy7BA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=b35arpdU;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+zs8q84U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797509926; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=mKRigh/mP/QPWpLHZvH03jQwGY+1SWd6nVz5QEy7Zc8=;
 b=b35arpdU19Vg/nP6Ys3XMB0KldmGIeb+uPai2hc9ydYsx8cQOC2Fl9lSha/RtUzXLTCKJ1
 JL/3OV9D8McN6apVLJksycRp5mCoKo8aTTNA0c5mrkLWBomnfp2CA2Os54W0UBLi55gSdh
 pRbIebDvu6qsTkLfhSW4GCoArlqAhk4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797509926;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=mKRigh/mP/QPWpLHZvH03jQwGY+1SWd6nVz5QEy7Zc8=;
 b=+zs8q84UcpxpO1SWSMFetxqy3t4vk8zs/OAQqCRRQBaXTPecRB0XafUYz6eYmHnsVAsoI5
 kuf1CI4eN6Qc40BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 69B4F1348F;
 Thu, 17 Dec 2026 12:18:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id YdgLFibTI2suFQAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Thu, 17 Dec 2026 12:18:46 +0000
Date: Thu, 17 Dec 2026 13:18:45 +0100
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
Message-ID: <20261217121845.GA375811@linux.fritz.box>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E33DD1F38C
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; FREEMAIL_TO(0.00)[gmail.com,ffwll.ch];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 ARC_NA(0.00)[]; RCPT_COUNT_TWELVE(0.00)[16];
 MIME_TRACE(0.00)[0:+]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 RCVD_TLS_ALL(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,gitlab.freedesktop.org:url,suse.de:dkim];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.51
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

here's the drm-misc-fixes update for this week.

Best regards
Thomas


drm-misc-fixes-2026-12-17:
Short summary of fixes pull:

bridge:
- ite-it66121: Fix probe regression

core:
- edid: Fix polarity of VESA DMT mode
- vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

qaic:
- Hold dma-resv lock when mapping imported buffers

vkms:
- Avoid overflow in format block-size calculation
The following changes since commit 38dd616ae9bc2994e75329bd2401c298f8c51257:

  drm/etnaviv: hold the core in reset while runtime suspended (2026-12-10 22:45:47 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-fixes-2026-12-17

for you to fetch changes up to d5e920f93daaafb80aa52a2b915e7c722705de71:

  drm/vkms: widen the packed pixel offset to size_t (2026-12-17 09:24:27 +0100)

----------------------------------------------------------------
Short summary of fixes pull:

bridge:
- ite-it66121: Fix probe regression

core:
- edid: Fix polarity of VESA DMT mode
- vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

qaic:
- Hold dma-resv lock when mapping imported buffers

vkms:
- Avoid overflow in format block-size calculation

----------------------------------------------------------------
Haoran Wang (1):
      accel/qaic: hold dma_resv lock when mapping imported buffers

Jernej Skrabec (1):
      drm/edid: Fix sync polarity of DMT 1920x1080@60Hz

Luca Ceresoli (1):
      drm/bridge: ite-it66121: fix silent probe regression due to reset timing

Oarora Etimis (1):
      drm/vkms: widen the packed pixel offset to size_t

Prike Liang (1):
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

 drivers/accel/qaic/qaic_data.c       |  4 ++--
 drivers/gpu/drm/bridge/ite-it66121.c |  2 ++
 drivers/gpu/drm/drm_edid.c           |  2 +-
 drivers/gpu/drm/drm_vblank.c         | 16 +++++++++++++---
 drivers/gpu/drm/vkms/vkms_formats.c  | 11 ++++++-----
 5 files changed, 24 insertions(+), 11 deletions(-)

-- 
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
