Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01168606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhMinbsZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35FE9113AC9;
	Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9234113A8F;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A061F451F5;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635536;
 b=COio3bP0gYPgKls0QyNAFmrI9tvn3jAhsEoMZSpECQVpp389pJ6YwcntZ5BgKCGrbajI
 77hsq4pWDJbO3OWX0QCkoNr9EAjOpfSAa5P1xYSq9Fgoo+WIPNhbSn+ZS3qlRAz64wqM9
 I3U59ZN4gb9PbrSb1RMV2G7ddN1ni5pQMV46dMpf+c9dnnDWghaVzdLqoFs1X7e0TxX18
 nqhHcFN+bT/oLNV57xYD3kCTH0/3vz/tm3+Wo3fVDBqt0ZDFkK8R83krrhRpuwSxD+M4a
 /4tpPHGAVJu2mWWCsVAVrA6zdf+PFh5KYdN4AxTAfEZEBwi7NoABoUdcng8KerIOYWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635536;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=2vy0hAuOuCXW7SXva45QVyjMadwl3rY17mAXPApadt8=;
 b=KonT3HOWCsruU836fXXf0Y8xr1v+ZHK4HX9Bztxu5Z9pr6ByRiwZArV2KSkGcjh5GGXN
 /FPS9MLTuPjTfPXsO3nRtZ1rClv6XSxKaKCQE9hFrqqZTBqn6ac5Zxuhq5LtmeIxxxp2X
 GGnTox2VFJgtE1BCA64zKGxzDz7GJvTlwTyD0EqJJppXkminCVOyUUcU3QP5X93dwlXG5
 Y2MercDCorLADiUZCs7uMqLGHuVAkrwjdUnvB6xCCok2mxJIO8LNA4C00H/qdQq/SqwMC
 REdHAcyz4GCaKAwGoQtgPAwoxCnlOkltSJ0cCJ0C5Oe9gNTmsEFh6bmMO5AKRQHpc9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 95E671F000DE;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635536;
 bh=2vy0hAuOuCXW7SXva45QVyjMadwl3rY17mAXPApadt8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=jhMinbsZIWfSfu88bXP/U4w/5TeyS4HQ8MV1hj+br/kAOxp2ht5ETDTfoWTiYZZh/
 nibFKFvj4sVLKFk1Nb5ABnoOvghdung2I4et1Xltl8Jtj+GPDUzDQdk6m7qrD59IUu
 xzVbQfoFk+RaJwBcH3IqNmwQi8bcCkP40YaS6vjgJ++1CXWZWZ9T/0/OV0M9l3pqWc
 /9bi+ICxrjM5RECoH23feRqUx/dagw0P+dgJbTgvJMOOmju+1Y5coc21Ze2wnGfcTi
 vLt3rqVxRf91hYdagoI5S7x4Yf+kaOFmFzkpgB62ueaxso/90LTd/+yG5WMsgkEX+7
 VJiD2Z68YnHeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D418B5554B;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:31 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-5-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2mPvKlhTawFGp86wAph+fmKDzCZXB+lfLZB
 n64A3vlpfuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pgAKCRCLPIo+Aiko
 1ULLB/9dIfDS1Wokd2J+S2cTbZOa53xGP7kMxaGkWRDNXt3J3fop9u+/woRiMI/G0p+r/lkGSTy
 +DmjBIB1M0Chv6ywz9v/QnAPT3+Z+C6ynNoTkM3Wnxfmco1qJfhW7IBjhBrbwQ59W8Ov1fvtIXl
 u2WO8ez5MbEoWT/2TZeBjgaQ4V+A8yDgvp0qNkFGH4qnnjkwm0ngUtyNxkk9/wlSv9cmevMaVgT
 AgmusLpja5B/YMtXwyD0kJYAJMEtwasvHfTwDv3PLFvyk9twtubki9swpkzQWDaCE/nkAG1JupA
 IEt96QU22SOa8j2JR+izzyOXLJGUCzHRw52BQX4TOwCP7qcj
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

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3


