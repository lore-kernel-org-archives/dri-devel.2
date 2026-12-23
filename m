Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F5A606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IRLxnpvp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D39710F14F;
	Wed, 23 Dec 2026 08:48:44 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8394910F097
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797993097; bh=VfNSiH3xnsgHlXh4GFB6CvSGBuwhJDQr+8SyBtm1reQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IRLxnpvpfxoRC83V+0gIOG0zr7tznhO1FGkZl8hnrjKpEQynt+YdzIxl2wfkPs48e
 JRoCg11S3LD9GGJjGaDw+z0xJB11o1U4dImsFFbHjZ3xY0WCbIPV9qRkOD6U6E5sjd
 i8O5Z/E8iYOiGfNSLsd9XTIIjdgCibZUq/0OEH9c=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 7D98BAF9; Wed, 23 Dec 2026 10:31:25 +0800
X-QQ-mid: xmsmtpt1797993094t3qanpoje
Message-ID: <tencent_9580E947BE45606497CF5A823CF7B4977A0A@qq.com>
X-QQ-XMAILINFO: NeB4qpUQ2BnRdGnBO9SuKHxQMDZyPcCCQxGXmpMmBfA9cKBI+bi2aLZzMzLRdi
 omuXNSxmv/IhkrqlY5xHJODt4r+RcoxkDLyeOBNItGRxlA0+j4SXsItnn3G2ELWoG35w+qxCDLs6
 oU8LZcOAHV2DP+4pnStPPzTjtSYx/H3lzJPMkzC+0CBoEGlrYKmm/w4cMJZrq3vxjoKzigHMZ8DQ
 1neI5eBh7bhLJva+VgSWIQkDp/tiDP0TmG27xfBlzSEJGYDW5XQwJBkRxPZ9LUZn1juU3UvOfFRs
 v6LGx/qqExypHsiHnUVBlVPCZO4oSoeov+01T8dwY2jz3B8z+XfNW9lv38oidrXuNbuTd+DjJa3+
 4E1RKx/zzvRYY6PxkhjSMQN8UkX6RLJtJdPMLSviODRLPV0YEGOc7/MMMboYLjdHTnFUNFz2VnX3
 c5i8XsrrN9pdih+f2R1qhxm8xz2EhaK1xT4ZpW3uvRBKdCK/v4BPOooo9w+6ESMbUfEV+jbYz0xM
 FYjgRqUM6LKwI7N1S2TbUHOURN8CNdy98oN+gZWpyyiuiJoefBw+N67tYMqZsseY5VPRZPqNX/76
 jk7l0POOtjNuSKgCzn+LzrYdPqdJr8MP2jOD88ZZ7X66iBisEBx7zEZXNY2OI/w5Jb9a6sFL4a1W
 00I+gt8PYMv5nSW+4nhFyRiEO7sD9mLQYo9RcOzUzFmcsAj5bhGX9tFPWZjJfgnNJJjkZ7OTB6Dh
 pTZjIq3mgKTxh9+mz/S4RGWzgQpIA6DRnAYGBGJnR23oxH0H3ScrTn3WDhhf6pxEQp52CkfezJlD
 2Iob6+zqAnObdGD+D/ZpN13sqpPHv7OfWlmGUuUV/75ACK0sxM9/dULd2okAokMBcAJ4CL1PX2v4
 TTZwFAhIOH04Od9kSuZ25LQTqTIFf02rO8Z35/MIzeXprtwsTS5A5lGchnJwAPg8+mmoTw6MMK13
 r2lzD9aZU8Kqg6cne2Y9jraEeQYK3zBGViMuXihu/7s6nZK7FN/30NXRZ4I5WDFLBoVJL9BDvFPS
 SZsU+jpckr+a+eawxkPXpBtYevbu2pTc2CvIcDg6hcs3PNDmZWyfeo/pcuZOkGVhH+qFuyRDGhKI
 ugEHLqrh2r02Z3d6EGR7aAzeHKnuSxuIBYHmhDyKoVftyFedzWImKz859Hk1x756VqR/VElP2BaP
 WKmYtNtmvls94hWCmCgAyZqK6Vnyljz/jqY/d3IQzPllcwNA==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH 4/6] gpio: waveshare-dsi: Power off the Freenove panel on
 shutdown
Date: Wed, 23 Dec 2026 10:31:03 +0800
X-OQ-MSGID: <20261223023105.694-4-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Freenove panel MCU is not reset when the SoC reboots, so the panel
supplies and the backlight stay on across a reboot. The Goodix touch
controller shares the panel supply and is polled over the same I2C bus.
If a reboot interrupts a transfer, the touch controller can hold SDA low,
and the MCU driver then fails to probe on the next boot.

Power the outputs down in a shutdown handler, as the Raspberry Pi panel
regulator drivers already do. Do this only for the Freenove variant;
waveshare,dsi-touch-gpio is unchanged.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 drivers/gpio/gpio-waveshare-dsi.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpio/gpio-waveshare-dsi.c b/drivers/gpio/gpio-waveshare-dsi.c
index fe082c155..6f93d79c8 100644
--- a/drivers/gpio/gpio-waveshare-dsi.c
+++ b/drivers/gpio/gpio-waveshare-dsi.c
@@ -35,6 +35,7 @@ enum {
 
 struct waveshare_gpio_info {
 	bool read_id;
+	bool power_off_on_shutdown;
 	unsigned int xfer_delay_us;
 };
 
@@ -232,8 +233,24 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	return PTR_ERR_OR_ZERO(bl);
 }
 
+static void waveshare_gpio_shutdown(struct i2c_client *i2c)
+{
+	struct waveshare_gpio *state = i2c_get_clientdata(i2c);
+
+	if (!state->info->power_off_on_shutdown)
+		return;
+
+	guard(mutex)(&state->pwr_lock);
+	state->poweron_state = 0;
+
+	waveshare_gpio_write(state, REG_PWM, 0);
+	waveshare_gpio_write(state, REG_TP, 0);
+	waveshare_gpio_write(state, REG_LCD, 0);
+}
+
 /* The Freenove MCU rejects repeated-start reads and needs >= 1 ms between transfers */
 static const struct waveshare_gpio_info freenove_panel_mcu_info = {
+	.power_off_on_shutdown = true,
 	.xfer_delay_us = 1000,
 };
 
@@ -254,6 +271,7 @@ static struct i2c_driver waveshare_gpio_regulator_driver = {
 		.of_match_table = of_match_ptr(waveshare_gpio_dt_ids),
 	},
 	.probe = waveshare_gpio_probe,
+	.shutdown = waveshare_gpio_shutdown,
 };
 
 module_i2c_driver(waveshare_gpio_regulator_driver);
-- 
2.56.1.windows.1

