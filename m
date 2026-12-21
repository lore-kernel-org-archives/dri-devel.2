Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E1A606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBpeOBcx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B7FD10E56E;
	Mon, 21 Dec 2026 08:11:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B79FD10EDB3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:11:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95BF342AC6;
 Mon, 21 Dec 2026 08:11:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797840677;
 b=GO2lAfQSF0NYWFl4rzjDTgQpW9CoLL3ghfisUcT/7UDoGKSXixW3U4/qxBMNvosGTmtj
 Ln8pH/1Rnw2U24zh8kq7da12RPcK2QAAwEM1r8cnauhGF7SSENyVoElFncnTVS36wxlKm
 y/rvsQlG37k2z/Nj6DYXiSHRAg4nygrAQtYWr0bWm4XvwYFnM8xvlMVONewO3nDHT3UnD
 YU4sSkMwUlBfzabI+ta/M3fpGkmLb1/+kBAXZhgLsdWTNGEaukD8NAwWBnI7xXZLGDs+l
 l5odOk5ny1HWWdz8Iir1FPHkxx+5gmjhYvIxmZjnYsAuggoMzRf5WjumW1cscifiYbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797840677;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+9YV+aCe9nONbCTpPOWo/9ke2zdwp9hyp1WUPiRD02s=;
 b=m6KEGmFSiqM4PMgstNegnagrVt4iGHmfUPCOy1Vp0iZx8rdxJqkx0RgnPc5ujVzuOTvu
 bKkkMftE8HZnOKdbZKRoz2wtucJaEgXDeGCzK78kSbazMLfU4Kuzt3vFw8gauqAdl7Orm
 yy5kAnC2x0R0h7He7IrsP0RjQmnR/nRkfGXdFmyqHztGLOSlB5gpFcZX73IRnz0uqdhCu
 sZ6ps2WZVbiAe4Lf9rq+8muZF7gbTPQakq0RmlerL8+ZU2ZJZxqbPeBnDKxOtQnc+rAIl
 JmqrTc8AbPlFdwxpGGuoDggiFYoIH4DALEf9FLiLahpoehUjq08yYxhWWm5mohaNHlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0CA2B1F000D9;
 Mon, 21 Dec 2026 08:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797840677;
 bh=+9YV+aCe9nONbCTpPOWo/9ke2zdwp9hyp1WUPiRD02s=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=kBpeOBcxDRE+rDfms5IplwOrqiRHW6U9rurG1yFvVQ9E8SMZHJGP6Go6AZVYBz7QG
 fW1t/5jDVbcE2etWBUXfP9GFlE/MsuV1xajWcEonz/nNQOfpprg2qwH1R9duuk4gVe
 xaiHUJx3c6o7CLsJ0f5+9WL+aEPfs8vtcZn9TIeqY014yPz6vntmd+7jw2e+46VAZn
 gQic/EwXf/w6Q5YLKE/oRIzKFwTn1rgqdUmI3ge/lo6VLM9uYEvJaYPN0Cve4Qo2S1
 UV1HXx5fp+XO+qHbNtQv+zHboXe6ZQVG2u6/0k+kE0cM3dzIHcVosUB6EcCvhhxmqz
 FhK1fpB24OQyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 965B956065;
 Mon, 21 Dec 2026 08:11:16 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:11:00 +0000
Subject: [PATCH] drm/bridge: analogix-anx78xx: Use the device's own client
 for its page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-anx78xx-own-client-v1-1-a72f151435a3@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOyw7CIBBFf6Vh7UT6iCX+iukCcCpjzGAAFdPw7
 4LG5bm5r01EDIRRHLtNBHxSJM8V+l0nrNN8QaBzZTHI4dAPvQIzgeY8q5zBvxjsjZATjJOZpRx
 HVHYVNXsPuFL+9p6WH8eHuaJNraw5jI4IJmi2rkkN94w5wX+pmRzF5MO7vSulfACoHIQSrQAAA
 A==
X-Change-ID: 20261218-b4-anx78xx-own-client-34b70033e8cf
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840676; l=2819;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=JE6+rk0z203z1OimpZAzcsiGrDRg3ULDS2Ji8Xphhb0=;
 b=q66BXkHnCb6X0lB9DU5wpNAu4mdibSCom0fcxZ0wFVfBq6GLeW8t92x1wbnL0nb/0QIovW551
 OAz0xx4+pTFCOsEAwcx3SiTOEXR03BnqtPM9oY9RSRQDtkS9gIt/LXm
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Content-Transfer-Encoding: 7bit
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
Reply-To: emcp@enser.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Erik Peterson <emcp@enser.io>

The driver creates a dummy I2C client for each of the chip's five
register pages, including the page the device itself is bound at. That
address is already in use, so probe fails:

  i2c i2c-6: Failed to register i2c client dummy at 0x39 (-16)
  [drm:anx78xx_i2c_probe [analogix_anx78xx]] *ERROR* Failed to reserve I2C bus 72: -16

Use the device's own client for that page instead of a dummy one.
unregister_i2c_dummy_clients() already skips the NULL entry.

Tested on an Amazon Fire HD 7 (2014) with an ANX7818 at 0x39 (TX_P2):
the driver now probes.

Prepared with help from an AI coding assistant.

Fixes: 0647e7dd3f7a ("drm/bridge: Add Analogix anx78xx support")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested. Output
to a display was not tested either.
---
 drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c | 26 +++++++++++++---------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c b/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c
index 94f07a2317e1..f3d3b0cdb250 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c
@@ -1235,19 +1235,23 @@ static int anx78xx_i2c_probe(struct i2c_client *client)
 	/* Map slave addresses of ANX7814 */
 	i2c_addresses = device_get_match_data(&client->dev);
 	for (i = 0; i < I2C_NUM_ADDRESSES; i++) {
-		struct i2c_client *i2c_dummy;
-
-		i2c_dummy = i2c_new_dummy_device(client->adapter,
-						 i2c_addresses[i] >> 1);
-		if (IS_ERR(i2c_dummy)) {
-			err = PTR_ERR(i2c_dummy);
-			DRM_ERROR("Failed to reserve I2C bus %02x: %d\n",
-				  i2c_addresses[i], err);
-			goto err_unregister_i2c;
+		struct i2c_client *i2c = client;
+
+		/* The device's own address needs no dummy client */
+		if (i2c_addresses[i] >> 1 != client->addr) {
+			i2c = i2c_new_dummy_device(client->adapter,
+						   i2c_addresses[i] >> 1);
+			if (IS_ERR(i2c)) {
+				err = PTR_ERR(i2c);
+				DRM_ERROR("Failed to reserve I2C bus %02x: %d\n",
+					  i2c_addresses[i], err);
+				goto err_unregister_i2c;
+			}
+
+			anx78xx->i2c_dummy[i] = i2c;
 		}
 
-		anx78xx->i2c_dummy[i] = i2c_dummy;
-		anx78xx->map[i] = devm_regmap_init_i2c(anx78xx->i2c_dummy[i],
+		anx78xx->map[i] = devm_regmap_init_i2c(i2c,
 						       &anx78xx_regmap_config);
 		if (IS_ERR(anx78xx->map[i])) {
 			err = PTR_ERR(anx78xx->map[i]);

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-anx78xx-own-client-34b70033e8cf

Best regards,
--  
Erik Peterson <emcp@enser.io>


