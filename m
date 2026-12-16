Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71ED606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=P1J7VMLx;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=P1J7VMLx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16B9D112A87;
	Wed, 16 Dec 2026 16:04:15 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E65DF112A86
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:03:56 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 4CF771F797;
 Wed, 16 Dec 2026 16:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437018; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
 b=JxXWcqQTPkwm2qKGjT16Ef5lPhcHJh3+iCwJ+zn/t1Ze2v8W4vFZxgBwO9GF+XDJVkiu8S
 EFsqd5npd44LgDTqINog4Ob+edzbl8oxDlzhUSfm8JU15KmE0f4GXdM7hqPfmD94vDkSBu
 QejZRGbIAid2S0yibLjmzm6XXT/+Aug=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437018;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
 b=P1J7VMLxSULNLZ+1TIi68QLMISTJvZFgVZcSD1rkzxkFR5PCBEIcU3NdGXdiuPbzRHTEDT
 n8p8ahMDnfhLruBQ==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=JxXWcqQT;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=P1J7VMLx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437018; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
 b=JxXWcqQTPkwm2qKGjT16Ef5lPhcHJh3+iCwJ+zn/t1Ze2v8W4vFZxgBwO9GF+XDJVkiu8S
 EFsqd5npd44LgDTqINog4Ob+edzbl8oxDlzhUSfm8JU15KmE0f4GXdM7hqPfmD94vDkSBu
 QejZRGbIAid2S0yibLjmzm6XXT/+Aug=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437018;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
 b=P1J7VMLxSULNLZ+1TIi68QLMISTJvZFgVZcSD1rkzxkFR5PCBEIcU3NdGXdiuPbzRHTEDT
 n8p8ahMDnfhLruBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB7C813408;
 Wed, 16 Dec 2026 16:03:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RZC8LVm2ImutBgAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:37 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: airlied@redhat.com, jfalempe@redhat.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, airlied@gmail.com, simona@ffwll.ch,
 shiyongbang@huawei.com, tiantao6@hisilicon.com,
 kong.kongxinwei@hisilicon.com, kraxel@redhat.com, javierm@redhat.com,
 ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 0/8] drm/damage: Add framebuffer damage iterators
Date: Wed, 16 Dec 2026 16:53:41 +0100
Message-ID: <20261216160334.63561-1-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4CF771F797
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; MIME_TRACE(0.00)[0:+];
 FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
 RCPT_COUNT_TWELVE(0.00)[15];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 ARC_NA(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DKIM_TRACE(0.00)[suse.de:+]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_DN_SOME(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
 DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
 RCVD_VIA_SMTP_AUTH(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
X-Spam-Score: -12.01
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

User space supplies damage information in framebuffer coordinates, but
the current damage iterator processes them in plane coordinates. Add a
framebuffer damage iterator that returns the framebuffer coordinates.

A number of drivers update their hardware's video memory based on the
damage information. The hardware then handles the plane geometry. If
the damage iterator clipped against the plane, invisible parts of the
framebuffer are not updated. We currently fix this up by brute-force
copying, which prevents fast panning in hardware.

Convert most of the affected drivers to the new framebuffer damage
iterator. They now update their video memory from the given framebuffer
plus the full damage information. No more brute-force copying for
panning.

The series has been tested on each drivers' rsp. hardware. A number
of frambuffer-damage tests have been added to the existing unit tests
for damage helpers. All tests passed.

Thomas Zimmermann (8):
  drm/damage: Reorder drm_damage_helper.{c,h} source code
  drm/damage: Merge damage rectangles with drm_rect_enclose()
  drm/damage: Add framebuffer damage iterator
  drm/ast: Use framebuffer damage iterator
  drm/bochs: Use framebuffer damage iterator
  drm/cirrus-qemu: Use framebuffer damage iterator
  drm/hisilicon/hibmc: Use framebuffer damage iterator
  drm/mgag200: Use framebuffer damage iterator

 drivers/gpu/drm/ast/ast_cursor.c              |   3 +-
 drivers/gpu/drm/ast/ast_mode.c                |   6 +-
 drivers/gpu/drm/drm_damage_helper.c           | 204 +++++++++++-----
 drivers/gpu/drm/drm_rect.c                    |  17 ++
 .../gpu/drm/hisilicon/hibmc/hibmc_drm_de.c    |   7 +-
 drivers/gpu/drm/mgag200/mgag200_mode.c        |   7 +-
 .../gpu/drm/tests/drm_damage_helper_test.c    | 219 ++++++++++++++++++
 drivers/gpu/drm/tiny/bochs.c                  |   7 +-
 drivers/gpu/drm/tiny/cirrus-qemu.c            |   6 +-
 include/drm/drm_damage_helper.h               |  65 ++++--
 include/drm/drm_rect.h                        |   1 +
 11 files changed, 449 insertions(+), 93 deletions(-)

-- 
2.56.1

