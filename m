Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6474A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=PUsIPrqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEDED10F08B;
	Thu, 24 Dec 2026 13:07:24 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B624310E655
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:07:10 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f14f9d6c29so375791f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117629; x=1798722429; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
 b=PUsIPrqB/ChwH6iO5mYRyEwWdLOS/bvJXnvM5bgBFT+BAyQNcAa2xhX/eQvMZIeXqf
 9n8GHnmGutmcjjHwfSDcE57qvKnAyMrikH7opjhObusV+dGcAVK/Ufm/E1m5o/bmumWC
 Kn61O3AmTyIm5X7QtlR6x/RNSmuEYyDKIZveU6wCsColDOYswxXQ+RU2aBKf582FNmzl
 O43vvDYALnC6INIcz2xMdCekKMTsK2q8R9yXRTcgmgIGLUu5Z/B6kzvmtKmcxR/vWjQV
 ih5CVUqiYc7OoXkMHwile+l2i766W7dqfGdOUQBiRKuG0SNnBhARebYbUaLO6X8GOA+U
 gzbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117629; x=1798722429;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
 b=U1qFVHI5iMB9mRTEdQiXLqGAjS8VfIJsrcU1nChgrUmoVSpaXhubLgvNuy3c8HyKTC
 7ZLX/skjq+sR6TJb+QDjuBy0lpQmPTAFNWVs1q9cEiEzNuJTsn/NYoH6VdOkOXP4kvtp
 VwLel/zfxrUWiCLCC3tx9WQBeuo6DUhL2HUysczANILVGTUngnyST6UgihPiox3VJFpt
 DHmK2EPJJMLbjK02bEMqrF3z35yIPj8t0X3+bx3sTTbHhyKaWeBih8VAQ0RKakSzm0Ew
 5+yhqcjfjQ5z1XJfaz+AFtDRCtol9mQp9uI8OsK2/8EwM6Bj1ow8bBOelYoGYahtWzZC
 VOHA==
X-Forwarded-Encrypted: i=1;
 AL+hErGi+DAJKMW+sJ53Lca0yqvx7kkx2eAa4BjtThbACbv652OQVxZIHrw4cc7BQCBdxzcQGVc4X+x143s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhdbxYXhPxKzZKZrS31Mp01FbBHQM4oiZfi3CYLD91gbb0FJpT
 3Gl32n50J7KBF9TgQkk1uqRlhPpwi9hGhJqKnke2Gry1S6+SWwaT/kEe3DAm122SccU=
X-Gm-Gg: AZFdTZeo1SPZwPk8TbJGCyvr3H90LK+G6ksR4kIax6MLZpJgOBu6DCjvsi/1ITasJQW
 OCK34IhO+ECGq5RUjunzTUGhxojRoDt95nxx80Wom0MxkC3sZOw03IW1OduJ9KfTBBzdgL9jwuA
 XTy5hbPKfF56IzSzSIGcVtCjIMToSWbBI/v1iOzgPQ0TVlkw6w5LK7e4wIPIMu3hh2g59GfaGwu
 9RPjWAHnIPYGAhgx6TD2gi8ty+m4Y0sNM2A8xb03aJm5xihL0JufeaqfWADLIxYVBA+yRLeKg48
 bssa3wnX7znPqDeFWBmwovFk/zKgDhUhigAfyUqgkbeMwUW6H9NKT5nj6lTV3RA7Q4Hshxg0LHf
 T7sE3idE0cb577imLIL0C2jRkSSKdRbM6lyH3FhIMF98TALkopXk8cwIwt8QKWufXx7NAjpBSo6
 8IJ1EYqQYpFG/Q4mN42NeY26koDyzM9hqp8YvDuOyqsQvDo3n5E/Pu7JqYQcTNm5kJu6NMcL6hP
 AVQFEhcAC4eU6WLAJBJ9zEWlGTtG8vcY/2jnwXfULYPVMJodZNW4P1cN5fmGcxYx65f2z4ljjfJ
 EiT9M4UAaAu+S20UGp6dWSmnlTaDPqTZLIv/haI7P2P1xUFxzstbh1tS7O1MutqgQcUdJoZCigM
 qh4XVsiz/h82B
X-Received: by 2002:a5d:59c5:0:b0:4e9:b74e:67e with SMTP id
 ffacd0b85a97d-4f00dbfc844mr14701637f8f.21.1798117629121; 
 Thu, 24 Dec 2026 05:07:09 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:07:08 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:48 +0400
Subject: [PATCH 3/6] drm/rockchip: dw_hdmi_qp: Keep the PHY initialized
 while bound
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-3-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2470; i=alchark@flipper.net;
 h=from:subject:message-id; bh=z3IVHw4xzXMLGRE31irvIuy7PSoeD9RZ/sfRCFoAjuo=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5tpLb/LPRFqUDWaJFGR9Y2YMW/z2ofbQ0T3ujX
 er9E2GJHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1KSOGf+bvTv/Q0Z23qSVH5XvHhyDtS9rz7YuWP/rV6r1i6/7ehtOMDFcXf4q
 715nPFXs5fW3FiZhKa5VfV35caTuXdpD/zhelUhYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller depends on the supplies of its PHY for more than driving
the link: with the PHY's 0.75V rail off, EDID reads over the controller's
DDC fail, and its register accesses lock up the system, even while the
PHY itself is powered off. That is the case on hotplug, on CEC traffic
and right after a display gets disabled, as the PHY only gets powered
while a display is enabled.

Initialize the PHY for as long as the controller is bound, which keeps
the PHY supplies enabled without powering the PHY itself. Keeping the
0.75V rail on with HDMI idle costs about 4mW, as measured on an RK3576
board with a power monitor on this rail.

Release the PHY through devres rather than in unbind, so that its
supplies outlast the controller's interrupts, whose handlers access the
controller registers.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 8ce991a5275c..033072b20438 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -605,6 +605,13 @@ static const struct of_device_id dw_hdmi_qp_rockchip_dt_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, dw_hdmi_qp_rockchip_dt_ids);
 
+static void dw_hdmi_qp_rockchip_phy_exit(void *data)
+{
+	struct rockchip_hdmi_qp *hdmi = data;
+
+	phy_exit(hdmi->phy);
+}
+
 static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 				    void *data)
 {
@@ -740,6 +747,20 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init encoder\n");
 
+	/*
+	 * The controller relies on supplies of the PHY for more than the
+	 * link itself: without them, its DDC and register accesses fail even
+	 * while the PHY is powered off. Keep the PHY initialized until the
+	 * interrupts requested by dw_hdmi_qp_bind() are freed.
+	 */
+	ret = phy_init(hdmi->phy);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to init phy\n");
+
+	ret = devm_add_action_or_reset(dev, dw_hdmi_qp_rockchip_phy_exit, hdmi);
+	if (ret)
+		return ret;
+
 	hdmi->hdmi = dw_hdmi_qp_bind(pdev, encoder, &plat_data);
 	if (IS_ERR(hdmi->hdmi))
 		return dev_err_probe(dev, PTR_ERR(hdmi->hdmi),

-- 
2.56.1

