Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC4060A6F47
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bR/7wSXv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2D3A113ACD;
	Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 821A110EF33;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 21E1743BF3;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635535;
 b=uoKKTnYyA+nq33NBekDYYFvOSUbXvzyZyf9IxrcVT9Jobf7+UA0MgMacO7mw5vsr2Ttr
 JD77P37n9HIuI8NGGeHbGNgJz8WEb1TBFMUHsSRDKI1MSVXOs4tnHpGjKiQM7vxlg9/HB
 HCzZrrPJKFLbo4RCJ044OkLhfl8VuNmzWRAdHschfU1uyfgb1P4VY9gobffw6vJMAb/bn
 OVJl8aefPjW7GQOYoGkzHpUQuLF8anMvm1tFCAd13sCaYIRDQodUYObR4ePSDadwtHlb5
 XUkAzImk1bDh1WTl77VZX3QRTBICLRT92H4Wks2hBzJtMVRVmYrNnXDopU6CEP8baFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635535;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=mJe5NSTiZ4xrQEFJowHJ3UJmfcbZ5YytUY5Tucs5VsQ=;
 b=AhUiGuGQouEQcEzhA8wsINMoWsDP0rwTgALYc0MClRoWXHL8HZW0RwTWrLY9r44xNp2v
 5BzcvsVU+SjOYqVBMwRlXv708G/e+HoBW7LlY1iliPHwbjDX/kqOL8CPQy5XbAut0SEUK
 nwBfAbG3TW6j4PouKzwTFffpnX9mfHXtgJKhC9uJPRv+ps3li6X2ZBo9W3uNSZEDMvSwr
 UnIb76JngDUHGMgfy2m8jDJvS+uW7ocWljOdzAE6w5CIuYBMAU7jIOQ2LOv8SW3kt6fOx
 UK9Av/W+HMn4MtPpNJ3dreUThN2tPhsMaB4vRIhGepqkJ1R8z8KZaZqQ9z79g/dtgxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 523071F000DA;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635535;
 bh=mJe5NSTiZ4xrQEFJowHJ3UJmfcbZ5YytUY5Tucs5VsQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=bR/7wSXvwQ5NEK9wMotZZLBwnpSafInqYqihHzSO9sk5QIp4vrMtmxbjvyYgv0Hr2
 sdohzOqX6/721SuC5yBvmTp7SMSGtPAQpv4Dp6rOB6S6NOXgC1x1+SRdCK7ARHO3nF
 ptasNZSP/57ZGsDnDpAZyMP52nOTg/i0J16Tb9cl12cUtzQ2efsmGUf9YLDbyKBCo5
 HX+EeH1sS2Jgs8oNFos3WZNLc9DSPcQtFBWv9/DXFTJYZOKIL6oEzN1iQnjrNjLx4J
 q3NxiHlaHHxRP6tGtZE1jXXtoloozyA1w4Ey6GeECAcyoEdGbI0rSZtn9czKoocF8N
 tLCXC3ul/CHZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D386055536;
 Fri, 18 Dec 2026 23:12:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:27 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2kmX7FdJzBxBQv1N6lNAn2/LWASv75R3R2D
 uzV9V/uWeKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pAAKCRCLPIo+Aiko
 1Qt5CACJdh+eF9szepobQ7DaLYz5PDgvFD6ZbdkW3Y0Ct7bnHe7fEnz0QY/1UMH/2xnJth4n5y4
 gdgHR3HcnEsuILPyTjkXqzaRh/uCF9qGw6iYLf/64uchRvDg+uAfAZHDnPAU7DzzTjavRftlM8q
 iUDhfIpqsNIuLbDkWTZCfd0NVufZXqUe2dzjMk1UyadeohSjdDhVNKYkQKsEe+c0d+8E+Pae0ca
 /K74eqjpBcEdv0eLqBl3NglgdAyNOYm9poyT6LIQeeZqsPX/HX1dz1wPS4X/sVmJs3JX3Wf/Fsh
 s6xdSdPWLPE1M5c1UG7puwK+gCS4nekZTbPieaXjm6fqwsoA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3


