Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A6A606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=Qd34aNZX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=a/Jkrilj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DE2910EF7D;
	Wed, 23 Dec 2026 08:45:34 +0000 (UTC)
Received: from sendmail-50.purelymail.com (sendmail-50.purelymail.com
 [167.104.49.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0F8310F082
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:32:30 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Qd34aNZX99qyxDV3Lfu/l/fuzU/wDtdAtCRkDizC6G5fgwhq0nLH4HLXxwXRP7yrg07RYYL1A/rikAFfayJ9OM5M7zpQ0dq0DP3lQwyILUZHpD0eRuyRCYKhsHwBCxuu4YCBrTEvNW4I8IUqgO/djPuDDzdDym/xi7dxAz2CM7FpvH9psPsa/l9v1ntKPjK1hZw1ASiMs0uQnWbohfEagJLs6WciacF2/8mTqP+gGrvOEO8xg+keBdQnmQh/cXOUtXCMb7zhF7maI/Vmct64M0CqcMYayaVn3v/SK3SYT2dE4+ANDzP2Nut+IAE2U0t8R0iiyMTVFNYs2IyQR8UMAA==;
 s=purelymail3; d=kmn.io; v=1; bh=X79ZDJtfqjUk/YmQEfXo56IayHXkU8rtgwihfAbvc7k=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=a/JkriljL4GKunuizITyO6KXR/rV/cpCbaldbeqtPMfAI2JV26jjCiL6PgwmYdbgEGm2sj9eRlU34teC3K9Agrg9ELFYIXvEnihK7BonTVm2aLEd2LTqUl3l8fgWeDzUVlKIsocyvDM4vdDHPeA8ioqIZpnnl17Hkfy3S2METFZK8MIyo3xbEgMOlKnFq6xmBmsM+SWfAGkYLA7M4EgICWw0r1ep/vb9m7+PQs3Nr35A9Wd7oSD1H0Z5kLdutMuHhF56x5U/5PGEBGj7V1Eo9SXpxmsZlnyyBPZW6Sf6QEub4/0f3wjCNvU7JVJ2CQJmOS8MlSIouhvpCvkW4aYYOg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=X79ZDJtfqjUk/YmQEfXo56IayHXkU8rtgwihfAbvc7k=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 914503041; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:21:11 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/gma500: bound the Oak Trail suspend and resume waits
Date: Wed, 23 Dec 2026 06:21:00 +0900
Message-ID: <20261222212100.3012608-3-alex@kmn.io>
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

The display power island and the panel power sequencer are polled with
no limit on the way into and out of suspend. If the hardware never
reports the requested state, the machine hangs there forever.

Give up after 100 ms for the island and 5 s for the panel, log the
status and go on. The 5 s are what i915 uses for LVDS panel power on,
the 100 ms are an arbitrary limit. Neither was reached in six suspend
cycles on a Fujitsu STYLISTIC Q550.

Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/oaktrail_device.c | 76 +++++++++++++-----------
 1 file changed, 40 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_device.c b/drivers/gpu/drm/gma=
500/oaktrail_device.c
index 5e224a23c736..50caa28a18cc 100644
--- a/drivers/gpu/drm/gma500/oaktrail_device.c
+++ b/drivers/gpu/drm/gma500/oaktrail_device.c
@@ -7,6 +7,7 @@
=20
 #include <linux/delay.h>
 #include <linux/dmi.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
=20
 #include <drm/drm.h>
@@ -112,6 +113,18 @@ static int oaktrail_backlight_init(struct drm_device *=
dev)
  *=09for power management
  */
=20
+/* Wait for the panel power sequencer to clear the given status bits */
+static void oaktrail_wait_panel(struct drm_device *dev, u32 bits)
+{
+=09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
+=09u32 pp_stat;
+
+=09if (read_poll_timeout(PSB_RVDC32, pp_stat, !(pp_stat & bits), 1000,
+=09=09=09      5 * USEC_PER_SEC, false, PP_STATUS))
+=09=09drm_err(dev, "panel power sequencer timed out, status 0x%08x\n",
+=09=09=09pp_stat);
+}
+
 /**
  *=09oaktrail_save_display_registers=09-=09save registers lost on suspend
  *=09@dev: our DRM device
@@ -125,7 +138,6 @@ static int oaktrail_save_display_registers(struct drm_d=
evice *dev)
 =09struct psb_save_area *regs =3D &dev_priv->regs;
 =09struct psb_pipe *p =3D &regs->pipe[0];
 =09int i;
-=09u32 pp_stat;
=20
 =09/* Display arbitration control + watermarks */
 =09regs->psb.saveDSPARB =3D PSB_RVDC32(DSPARB);
@@ -204,9 +216,7 @@ static int oaktrail_save_display_registers(struct drm_d=
evice *dev)
 =09=09/* Shut down the panel */
 =09=09PSB_WVDC32(0, PP_CONTROL);
=20
-=09=09do {
-=09=09=09pp_stat =3D PSB_RVDC32(PP_STATUS);
-=09=09} while (pp_stat & 0x80000000);
+=09=09oaktrail_wait_panel(dev, PP_ON);
=20
 =09=09/* Turn off the plane */
 =09=09PSB_WVDC32(0x58000000, DSPACNTR);
@@ -238,7 +248,6 @@ static int oaktrail_restore_display_registers(struct dr=
m_device *dev)
 =09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
 =09struct psb_save_area *regs =3D &dev_priv->regs;
 =09struct psb_pipe *p =3D &regs->pipe[0];
-=09u32 pp_stat;
 =09int i;
=20
 =09/* Display arbitration + watermarks */
@@ -314,14 +323,10 @@ static int oaktrail_restore_display_registers(struct =
drm_device *dev)
 =09}
=20
 =09/* Wait for cycle delay */
-=09do {
-=09=09pp_stat =3D PSB_RVDC32(PP_STATUS);
-=09} while (pp_stat & 0x08000000);
+=09oaktrail_wait_panel(dev, PP_CYCLE_DELAY_ACTIVE);
=20
 =09/* Wait for panel power up */
-=09do {
-=09=09pp_stat =3D PSB_RVDC32(PP_STATUS);
-=09} while (pp_stat & 0x10000000);
+=09oaktrail_wait_panel(dev, PP_SEQUENCE_ON);
=20
 =09/* Restore HW overlay */
 =09PSB_WVDC32(regs->psb.saveOV_OVADD, OV_OVADD);
@@ -365,6 +370,23 @@ static void oaktrail_init_pm(struct drm_device *dev)
 =09=09=09 "no power island port, display island stays on\n");
 }
=20
+static int oaktrail_wait_display_island(struct drm_device *dev, u32 state)
+{
+=09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
+=09u32 pwr_sts;
+=09int ret;
+
+=09ret =3D read_poll_timeout(inl, pwr_sts,
+=09=09=09=09(pwr_sts & PSB_PWRGT_DISPLAY_MASK) =3D=3D state, 10,
+=09=09=09=09100 * USEC_PER_MSEC, false,
+=09=09=09=09dev_priv->ospm_base + PSB_PM_SSS);
+=09if (ret)
+=09=09drm_err(dev, "display power island timed out, status 0x%08x\n",
+=09=09=09pwr_sts);
+
+=09return ret;
+}
+
 /**
  *=09oaktrail_power_down=09-=09power down the display island
  *=09@dev: our DRM device
@@ -374,23 +396,13 @@ static void oaktrail_init_pm(struct drm_device *dev)
 static int oaktrail_power_down(struct drm_device *dev)
 {
 =09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
-=09u32 pwr_mask ;
-=09u32 pwr_sts;
=20
 =09if (!dev_priv->ospm_base)
 =09=09return 0;
=20
-=09pwr_mask =3D PSB_PWRGT_DISPLAY_MASK;
-=09outl(pwr_mask, dev_priv->ospm_base + PSB_PM_SSC);
+=09outl(PSB_PWRGT_DISPLAY_MASK, dev_priv->ospm_base + PSB_PM_SSC);
=20
-=09while (true) {
-=09=09pwr_sts =3D inl(dev_priv->ospm_base + PSB_PM_SSS);
-=09=09if ((pwr_sts & pwr_mask) =3D=3D pwr_mask)
-=09=09=09break;
-=09=09else
-=09=09=09udelay(10);
-=09}
-=09return 0;
+=09return oaktrail_wait_display_island(dev, PSB_PWRGT_DISPLAY_MASK);
 }
=20
 /*
@@ -401,24 +413,16 @@ static int oaktrail_power_down(struct drm_device *dev=
)
 static int oaktrail_power_up(struct drm_device *dev)
 {
 =09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
-=09u32 pwr_mask =3D PSB_PWRGT_DISPLAY_MASK;
-=09u32 pwr_sts, pwr_cnt;
+=09u32 pwr_cnt;
=20
 =09if (!dev_priv->ospm_base)
 =09=09return 0;
=20
 =09pwr_cnt =3D inl(dev_priv->ospm_base + PSB_PM_SSC);
-=09pwr_cnt &=3D ~pwr_mask;
-=09outl(pwr_cnt, (dev_priv->ospm_base + PSB_PM_SSC));
-
-=09while (true) {
-=09=09pwr_sts =3D inl(dev_priv->ospm_base + PSB_PM_SSS);
-=09=09if ((pwr_sts & pwr_mask) =3D=3D 0)
-=09=09=09break;
-=09=09else
-=09=09=09udelay(10);
-=09}
-=09return 0;
+=09pwr_cnt &=3D ~PSB_PWRGT_DISPLAY_MASK;
+=09outl(pwr_cnt, dev_priv->ospm_base + PSB_PM_SSC);
+
+=09return oaktrail_wait_display_island(dev, 0);
 }
=20
 /* Oaktrail */
--=20
2.56.1

