Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1155D606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/USItOo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 473DC10F72E;
	Tue,  1 Dec 2026 10:07:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3313A10F71D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0CA1B4522F;
 Tue,  1 Dec 2026 10:07:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119636;
 b=Me2Dw0me9ZRjEJrtxitQmdJZtSH7WYiQluGVuWIeOx0xCAFfDwIJKcGCOJOIiHcRIQzf
 fOSIi2FsDVBwqzn5RUbSMWXXIr0dDCOWogBEH6CZxFAOIKCq8+oEXjy1cfaAOR7/vqSbD
 tI0cprztx58t4aNs4+Yhr8Jld8I659HATgd6MkS0a70Iuy7ZQcM/RoCS8aUIHCcqY3m0d
 u8fJCn8w6Py8bgjb4yt0FOzMs75yuIXkYIfXY6nZY/TedVtslR7WmCzKm7Fu7WTNxGlDO
 6Nutvxg40cie+5c5ept6lUQKXmQo6NrySrKLCcFkz1njLkiduW+xwKqSlF//2zBwu2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119636;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=v/Bw9x8CBJIfyjnNwNI4ZVLfOF2RIrMDB8zG7fAobmc=;
 b=n5mZQBWBtVCiP2tjS49lR3STRLjSuOQ5g33i4uwMbtxWK9T0CRzvVVH3H14pmD0VvU3k
 x5RuOsqh1YTSq90ulBWkzq9bD81RvcrTsglLutCd+iZu0YqOeQIIC9dMgMVzT6nfISH2H
 uSIMTEFrA7ttdVkAITsAfT8uK9JoA3L9vHxq1GOKOUm9wO6xvA+qbIBEZrpEC42wa+5eU
 38P/yKOQBJu4QRKZ9N+kWG6eBHIbAfJAESVBW0OmFZTX4HqSVQwAkSTuOWVMxdciH4xeE
 ejZKPoW4ZSUi5Jo8czmFSsGdK3miQFi1MQEESRD7bjpB2QNgYQtGVT3ZZQL+8FminzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EA9711F00929;
 Tue,  1 Dec 2026 10:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119636;
 bh=v/Bw9x8CBJIfyjnNwNI4ZVLfOF2RIrMDB8zG7fAobmc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=e/USItOonwenIkEw0sOEGg0DEO5UJe3efXX8aP80iKS7Unxm08c3/SzEA/Pm9V254
 J9YjryMFqGP8HtDo2uskvXEewlEkLR+XFCIpwZKwQm4nd3wc3KAc36z92N1RKwOAFw
 7DX09zP5Fq1DPTix8a1DDIwcCAwjgeavScr3kwi6uEe71qCg0ug36Uum5ippNg6GlC
 VSojeRfBktiAzgGvue3fhCIG6YrdFX3DjUQKXbSQcVQoJwVSw/993KRr54JvaEyycz
 JHn+EZDh2c5ZhyDbQGyCoPPftaAgdZXIlqhXz40azXbR9ncR39vqZSjaiTV2quud85
 zmgIp7idIppEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B65474ECE6;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:07:03 +0100
Subject: [PATCH v5 6/9] drm/panel: s6e3ha8: Assert reset GPIO in unprepare
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-crosshatch-panel-v5-6-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1177; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=zlL15tEJkzIzc4e3ES5K+HUw2DVtOLzDE4ET2PlFvks=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDG/vAHlK4Ob37j9XSD5Eb0JODn1UTFUMoO
 cFT1JFbMQqJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cnWMEADR1sXrF/lrSLBjNW1O94KGVPmDWAJmVtYrLtbhpFusY15sn9Tit8YsBT0meNimA3m6lM8
 +dLUJ4Ldrh/BvMPiaXD11HCXHRWvkoRGtnkfBQc5ocZaOh0E811XvixB79wWtjd3Z4mAarQCWnc
 0XsYcuOCZXSvGH+K1lcnJWdC9kEzxbTykuJGQpr+5Z1EnG97gUlzl3YTuAiZtgKXkCVtCx4jbKY
 A/0h1BBGaKB7CS2bdEetFLeWk4wESZeXUOtI+TbsxQz8f/fYBMhsuYISOgAq7XFIhtOHaPNvPju
 V9pZfuEZxFcphbjWFYehpIm5PyJ+HcoJJ6LLSD6CualeL4E4WPDxanVJUfyq9xqrc9qoh++Z/oF
 oENUgQCIzdZgZGCM5BTq5pIH+YfJiqHDeQWIvrVFdoPFozBcdKXghKjnyhUHnVTRnozNZbUT0vA
 GI6KUEtYnyAwbdCYsLlRQQu7Wkg/7ZDVfyLyauDj7La3kJyAMC+rbnTQCtDk7TxVKIIaDflj8+k
 gU0EhucAZ4Rb+C+Ej96ycdTHFdkhGTx7RoUaM1+bYqEPJ0VSMpySE2kjd7Hgmvsa+E2qnJS72uL
 ikiU9T7eJVri9jguIUkmg53PzCweqYNNVwmUVUH4vAqNmQ1MYTQKYNP+oDqAQkLO+2l/c7mFuFR
 Yfg5rhcAD3PkMIA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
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
Reply-To: david@ixit.cz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Heidelberg <david@ixit.cz>

For correct shutdown, the reset should be asserted.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c b/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c
index 99290913de69a..2591b8c1a7753 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c
@@ -58,16 +58,17 @@ static int s6e3ha8_get_modes(struct drm_panel *panel,
 
 	return drm_connector_helper_get_modes_fixed(connector, priv->desc->mode);
 }
 
 static int s6e3ha8_unprepare(struct drm_panel *panel)
 {
 	struct s6e3ha8 *priv = to_s6e3ha8(panel);
 
+	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 	return regulator_bulk_disable(priv->desc->num_supplies, priv->supplies);
 }
 
 static void s6e3ha8_amb577px01_wqhd_reset(struct s6e3ha8 *priv)
 {
 	gpiod_set_value_cansleep(priv->reset_gpio, 0);
 	usleep_range(5000, 6000);
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);

-- 
2.55.0


