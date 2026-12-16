Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D04D606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEbPRRhs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D177112691;
	Wed, 16 Dec 2026 09:53:56 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45AB3112691
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:50 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so15188015e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=LEbPRRhsDHgFayg+a9YW49fx5Avy7JuqU4MM2LtH4OcPba/4y05CaoC26qouJNJA5g
 UE+B9GeC0wUdg8WjvHfRhvPd0NEhZurvTiafRUYl4I2+WKaf96TG2MQZhT0ANjTOc6tq
 DmJbUPa/NxAmnG9BZrdUJU7/idEzpQOvQoA5i/fjtLqCIladK6zMDnh3dS6+x/xyKGQh
 NI16euYtSGSURIGQqmjK8lq93t9rZmT7G9xfQMRXu+Mlmz33sQ0HVLyc8PdbWE2Iytvw
 kJ/G4ZdXWhc+feVkcZqbd+qNQf8m3eZgx8xaQ6I7N2z5GtyChoVl2to60SEpWv2EanYj
 aENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414829; x=1798019629;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=0buNC5ExzIax3aTfu0zOwvF/qRjxpwOS6n6MFcJ9zgBgrZZEABW6hCcx/CWOsKf/lf
 CWJHxOZNGoIaBE7jaw25Xp/X0+cRfkQpgwKiz4At9QUlZlwBRzu1jPjF0zltYgvLO9CC
 ie6rTXjmLrCIg2h/f6GIr7xrV0dDci2R9rm1ZLUs1XGsY82GtjnNaAXrkW32U0lOICBr
 6HU3dx4R7UjKYsOTioTEu8QSGohj+8axSK+r94Q5DvvxnoQ2dx1ipjSkHLsR6yB07c5f
 WyMAVX6NVOqVZe69Na1hXBLlx8GipVR7o4EwnBpQmliklnxc/6CYGun6slzx3Ixu5w+u
 EH3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEfH97p/84u7lnzqkQgxjfkS9YnL/umfQiMHJqaLoZqr6+5l6K5uvEViLLXcHHs5atfqubqoM/49RE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9pXPXEho3O2Y4wpYkEykb827bTzUaoz8kOLdw27nvj3Gi18Jm
 k9WaJ9Y5qn8T1fKNpkRtdAgmEZlHJsEJo96CzyDTvB8V8YqqhAvgZD2w
X-Gm-Gg: AZFdTZdOLnlAaYcAEDIRIS/8X6NDZuTqvowShyLZFWzp1fogYyjktnY3RSiD1Es5Nrl
 4irZ0+Fo5GeqpyhFG41O9PxVySed+PxJKuz27WKJUR3ooR8sZI4RohJLrAh2ZtkDUQYDNwk/70o
 rlpf2SnIzlxA74s7eIb6plM5C4WtscA+eYAJnd29xzzAXTiVVKN1yr3fKNDm5A35TgPWUDvFHrT
 +Bb0NfoFG5tDr5W3ynkJDxXlzife5TwywFfbbJ9LGgf7FKr5Ni9huDimIDV57dFmy2S2ftfCTMJ
 nPpIeZPAmE2rw5H0P4YhKe6yB069dF1UOZbq3NkPp1eGDs+nT3JTiTvKLqp296cQ9/BjxdrRPgi
 drvx2GdR5TVX3KAOT3dnagNCmtxzPJoKbRuVEabX1TcUIoGHi0itLqYigXX4cGOyZ87AhlKw1tX
 JE0vvE/Y1jLyAvTG1nyxrzFKpMwvNrOKL/vbxeS9QSLx/8CmJmLydZGUj9Zszg8D/98jO6NGzxw
 Wn2E/OAavtP+qSaha/jI4t4mM7oNyy5UjQMflm9NcFE6D4CSvBthMWldqiH8Dp4eA2GIhVhmzpZ
 stp6XPTA7E0FvoqN9C87KozztULZUIp7ktsjAu2peSUUugjMA6NiU8w/QLGSi45TVGuGp4aB6Gw
 mLSh60D/AZe2Iz9aaeTxLDA==
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id
 5b1f17b1804b1-4bd936cfba0mr26651075e9.34.1797414828630; 
 Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 10:53:37 +0100
Message-Id: <20261216095343.2504526-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

