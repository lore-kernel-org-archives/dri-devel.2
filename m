Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDFC606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=cqUVqoCi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Jphm4c8A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52BD510F098;
	Wed, 23 Dec 2026 08:44:23 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4B6B10E613
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:32:28 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=cqUVqoCiy2myadS4J7+KtCxPYkvWerQrXXNsYIbOAAfAhGIVsZHJ2SFlbnyc0GSEJ3/txNnyWXx0CCTFXwbt6et5KzH8YDV1c6wbVTTefTT8fGjGJjA0NbjNSfC+VvZ4twHqoxfPqL2iivbYb4JzNKOntYevzEJ3EE5iffcKhtOm5v51doDt8TSKiGZ5SFwf4IegqVv3b4c1VAV17q6gl5tNfsMkf142KbUgh5pSetlXqwmUgXDhLdaTKpzKovVtiM9c36NKE8neimkAQ8rnkJzqHZX1jXv+1tREgcyReSp1DhJlxd0obIhrljErpl0QFlM7qCuJv+U19Q9sW+9YEw==;
 s=purelymail3; d=kmn.io; v=1; bh=RJeJlYBe63pwLMVIJ2180AOawWZ5hKEybDqx0BLN7LQ=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=Jphm4c8AthqpUnnaeRFeES2tHr38P7+hvOQ8LlC6ugyPZK19WOiX/4c1SpLlwVU1l6jSe4U/MGjvzBY9jAcxg0+jBAJrHt69s8xQvEvUaHir+njkDjTPzP6wYPNONhK6hMjMW48Ee35Tz6A7bTufG3jpOFVNUhsXrb9oWoqB7UyO6jHb9xFC7y/uOV3MpB53MgvdLhkiHHWZI+q3hK9sLUN8YHFaR15dOSbojhesMARU3OciniMRU5N4KScX/hA7IavjpoUhOCePSleBCPFGzrcokzF0ihneuFXylZoGqfzsfEbBxasG2zRmrPTjUm2beaXXdw7YxqkLr3zG/10hbQ==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=RJeJlYBe63pwLMVIJ2180AOawWZ5hKEybDqx0BLN7LQ=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 914503041; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:21:08 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/gma500: read the display power island port on Oak
 Trail
Date: Wed, 23 Dec 2026 06:20:59 +0900
Message-ID: <20261222212100.3012608-2-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212100.3012608-1-alex@kmn.io>
References: <20261222212100.3012608-1-alex@kmn.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

oaktrail_power_down() and oaktrail_power_up() switch the display power
island through I/O ports relative to dev_priv->ospm_base. Only
cdv_init_pm() ever sets that base, so on Oak Trail it is 0: suspend
writes to port 0x20, the interrupt controller, and then polls port 0x30
forever for bits that never get set. The machine hangs there: a Fujitsu
STYLISTIC Q550 does not come back from its first suspend to RAM. With
the poll bounded and the base still 0 the board does resume, but the
write still goes to the interrupt controller, the island is never
switched and every suspend logs:

  [drm] *ERROR* display power island timed out, status 0x01010101

Read the base from the PUnit at load, as Cedarview does, but with
message opcode 0xD0, as mid_get_fuse_settings() does. Leave the island
alone if there is no port.

Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Cc: stable@vger.kernel.org # v5.16+
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/oaktrail_device.c | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/gma500/oaktrail_device.c b/drivers/gpu/drm/gma=
500/oaktrail_device.c
index 2531959d3d77..5e224a23c736 100644
--- a/drivers/gpu/drm/gma500/oaktrail_device.c
+++ b/drivers/gpu/drm/gma500/oaktrail_device.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
=20
 #include <drm/drm.h>
+#include <drm/drm_print.h>
=20
 #include "intel_bios.h"
 #include "mid_bios.h"
@@ -341,6 +342,29 @@ static int oaktrail_restore_display_registers(struct d=
rm_device *dev)
 =09return 0;
 }
=20
+static void oaktrail_init_pm(struct drm_device *dev)
+{
+=09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
+=09int domain =3D pci_domain_nr(to_pci_dev(dev->dev)->bus);
+=09struct pci_dev *pci_root =3D pci_get_domain_bus_and_slot(domain, 0, 0);
+=09u32 val =3D 0;
+
+=09/* The firmware sets the I/O port base of the display power island */
+=09if (pci_root) {
+=09=09pci_write_config_dword(pci_root, 0xD0,
+=09=09=09=09       0xD0000000 | PSB_PUNIT_PORT << 16 |
+=09=09=09=09=09       PSB_OSPMBA << 8);
+=09=09pci_read_config_dword(pci_root, 0xD4, &val);
+=09=09pci_dev_put(pci_root);
+=09}
+
+=09/* All ones is a failed read */
+=09dev_priv->ospm_base =3D val =3D=3D U32_MAX ? 0 : val & 0xffff;
+=09if (!dev_priv->ospm_base)
+=09=09drm_warn(dev,
+=09=09=09 "no power island port, display island stays on\n");
+}
+
 /**
  *=09oaktrail_power_down=09-=09power down the display island
  *=09@dev: our DRM device
@@ -353,6 +377,9 @@ static int oaktrail_power_down(struct drm_device *dev)
 =09u32 pwr_mask ;
 =09u32 pwr_sts;
=20
+=09if (!dev_priv->ospm_base)
+=09=09return 0;
+
 =09pwr_mask =3D PSB_PWRGT_DISPLAY_MASK;
 =09outl(pwr_mask, dev_priv->ospm_base + PSB_PM_SSC);
=20
@@ -377,6 +404,9 @@ static int oaktrail_power_up(struct drm_device *dev)
 =09u32 pwr_mask =3D PSB_PWRGT_DISPLAY_MASK;
 =09u32 pwr_sts, pwr_cnt;
=20
+=09if (!dev_priv->ospm_base)
+=09=09return 0;
+
 =09pwr_cnt =3D inl(dev_priv->ospm_base + PSB_PM_SSC);
 =09pwr_cnt &=3D ~pwr_mask;
 =09outl(pwr_cnt, (dev_priv->ospm_base + PSB_PM_SSC));
@@ -498,6 +528,7 @@ const struct psb_ops oaktrail_chip_ops =3D {
 =09.restore_regs =3D oaktrail_restore_display_registers,
 =09.save_crtc =3D gma_crtc_save,
 =09.restore_crtc =3D gma_crtc_restore,
+=09.init_pm =3D oaktrail_init_pm,
 =09.power_down =3D oaktrail_power_down,
 =09.power_up =3D oaktrail_power_up,
=20
--=20
2.56.1

