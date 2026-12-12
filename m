Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A207C606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=NS9LslLo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E869F10EE24;
	Sat, 12 Dec 2026 16:37:16 +0000 (UTC)
X-Greylist: delayed 1878 seconds by postgrey-1.36 at gabe;
 Sat, 12 Dec 2026 11:46:53 UTC
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA84210E3EA
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 11:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1797076011;
 bh=T6zO3GnwX0RB0usDwPYbkYQMdpYq9eW7BgjsBdk/+hg=;
 h=From:To:Cc:Subject:Date;
 b=NS9LslLoP4Zrx+qr9kZePsjXoUHXb3vh3B/QgT9qov3qk5Lk11zw0LkR1nuB0+LrX
 7i1yUTrmYHxLTy/uqugLEnt3Wvq65qsf7fnE0j11VN5QUNYmO6YKNSKccTdEI6xC5x
 VvYwUbYXVSXIpaIv02eVjiTgq3Kv+a3A75h4fy6Y=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id 3DD01ECD; Sat, 12 Dec 2026 19:15:29 +0800
X-QQ-mid: xmsmtpt1797074129t51ny0h08
Message-ID: <tencent_2CE61F0AC870302E1D215140EC579EBC3807@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+AtsQttOscndToMFUj+kpzwA1uqh+OCuugc/5X80HrFEQryUSl/
 hMCxBsufNOSPdINBQQ9Ks/Wwm4jLpWCuTGRvw5/MwC6D6/CSby2kauNhXgkeQTRPTEvQjngwE/ph
 A3wm+/r3+7YG8nFCpdGdXO4C5MLiw2WyTDPs6+B0RO9cUx1NeQZLgBF3TPsfID2QwwDn4G/44vLi
 yldJQLa2EcnbF1pJ511Yx+IUYt0C0e/NbKfYJVhhu5Ulo+WRpBPLpd4VpDhvD1gTNKqFRyM5qS1L
 DNW+ctweUnRsj9wfXuhh+hZp3TuR9zgClliKsgOMKrLsTtitiVHjI2aPoSYhwFjytrjrY5aV3glS
 2E6oCFihuVCHQf4MOYVPQrnKalSwNOW75kvy8eslP2mWn4/wIa2Ydpnx1JhxO0uHhAOZEFrdb79N
 //bPZbN9LkL8yNUyj6se0NejEoN6k7AoViZeVevgpjap8BbQvfgFrJo3mUo1N25dKjCQI0cunM7N
 fqoEUz1KSsduZ6o/bT/A+5lvDmONpDe6n+SK4EpkRzNt83tL+nlP/mVboGrn3/aMA6WW1SfOE2CL
 q7Ff7H+6JkagogZFJkTQVehHldvP2YsvLuVSRX159f5waf2u6SsfU5M0E3yBIfaI4fgR7W52yMBW
 xCmYCOYX+rfRDj/iwrmHU7COcWyepxxCk+wrdq/syVI9PWSCpseLh7K8crNxpW4YIR/ngaizC9Su
 I1V2s/scFnUyJEf8/ZNT7XuQQLcsfc3hAIrcoSdUqk5C8fdNKw33e1Ua6e+HDzLm09RWNA1GPUNx
 6yAU/6a99+N0X3T7tQGLoPmVDiy/cHPADygaa4bv2Zr9RvMN4q1wQTQlbsaaIrRTZCdM+dmwk5Xb
 JkVNzRAo+x6jk8IgbzKcvRk0ssQOSsZvt64u6oY4m5F6gAVkIM57Nh0jLVJLfW2Wh/l6wwMF4Ry/
 NMhzzOjN9Z7wAtqbfIBbs+G7QRvc4TYRc84uT03+wFTR3WKMU4sp4BE2CRdg3NBORJRbIi9+vv4D
 VI5EW+xvzWUDB8k9NsgZQMkb6DL6ihjDmrKqWjJAXqxwmzaN0Fx4trpYVrVU5XobVLqL9MpgrmJc
 nUxPoyK/ooNO/5JPW09+240Jik8w==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Vladimir Zapolskiy <vz@kernel.org>, dri-devel@lists.freedesktop.org,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] drm/bridge: dw-hdmi: Fix use-after-free during device removal
Date: Sat, 12 Dec 2026 11:15:27 +0000
X-OQ-MSGID: <20261212111527.1827833-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 16:37:07 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dw_hdmi_probe() requests a managed IRQ before allocating the internal
I2C adapter state. dw_hdmi_remove() leaves the IRQ registered, so devres
frees the I2C state before freeing the IRQ. With CONFIG_DEBUG_SHIRQ
enabled, __free_irq() invokes the shared IRQ handler, which can access
the freed I2C state.

  BUG: KASAN: slab-use-after-free in dw_hdmi_hardirq+0x280/0x340 [dw_hdmi]
  Write of size 1 at addr ffff8880118b8a40 by task insmod/99
  Call Trace:
   dw_hdmi_hardirq+0x280/0x340 [dw_hdmi]
   __free_irq+0x3d1/0x580
   free_irq+0x85/0x140
   devm_irq_release+0x37/0x80
   devres_release_all+0x10a/0x180

Keep the IRQ available until the audio and CEC devices are unregistered
and I2C teardown completes, so pending DDC transfers can still complete.
Save the IRQ number during probe and explicitly free the managed IRQ at
the end of dw_hdmi_remove(), before devres releases the I2C state.

Fixes: 3efc2fa3b777e ("drm: bridge/dw_hdmi: add dw hdmi i2c bus adapter support")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa0ccb541abb54c60a8507507ce364)
with KASAN and CONFIG_DEBUG_SHIRQ in a synthetic setup run as root.
The unmodified driver reproduced the UAF. Three runs with the rebuilt
patched module each completed with a successful IRQ injection and no
target UAF or kernel WARN during teardown. A concurrent DDC transfer
completed before I2C adapter deletion finished, without a wait timeout.

Physical HDMI hardware and unprivileged operation have not been tested.
A reproducer is available privately on request.

 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index e75b128fad2c..d1d8c0f3c36e 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -138,6 +138,7 @@ struct dw_hdmi {
 	struct platform_device *audio;
 	struct platform_device *cec;
 	struct device *dev;
+	int irq;
 	struct dw_hdmi_i2c *i2c;
 
 	struct hdmi_data_info hdmi_data;
@@ -3467,6 +3468,7 @@ struct dw_hdmi *dw_hdmi_probe(struct platform_device *pdev,
 					dev_name(dev), hdmi);
 	if (ret)
 		goto err_res;
+	hdmi->irq = irq;

 	/*
 	 * To prevent overflows in HDMI_IH_FC_STAT2, set the clk regenerator
@@ -3608,6 +3610,8 @@ void dw_hdmi_remove(struct dw_hdmi *hdmi)
 		i2c_del_adapter(&hdmi->i2c->adap);
 	else
 		i2c_put_adapter(hdmi->ddc);
+
+	devm_free_irq(hdmi->dev, hdmi->irq, hdmi);
 }
 EXPORT_SYMBOL_GPL(dw_hdmi_remove);
 

