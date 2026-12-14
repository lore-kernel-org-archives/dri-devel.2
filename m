Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2682B606A689
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ShAp9THh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85A5910F6B1;
	Mon, 14 Dec 2026 14:35:56 +0000 (UTC)
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net
 [178.154.239.207])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB11710F6A8
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:35:49 +0000 (UTC)
Received: from mail-nwsmtp-smtp-corp-main-68
 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
 by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id CF586806DF;
 Mon, 14 Dec 2026 17:35:46 +0300 (MSK)
Received: from [127.0.1.1]
 by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id hZYi4M1aca60-ZfgXnhwi;
 Mon, 14 Dec 2026 17:35:46 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1797258946;
 bh=iT7iYaafyE7elR/mUrkv2bMdfa5Hc1QPBRFWflOhwpw=;
 h=Cc:To:Message-Id:Date:Subject:From;
 b=ShAp9THhwsugl/RLPZoe6ujWE8R3e3vB6tF3YQUz4SE/NLxwqo0bymQ5nAqitth7f
 Xd9PmHgs9tx0ZegvbtaS7O7Suui6OD4cQiWMIJZ+fIFZlk1fehkLhZe3FjZ/jvaWH8
 rv/Z5xrG6mNHRofbn6g8zFvs0JIIc98Amh1Po4lM=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68;
 dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH v4 0/4] Implement handoff for EFI earlycon
Date: Mon, 14 Dec 2026 17:34:11 +0300
Message-Id: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OzQ7CIAwH8FdZOIuBAtN58j2MBwbVYXQzsC1bl
 r27MA8mfh16+Kftr51IQO8wkF02EY+9C66pY5CrjJhK12ekzsZMgEHOOSiKJ0dR++tompoqbqw
 sUeLWChJX7j62h4U7HJ85dOUFTZuMNFG50DZ+XO71PM39oHtOGZWFNmCYloKV+1HXFgfaor6tf
 UeS38NLAM7eBIhCYfM8/ogq1ldB/BNEFDjkWkhQkm/MhzDP8wNsqA8pQwEAAA==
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
tool. Currently, when earlycon=efifb us requested, there are two
options. (1) By default, earlycon is unregistered as soon as real
console comes up, before devices init. Sometimes, "real" device is VT
with dummycon, resulting in no console output untile framebuffer/drm
console takes over. (2) When keep_bootcon option is used, earlycon
never unregisters. This solves the issue of (1), but results in
display corruption when both EFI earlycon and framebuffer/drm drivers
write to the same aperture.

The approach here is to take the best from (1) and (2): EFI earlycon
unregisters exactly when the frambuffer/drm driver claims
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
 drivers/video/fbdev/simplefb.c                  | 11 +++---
 include/linux/efi.h                             |  7 ++++
 8 files changed, 90 insertions(+), 32 deletions(-)
---
base-commit: 3761befb80e3ddb736357aee306e09410a97faef
change-id: 20261125-efi-earlycon-51cd4be4e8d3

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

