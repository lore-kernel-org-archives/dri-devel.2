Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B76F606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=11ItKKrl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A2E4112A81;
	Wed, 16 Dec 2026 16:04:06 +0000 (UTC)
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net
 [178.154.239.207])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD97010E9CA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:03:53 +0000 (UTC)
Received: from mail-nwsmtp-smtp-corp-main-68
 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
 by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 57B7C803C4;
 Wed, 16 Dec 2026 19:03:50 +0300 (MSK)
Received: from [127.0.1.1]
 by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id l3co0l8aLqM0-OmQgofMw;
 Wed, 16 Dec 2026 19:03:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1797437029;
 bh=kdaatLTa6xJO1gqdW9FsQbxjJpivC/QA5667EmR0vZc=;
 h=Cc:To:Message-Id:Date:Subject:From;
 b=11ItKKrlOQ7BommBcuLVJldTzLqU8xumEGe2RpkcTwgkobliSOj+Bdm1Rq8Wcbh4a
 ZCM0gMRJLm+TL9hj5i/HBbM/QMHjNEbTb4HsOahjhz9Tub3Zp7kfG+IrfeQGIJHEZ6
 wjq8B8a4f5NDKKsi1lcdEpkgu9ndxwLXe4vHBQGM=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68;
 dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH v5 0/4] Implement handoff for EFI earlycon
Date: Wed, 16 Dec 2026 19:03:12 +0300
Message-Id: <20261216-efi-earlycon-v5-0-f6be4b2914b0@yandex-team.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OS24CMQwG4KugrEmVOE54rHqPqos8DATBTJUMI
 0Zo7l4PLEBAu/Dil+3PvohKJVMV69lFFOpzzW3Dwc5nIu58syWZE2cBCpzWYCVtsiRfDkNsG2l
 1TBgIaZmM4JWfwu3zlfv6vuV6CnuK3WRME7tcu7YM13u9nub+oHstlcSVjxCVR6PC5+CbRGfZk
 T9+lJOY/B7uAmj1JAALq+Qc/0iW661g/hMMCxqcNwgW9SK+FfBRwCcBWQgYIAQH3hG+COM4/gK
 554JwhQEAAA==
X-Change-ID: 20261125-efi-earlycon-51cd4be4e8d3
To: Ard Biesheuvel <ardb@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Peter Jones <pjones@redhat.com>, 
 Helge Deller <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This small series aims at making EFI earlycon a better debugging
tool. Currently, when earlycon=efifb is requested, there are two
options. (1) By default, earlycon is unregistered as soon as real
console comes up, before devices init. Sometimes, "real" device is VT
with dummycon, resulting in no console output until framebuffer/drm
console takes over. (2) When keep_bootcon option is used, earlycon
never unregisters. This solves the issue of (1), but results in
display corruption when both EFI earlycon and framebuffer/drm drivers
write to the same aperture.

The approach here is to take the best from (1) and (2): EFI earlycon
unregisters exactly when the framebuffer/drm driver claims
aperture. This new behavior is gated with 'earlycon=efifb,handoff'
option, so the default case does not change.

Patch 1 aligns EFI earlycon framebuffer unmapping time with actual
console unregistration.

Patch 2 moves aperture acquisition in efifb and simplefb before
mapping the framebuffer.

Patch 3 moves resource size checks before aperture acquisition in
simpledrm.

Finally, patch 4 implements "handoff" option for efifb, and wires
conditional EFI earlycon unregistration to devm_aperture_acquire_for_platform_device(),
aperture_remove_conflicting_devices() and aperture_remove_conflicting_pci_devices().

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
Changes in v5:
- move aperture acquisition after clock/regulator/genpd init in
  simplefb (Sashiko)
- Link to v4: https://patch.msgid.link/20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru

Changes in v4:
- fix typos in Patch 3 commit message
- split the simpledrm change out of patch 2 into a separate patch
- Link to v3: https://patch.msgid.link/20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru

Changes in v3:
- make config EFI_EARLYCON select APERTURE_HELPERS
- rebase onto EFI tree
- Link to v2: https://patch.msgid.link/20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru

Changes in v2:
- do not set earlycon_console=NULL in efi_earlycon_exit()
- remove now unneeded READ_ONCE/WRITE_ONCE
- adjust Patch 1 description
- Link to v1: https://patch.msgid.link/20261125-efi-earlycon-v1-0-49ac2c0a430b@yandex-team.ru

---
Mikhail Rudenko (4):
      efi: earlycon: unmap framebuffer when the console is unregistered
      fbdev: acquire firmware framebuffer apertures before mapping
      drm/simpledrm: validate framebuffer size before acquiring aperture
      video: aperture: hand off EFI earlycon on aperture acquisition

 Documentation/admin-guide/kernel-parameters.txt |  5 ++-
 drivers/firmware/efi/Kconfig                    |  1 +
 drivers/firmware/efi/earlycon.c                 | 45 +++++++++++++++++++++----
 drivers/gpu/drm/sysfb/simpledrm.c               | 28 +++++++--------
 drivers/video/aperture.c                        | 13 ++++++-
 drivers/video/fbdev/efifb.c                     | 12 ++++---
 drivers/video/fbdev/simplefb.c                  | 22 ++++++------
 include/linux/efi.h                             |  7 ++++
 8 files changed, 96 insertions(+), 37 deletions(-)
---
base-commit: 3761befb80e3ddb736357aee306e09410a97faef
change-id: 20261125-efi-earlycon-51cd4be4e8d3

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

