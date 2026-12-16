Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAB6606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=aCyC+4/1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F05C310E9A0;
	Thu, 17 Dec 2026 08:04:22 +0000 (UTC)
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F68910E19E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797429157; x=1797688357;
 bh=pGOGfINM18BhkpHoOXtsonm7g4luweINflzgd7Uc1+Q=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=aCyC+4/1FA98WIKtYlG5vz9y5UcGIrb/WcGWy48vhpPiMFw41W/lDsS/+fV3ITluU
 qJtqvChWzFUXUW9siPW6flkmqP5PzytRI8yIvlM7CbvXMISPIYV6BopgqOMBrTNiF+
 1s+iFCDwH5IOJvh8HIussh7VPVsQcLDCjpkqj0TfyFzAbk/m4GMRjgg9wxN8B/DOtb
 I1hq1a3EVMRrqghIqWd77NPQOvRo2KvR8zE88cVNftIyAZMrs9U74SQyISncbMh/fp
 Btiey7ImeYXwJT2HFQAK2YLx2MzgyvG53IZqwLINE7ayj3xQeXwd8fmPywXf486p5r
 q6rdXvDHf/EPA==
Date: Wed, 16 Dec 2026 13:52:33 +0000
To: Helge Deller <deller@gmx.de>
From: Minwoo Choi <binast.c@proton.me>
Cc: "linux-fbdev@vger.kernel.org" <linux-fbdev@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [PATCH] fbdev: pvr2fb: release PCI resources on probe failure and
 removal
Message-ID: <DByl854G0bOfR4z1nqU_BbLmzao-rxkNDQL7suyKhbQVLIbtzxzb-KBxzZfE69kVTRkt7W2N8AgtHWoGU8KmyC4jhtYoj8JjwbhysbDdvTY=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 1b911b646af9b053648029959a9fd6a27d9d891b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvr2fb enables the PCI device before requesting regions and initializing
the framebuffer. A failed region request leaves the device enabled, while
a failed framebuffer initialization leaves both the regions and device
enabled. The remove callback also leaves the device enabled.

Balance these resource acquisitions on each exit path.

An x86_64 QEMU KUnit test injected region-request and framebuffer-init
failures. The original probe skipped the expected PCI cleanup; both
failure paths are balanced with this change. Hardware removal was not
tested.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/video/fbdev/pvr2fb.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
index a6e7abca7a06f85e58863a2f3ef359a4c26a1ddd..2949022bb98e4fda404e1e158a5=
05f9f4eb162c9 100644
--- a/drivers/video/fbdev/pvr2fb.c
+++ b/drivers/video/fbdev/pvr2fb.c
@@ -961,6 +961,7 @@ static int pvr2fb_pci_probe(struct pci_dev *pdev,
 =09ret =3D pci_request_regions(pdev, "pvr2fb");
 =09if (ret) {
 =09=09printk(KERN_ERR "pvr2fb: PCI request regions failed\n");
+=09=09pci_disable_device(pdev);
 =09=09return ret;
 =09}
=20
@@ -975,7 +976,13 @@ static int pvr2fb_pci_probe(struct pci_dev *pdev,
=20
 =09fb_info->device=09=09=3D &pdev->dev;
=20
-=09return pvr2fb_common_init();
+=09ret =3D pvr2fb_common_init();
+=09if (ret) {
+=09=09pci_release_regions(pdev);
+=09=09pci_disable_device(pdev);
+=09}
+
+=09return ret;
 }
=20
 static void pvr2fb_pci_remove(struct pci_dev *pdev)
@@ -990,6 +997,7 @@ static void pvr2fb_pci_remove(struct pci_dev *pdev)
 =09}
=20
 =09pci_release_regions(pdev);
+=09pci_disable_device(pdev);
 }
=20
 static const struct pci_device_id pvr2fb_pci_tbl[] =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


