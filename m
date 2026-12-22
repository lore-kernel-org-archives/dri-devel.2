Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54640606A337
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=PQzAYlpj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=myDazRKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B19C510F00C;
	Wed, 23 Dec 2026 08:45:29 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CF1710FCA9
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:31:57 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=PQzAYlpjprQ5hufunwWRyrf0TMu83IkaMn/FCYGKdn3NHWvTCPhALgDQPt6mgwEi7FSf77FLfqlIhiRgz48Gpt3Jb5VGFpykYX4QfqX3fSUAL5hOpycduC3FcMXFWfjkCEpjxOyxnyCzOXljJ709snTVwEnvk8lZWuUjpdfelSWTViZtwxkdmQEkHqvit8eOLzBOA0x68g7xY9y21DxDWRcI5nokj/d7M3QrLDCFEoXuZqDeM/oAwIhps4AzCRE4bZ3GP7GdY+NASqyNASdMevMEl+VGfs8gVwGj1DOABTtO6nx4kOIuOApMZgMXiqTreM+GjxZgA1GNkA3BxlPHzA==;
 s=purelymail3; d=kmn.io; v=1; bh=o4dVUpIp4IKRpKJzbWxGDLpQedsmOra/hzjamSgfd0I=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=myDazRKm0Zbm6kuxy5sEShMZsjher4Vq7GozjUnDgVzi2eeo0TuQ/7XXVBsNaMLO4MzXAs6aHhcOxlQIV+QPLT+5y+Mup5BoVp8dSk1Zs3cwXkq7f9TotHCtiYNC9QqEb5ogUAAbRjr2pA89gVDX+G/WWmuJc1SFtrl5n9qmpu2eR5kzOLCEGJPLGZZLimHMA4UA+ELVWwHWL4o5yyRU7HVcu1sDOhBogzmjG+TyFX2KaREIrLHvZSsraP8uYYp0gC03gyTGI2tsQmsVTXxuhnfIr0g69sRyy9SpXm5bNB+cdG67rZlQKtdQz47SRhzTBddgI82trxn8wmqNMno/Kg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=o4dVUpIp4IKRpKJzbWxGDLpQedsmOra/hzjamSgfd0I=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:20:39 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, Dan Carpenter <error27@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] drm/gma500: destroy the Poulsbo LVDS backlight I2C bus on
 unload
Date: Wed, 23 Dec 2026 06:20:18 +0900
Message-ID: <20261222212018.3011767-7-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212018.3011767-1-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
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

psb_intel_lvds_init() registers the "LVDSBLC_B" I2C adapter for the
backlight, but only its error path deletes it. After the module is
unloaded the adapter stays registered, with its owner and its bit-banging
callbacks in freed module memory. Just opening it through i2c-dev already
uses the freed module. After two load and unload cycles a Dell Inspiron
Mini 12 still lists both of them:

  i2c-16  intel drm LVDSBLC_B
  i2c-17  intel drm LVDSBLC_B

Delete the adapter when the LVDS connector is destroyed, as
cdv_intel_lvds_destroy() already does on Cedarview. Oak Trail shares
this callback; it has no backlight I2C bus, so dev_priv->lvds_i2c_bus
is NULL there. Clear the pointer once the bus is freed, also on the init
error path, so that it never points at a freed bus.

Fixes: 89c78134cc54 ("gma500: Add Poulsbo support")
Cc: stable@vger.kernel.org # v5.16+
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/psb_intel_lvds.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/gma500/psb_intel_lvds.c b/drivers/gpu/drm/gma5=
00/psb_intel_lvds.c
index cd882786d946..5822aabcce8d 100644
--- a/drivers/gpu/drm/gma500/psb_intel_lvds.c
+++ b/drivers/gpu/drm/gma500/psb_intel_lvds.c
@@ -517,9 +517,13 @@ static int psb_intel_lvds_get_modes(struct drm_connect=
or *connector)
=20
 void psb_intel_lvds_destroy(struct drm_connector *connector)
 {
+=09struct drm_psb_private *dev_priv =3D to_drm_psb_private(connector->dev)=
;
 =09struct gma_connector *gma_connector =3D to_gma_connector(connector);
 =09struct gma_i2c_chan *ddc_bus =3D to_gma_i2c_chan(connector->ddc);
=20
+=09/* Oak Trail shares this callback and has no backlight I2C bus */
+=09gma_i2c_destroy(dev_priv->lvds_i2c_bus);
+=09dev_priv->lvds_i2c_bus =3D NULL;
 =09gma_i2c_destroy(ddc_bus);
 =09drm_connector_cleanup(connector);
 =09kfree(gma_connector);
@@ -706,10 +710,7 @@ void psb_intel_lvds_init(struct drm_device *dev,
 =09=09=09=09      dev_priv->backlight_property,
 =09=09=09=09      BRIGHTNESS_MAX_LEVEL);
=20
-=09/*
-=09 * Set up I2C bus
-=09 * FIXME: distroy i2c_bus when exit
-=09 */
+=09/* Set up the backlight I2C bus, destroyed with the connector */
 =09lvds_priv->i2c_bus =3D gma_i2c_create(dev, GPIOB, "LVDSBLC_B");
 =09if (!lvds_priv->i2c_bus) {
 =09=09dev_printk(KERN_ERR,
@@ -794,6 +795,7 @@ void psb_intel_lvds_init(struct drm_device *dev,
=20
 err_unlock:
 =09mutex_unlock(&dev->mode_config.mutex);
+=09dev_priv->lvds_i2c_bus =3D NULL;
 =09gma_i2c_destroy(lvds_priv->i2c_bus);
 err_encoder_cleanup:
 =09drm_encoder_cleanup(encoder);
--=20
2.56.1

