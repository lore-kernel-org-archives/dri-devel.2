Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028B4606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=junocomputers-com.20260707.gappssmtp.com header.i=@junocomputers-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NiADowrI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BAE811256E;
	Wed, 16 Dec 2026 08:35:08 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1D9410E92E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:00:14 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso614071f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=junocomputers-com.20260707.gappssmtp.com; s=20260707; t=1797357613;
 x=1797962413; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tmiGkhOiUOqPJosegG2JYXiZJaeu5jkDF+lxauBnH6U=;
 b=NiADowrIJ1xnTWlccvwMO1CB3WWkQ4Bpaei1oPWqBppcX2GZ7meZjqIr8Ckrph07hF
 EAZiS1pgbcKrCcb6zONy5femOWNheiXW3Is+2rzTSykbouEL4Et3QSFvm3eJUeFuDYmS
 T0S2Q85pXN1305FFLx63mTPMADZln1U4Tbqrxn/dAwM32DkdVYSh6RbUOt2uZlnkCWXu
 y/OCdPGt97qG5WymhZMqh4d18bTuV0NvUpJ48+lzrXxCiwlbuZdv//I1qTpN3HBF1ZuL
 OBmdtXk+FCVSxiSTztKkMTXy6yjys8zeCH9kDEv9qL/1XjOZZH6JXsnNesAvtjb1jNUd
 Q/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797357613; x=1797962413;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tmiGkhOiUOqPJosegG2JYXiZJaeu5jkDF+lxauBnH6U=;
 b=K9fCQmZMs3+EWdXUMhg5rUW8NKbFPsl2t+NCn8WBojNFE8fYh7IMWrxZaZbiNjzGIP
 F+GpouxR8fKn/N9g8R6vtVtW1OwiGfLqb98240UtoDUPO7enSi/PZXGWkXN7xi/dFYtP
 aX2qX1afnJ7urIKX3BJRhG1Jrlj1uB+1n++0gDBofUd++xHMnTv90L55qW2ogFzQHK+u
 SzIR7cvF8c7ZtcH3AUvJbBQYrdDT74w7k9DINOpoPbQi1iQqpj9IUGgFfTWliNRvjeer
 mwGMlVS9/PHYya0AyP4oL9pPjz/utENGn2C7Xy0lT7q269NvWIFR9BTzBmF6lcclahZC
 XAuQ==
X-Gm-Message-State: AB4q+uG5SzKfK38DmyuBHlQdleQP/RV4R22hf14ScV94zBtyfm4AsDmh
 qS70inGS5XKpPVXYaPyYcvS+3mTB48CZ07pMzftiipRFtuSejTgZUbiimgFoSww/SDg=
X-Gm-Gg: AZFdTZdiJAg3UPcEyOMmRpQMnUn7d3F6sdRW3XZlZhLaVc1yn1Bs5pGdzk9FUKegxw+
 KKDYxkt4C452OYJ2CrQAk6Rg3JH86CdMJCViDCvV295P3HpDGprZBbtNqjDuC4gC3XXX4lcME0X
 LJEEjJw8lwXixTR9cNMeGnS4F28LqP2yGblBZWrS8qYKaS5+uJOmA/g6IQuJS/FyKkMG5Lk1B3U
 DLBQCwu2xrmfmzIyZp+cn6uqnahXd40v8sXrRuyRV7zKIQMEnVD216vyGa2hvllGGQV0T5/hZCX
 Zv3X4pRCRhhjId7YMxi2u6R2bvwzIJEX0deSvx/ara+jwpGxiiSsz5g1ayuupqWV3i/daHvin51
 vMlIL3KG1WdDulurzgin8uGJ7rOMNZbIhJE1rcshah7RtM7OUsrjSrvRUkD6LcQMeKvjkFFSlGF
 yPIeZoXOs72zS4rvyAggZAgE0e637Kp1IHpfYupv8s/sye8/MM5ZVLUPd6I+wd7LrD7EHw3hpM8
 rxSBg7FJowxizHu5EeP4Zugz54DBnZdkWP7wuenOQWgj/SrIMnTaV6TZWROSz9xqVN1y10nsbQh
 tkJBG5IoXhtxhJo/FW4HnKjm+0lvz8v9DZn3/86etSOA1mrF9AQgXreaQhPtFum4XvnN6S0UQ+5
 nf9zjsLlp5X0luZY/BLVwgvfzYZ31sPMWKOwa2QCp8hqKOStakR+2Ci29IQUirn7CTIEq2IEguS
 pirtHFxM/3ao0VqAXdtMWJri1Vh4gimp401xo3gIbq83LBRMNz5Ss=
X-Received: by 2002:a05:6000:383:b0:4cf:4a06:5d26 with SMTP id
 ffacd0b85a97d-4e924782b4emr5750931f8f.51.1797357613165; 
 Tue, 15 Dec 2026 10:00:13 -0800 (PST)
Received: from debian-v5x0eu ([194.35.232.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm47690f8f.8.2026.12.15.10.00.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:00:12 -0800 (PST)
From: Giovanni Caligaris <usa@junocomputers.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH] drm: panel-orientation-quirks: Add quirk for Juno Computers
 JunoTab 4 WiFi
Date: Tue, 15 Dec 2026 13:00:01 -0500
Message-ID: <20261215180002.1344680-1-usa@junocomputers.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a panel orientation quirk for Juno Tab 4 WIFI tablet.

Signed-off-by: Giovanni Caligaris <usa@junocomputers.com>
---
 drivers/gpu/drm/drm_panel_orientation_quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel_orientation_quirks.c b/drivers/gpu/drm/drm_panel_orientation_quirks.c
index 813a204cd201..b7881926f497 100644
--- a/drivers/gpu/drm/drm_panel_orientation_quirks.c
+++ b/drivers/gpu/drm/drm_panel_orientation_quirks.c
@@ -372,6 +372,12 @@ static const struct dmi_system_id orientation_data[] = {
 		  DMI_EXACT_MATCH(DMI_BOARD_NAME, "TW891"),
 		},
 		.driver_data = (void *)&itworks_tw891,
+	}, {	/* Juno Computers JunoTab 4 WiFi */
+		.matches = {
+		  DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Juno Computers"),
+		  DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "junotab4-wifi"),
+		},
+		.driver_data = (void *)&lcd1600x2560_leftside_up,
 	}, {	/* KD Kurio Smart C15200 2-in-1 */
 		.matches = {
 		  DMI_EXACT_MATCH(DMI_SYS_VENDOR, "KD Interactive"),
-- 
2.53.0

