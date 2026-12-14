Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5C9606A334
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:27:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F61A10FA53;
	Mon, 14 Dec 2026 20:27:21 +0000 (UTC)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com
 [209.85.222.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C02110FA53
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:27:20 +0000 (UTC)
Received: by mail-qk1-f181.google.com with SMTP id
 af79cd13be357-93f20c3aaa5so3078785a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:27:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797280039; x=1797884839;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=suTTR33ZJRqY/fzIptNfP4tIsxqcdH5vO/eQNGB6txY=;
 b=2qUArDvYSt2MPlZu4wI5xbfN9a/3hXLGm7ZeiKSQmKbukBQLULGXE510BRKLll8/Zj
 Qw+XNd471gfSgYmeqrllM+Av1tEJW1luUrBPBDog2KNYfxZ0Yy6VaH/61iZhmm3ZUj+t
 GeSiymh6r+EO1jk4BavszHpg24hsYjxe7YuEXG3XWaDZWp+5cmDVdQ7GTtMAsI4/jAYH
 SrejbYzyxbGYIRmMGTv9S7TGNz8NkOwUlHHWPLmw6CUGxNbfReSsLUQDjqK18ULQujle
 Q87IXOSwytvo+ttUT/WhiyLXZnlcCilRlDfEAdeTsRGY7ijkIh7zfA+AL6+cMAxVAq5K
 RNXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF0mMXDXOSiXv5qwpIctCnj0ufJ+TTFpCNuojD1BGNpSDOBXCGXje0Cr2ekCGaSthUnEEoOq6lLE6I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kYO/vQluNy8Mw9XMHsEFxOS/6h0LicAIZ8CPz3mlM5FW6u9KZ
 0LrZXJzXNXD0N1QgeIiP+D3FeVOrX5FLwf/mlFbaqopThL5bmFP2vlgv
X-Gm-Gg: AZFdTZeGQB2nHId3aam01DU1oFGSdS1W2OhvSYATFBAPgyKlzJshAl3QcYuzumYjhlt
 DBzAnxQGVaegNgO2xryKnT2hC6xtjNtp0Y1OL0XapJhUPVdDuQ4Z7j5HIe7rvlNyZlGESGsS3qe
 8FWEC2+fDKV9218IhJIHepmx4ocZ3Py9UVnb50ZzsLxyL62htZzy2BSjfSORxq17nWtS/6SweiK
 7HmBI2IN4a8vYDWheaDcTZtD/i0vnrUsKNV0ujeUAK2DYxu5UOOYiBO9S48RlGZSm6sz7ruFwmj
 uXWoGaWR0CgFOHGlZa3Xnvn7gAURSx4pqokIFseux7edTuaMc8HaERInhrei+MgUHFV0tqEd4w+
 VhUKH/SYIAhnJFPHjLO3/mTXclk7OogLAt9IB+Z1Q8V46o3An61UoEdsI3PUlubgT7K2rbeL755
 uilWJroUdmxe/NBCu3Sq5OwS40L0AYLVozx0B0dhhWruMDggN7DBmVDwzPnMSocTjozhIam4Cfx
 SCSP3jzpv5Z/5lqtWswWSVDR7xkxTW1tq0ZAI27HXniayeE1NOV1TED+/OIg5JHl8wA04CsIW/U
 Y16W9sV+5ibFLG/QBC0+ZJpwCMT1Z6+dGSAoh04BfCwF8S9Nd3QzeqaqdcXlmdI=
X-Received: by 2002:a05:620a:414d:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94afdecae63mr1569045085a.38.1797280039048; 
 Mon, 14 Dec 2026 12:27:19 -0800 (PST)
Received: from 0f775ce96558 ([2601:183:4602:fe4d:519c:99cf:e2cd:daf3])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad72bcd0sm8281385a.17.2026.12.14.12.27.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:27:18 -0800 (PST)
From: Dominique Belhachemi <domibel@debian.org>
To: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per I2C
 transfer
Date: Mon, 14 Dec 2026 20:26:52 +0000
Message-ID: <20261214202652.12746-1-domibel@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The segment_addr and ddc_addr fields need to be reset per I2C transfer
to avoid stale values. The reset wasn't required on simple displays with
only one segment, but modern displays with two or more segments end up
with corrupt EDIDs.

This was found on a StarFive VisionFive 2 SBC.

Signed-off-by: Dominique Belhachemi <domibel@debian.org>
Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
Changes in v2:
- Updated the recipient list
- Link to v1: https://lore.kernel.org/all/20260528184145.384114-1-domibel@debian.org/

 drivers/gpu/drm/bridge/inno-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/inno-hdmi.c
index 9470d51418aa..a47e92010abf 100644
--- a/drivers/gpu/drm/bridge/inno-hdmi.c
+++ b/drivers/gpu/drm/bridge/inno-hdmi.c
@@ -987,6 +987,10 @@ static int inno_hdmi_i2c_xfer(struct i2c_adapter *adap,
 
 	mutex_lock(&i2c->lock);
 
+	/* Reset segment_addr and ddc_addr at the start of every I2C transfer */
+	i2c->ddc_addr = 0;
+	i2c->segment_addr = 0;
+
 	/* Clear the EDID interrupt flag and unmute the interrupt */
 	hdmi_writeb(hdmi, HDMI_INTERRUPT_MASK1, m_INT_EDID_READY);
 	hdmi_writeb(hdmi, HDMI_INTERRUPT_STATUS1, m_INT_EDID_READY);

base-commit: 76b6d7efd758d08a06cd942306c89077dbd46928
-- 
2.55.0

