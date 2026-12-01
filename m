Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454BD606A696
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZ4nKRgS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEC6610F6DC;
	Tue,  1 Dec 2026 10:07:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BD5E10F6DC
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F205D452E8;
 Tue,  1 Dec 2026 10:07:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119631;
 b=tX8lKV644FxUDDyxJXFzsWAkVEtnqWDdlT3HpwguHXrJHGRHpFfkcCrGnkW/+/SuYPp7
 ueiUQl+iWaJhlpLw43vTPSbP0IH+zttHuxzjamhA/1wCYZl06eLG7V1NAr3Bs5qnnCE2F
 mmopY9m+eF6gMGmTq0u4jF9rPh1ZQKE+TgXYA47WW3gEcA+FM070BOAl8XktkGUbD/PhW
 LNCQbgiBDsLqnC57+orsemzRoEntjFajzOsCASexoOVjyHOVCaYDj7+/nx/W6wj/zShgH
 6isgJ+ptALnIrxJGaKXpSoQqhgWLOxVhccBINg2NeVVDL6ICyCUrjl1WQPlcSPXTDvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119631;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=dgmC1dztGkS5ovK3PLxKYTHSkB6WJWqEHS4AboD7xzs=;
 b=MEAPdZYpgzoRkDwWjbx6Q4EDpKA4ztGtyP4Ee2/fxc83DBe/ANg1tU7ZWhE1RlkrvFxa
 HkjGl6thZM6zSg6E8Gc7Gc2rnyYRbfX6nob7sNybx1i9jcOZXccC8MzTvHwHTtSsh6qrC
 /QTK5WgjVh5+CKaims482LifhHC4rnjCeFIhEpIIYvtE8sO1v6Sh/VA6XbkbD9mH78jud
 roJ5BrnQnm+K+VRoIMNWfg3gymDAMINVqL+pFRjv+PVO/XjHGzAY57sora3/rgQbyKbnY
 dCUxwsUkqwv9+00JVoxoval0zfpRZzzNlwc4RztujsYjbAsgrJcEljkVHKHoBjHw3aQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B5F901F0089B;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119631;
 bh=dgmC1dztGkS5ovK3PLxKYTHSkB6WJWqEHS4AboD7xzs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VZ4nKRgSWPAyPVnQDBgl2D0KFBNUfhvJ68keQuGHyeV0jXOTNghfdRK7WFl2WBS6K
 aBgny5npDTCfcFyFq5Gn5b+i1EgazOdSbqolyDVEcXo0OrfniuRgMlawMHwPw4se1S
 NujXGUSaGULk4r30Svd2lEdfpCYOqFs5dDFx/ZDpk0eRjk3sJOTkFB6QBp2ZN4AaC5
 DYxrC0H60PaqAcbj0/CVqUSUG/1q2bkCgnpH8uZnWUBjvnXpID54DBk/TbryxC/Kk5
 xNmihdOAKSgy0c4ntoXWlVrKwURL2e3TxBcsENuL9zRh6JywxgXu3mHvSwz8zAdhwE
 Ikl6LTbNBJoCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 40EA54ECDA;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:07:00 +0100
Subject: [PATCH v5 3/9] drm/panel: s6e3ha8: Introduce AMB577PX01 panel
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-crosshatch-panel-v5-3-fe5a8c0a7fb2@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1409; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=rCrRxpJWEkA+wgegtsEKS9XsmbU7TwkO+KtW1/Btotk=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDAdUmvf6y7nvFoGfa10iogzt9pQFoG9cJ0
 JE+gU3WXxuJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 crC9D/9f+GNk63l8trskVhB2/zrz+nU9jQhUbyx75HmNEMwVlRjhBBDGXiijljtJ+FiZKMnsgXd
 jNnRyuPU/H3dIUkAKWlAUdT0IB9QcPCbiJpjblf45xbAPQ9r3AZ1pJLGGmC2IpTzhjuxpMJRb2b
 gNxzvonFxj5LO6AAiLeH0oZD2l48+QuwT/l71x47RzTdjc4mojbnOrqkca1USXcfTMrtjoCX704
 llbIg96rSDmpS+e9c7iJv9xIFZLeZzFKPmiEXScWDVtvR0djw5whQEnkr61D2P/rTRiA7TRycV+
 dKGcApm7LLbGrxQHSPMNiU4oK+XY4P5OQ4ISNxXazYqIPeYM3fr89s7Y1nSwvRAsOOk10EU/6bU
 7iHYpPl493t1BqqqeyF937di2Riua3FfBy1pvmtXrfDlwYVjRT3uYjBKY91PcClnIj42wWNaawx
 VocgKxCm3GPO7Fh2gCqpRIL+Syc5E6zc1TkXsQ5JcpRufqQfdJ/C4NQsR0Z3n8MYYzPB8ni9g1F
 5WXg/L3uQA3WSD6TiUPIVKkzyAitjSM1k7om+7coqoix4UMPn24jcYgeiGkcCdEQ8vMl04VQj95
 pH9v0YISF/028UtvzXVNnsvt+9svXaXTcHwRSfTqaCuQOtc4ZUZskV72nMkyRdJYDChRQlPrmht
 BBDEsxvYyn851PA==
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

S6E3HA8 is the DDIC, while the panel used on the Samsung Galaxy S9 is
the Samsung AMB577PX01. Match on the new panel compatible, and keep
the deprecated DDIC-only one working for existing devicetrees.

Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c b/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c
index 078523df48860..45b1c522b0ccf 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c
@@ -296,17 +296,18 @@ static int s6e3ha8_amb577px01_wqhd_probe(struct mipi_dsi_device *dsi)
 		dev_err(dev, "Failed to attach to DSI host: %d\n", ret);
 		return ret;
 	}
 
 	return 0;
 }
 
 static const struct of_device_id s6e3ha8_amb577px01_wqhd_of_match[] = {
-	{ .compatible = "samsung,s6e3ha8" },
+	{ .compatible = "samsung,s6e3ha8" }, /* deprecated */
+	{ .compatible = "samsung,s6e3ha8-amb577px01" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, s6e3ha8_amb577px01_wqhd_of_match);
 
 static struct mipi_dsi_driver s6e3ha8_amb577px01_wqhd_driver = {
 	.probe = s6e3ha8_amb577px01_wqhd_probe,
 	.driver = {
 		.name = "panel-s6e3ha8",

-- 
2.55.0


