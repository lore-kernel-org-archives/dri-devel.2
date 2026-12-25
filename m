Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6E6606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hpTWohPl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23E4710F38B;
	Fri, 25 Dec 2026 09:34:43 +0000 (UTC)
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com
 [162.62.58.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFC4D10E231
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163422; bh=atXDyW275U3FoY00nx6XEQmetzDprVY9Rmqch9MfsKU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hpTWohPlPEct2eQjeXIK9b922X4EQESDayCxik9A4fpVbfVSD3EtwbkWCK/hp3ygF
 e2qN+QUgi7txL8getFnIYwT38BniPHF3fjd+4R2D+qrIN8DlpEAMetzAAzVgflREpS
 xA/2wWez5NdMkeMsals9TYaloWMv/BPtVxSwszTo=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163217tlyvq04op
Message-ID: <tencent_8BC3A3DCD512E379B17DDA035AFFE60D0B05@qq.com>
X-QQ-XMAILINFO: Mf1Q+P0GqW6MJMEdgoP38a9VIGspBrOUQ2PeKBpoKlgC4lWPHEtSMK62M3CCWr
 gyAwDaxp2VnK4Zh2D7J/dAZyOmdttfkJlOBU79P+7HpsXH2w71USGKQPhKFTdUwCf8EafrJSkfyp
 zX0o3kqnn4gBQepVnAypl1afHuVI5f/lxE1F0FQ3US3mn8v4AVQIZr2Fn+Zh44IG410OVpMzYF2k
 pOFehFzU3ix07j3hq0qfj6y+kVoTh2NslnpxE4AMXDZcG9ExTk3n0bV2oq1AcYcQzswCQUAo0gPS
 cmZXxsjxAshopw0Qg6pzG6BYwmKbg8GIpKDe2oeJ8md1z2kdNIcwW0HH73TbPUZWFFV2e7PIzP4l
 7mZy/i0mCIQxJ8vOActUPkFYYb1dHxrJsggKpNBDqk6MLwhUgUQ5U/pLwuPnOfN5EV1eHR5HR80k
 OIQYtHnTwqRBiXrEU5Ah3cIJWE55hNKo/yPxfcgoPNQki322i++Vw8v2d1f/0QBYmFI/4wtOKbSs
 IpuEw/ZkwsJ2w9A7VIRcoydVOmHQTr3zWHO+I+vMpFOyGV0UzpyzFdgXi0e34Lkg17jnmf2DAaC8
 sneDGEZkbddPPaSGWckBC/JPraf675lfwAKAC1dMqY91s7CYKOIr0owpbdRJoMhk89nAVf3Ix1UB
 i5KIeKn0ZEdLd9AoplRAlZeok+6g9OQdnwLHDyWeKUxI+yjL+inVR5WzNI+3/2u5dsMD0SN6lWR8
 JY08jeeeBUWmXgs91/cDsu+IgMFereWUoEORJRLUxNHMx4isMlDt+uFkIeT9wVj1HSYX4OEvbiQV
 QiI6qwutoHl1JqoROIVEmj3f+8Fd+nHGnv8TZ30ldP0jon1mX2oSs5THjjMN0J83QENo4iYt5cUq
 fDYUi0lZuY/dTAa/b+3lIGUt6bctiMMJrYYYiWGlUniZPS5puj5zp+WU+Ek7b4CBPVf4/bPGPmBY
 2M4H6i7gSRBjCJua7fUm9W2a+bWqA0Yh4fTe3kamCgTgUw3ilahWi6YQF/3LWlQyTvWmRkT4tOuc
 wtKluXrCNDZGEhowwvCeux/l8sVtMl7GZA5c/Wt1oL0UY/C4rUvjqf2exRO8nebLeVK/qfT04mH6
 3glcJXQ96Q7Ag8oW/ecqXcZ84hplApPswHq2SAc1WRgcPOaTqsqLCFVdB56j1a3Kk5PwdWs0eakG
 uiCxAKkiyAjpmgj9QsBmLsvZKuhMFkgTRK0yWeM0LImVEqfz/cbuYUbqdP
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-USESPAMBG: true
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH v2 4/6] gpio: waveshare-dsi: Power off the Freenove panel on
 shutdown
Date: Fri, 25 Dec 2026 09:46:26 +0800
X-OQ-MSGID: <20261225014629.197-4-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
index 781f4b38c..f33c87a12 100644
--- a/drivers/gpio/gpio-waveshare-dsi.c
+++ b/drivers/gpio/gpio-waveshare-dsi.c
@@ -36,6 +36,7 @@ enum {
 struct waveshare_gpio_info {
 	const struct regmap_config *regmap_config;
 	bool read_id;
+	bool power_off_on_shutdown;
 	unsigned int xfer_delay_us;
 };
 
@@ -250,9 +251,25 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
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
 static const struct waveshare_gpio_info freenove_fnk0118c_info = {
 	.regmap_config = &freenove_fnk0118c_regmap_config,
+	.power_off_on_shutdown = true,
 	.xfer_delay_us = 1000,
 };
 
@@ -282,6 +299,7 @@ static struct i2c_driver waveshare_gpio_regulator_driver = {
 		.of_match_table = of_match_ptr(waveshare_gpio_dt_ids),
 	},
 	.probe = waveshare_gpio_probe,
+	.shutdown = waveshare_gpio_shutdown,
 	.id_table = waveshare_gpio_i2c_ids,
 };
 
-- 
2.56.1.windows.1

