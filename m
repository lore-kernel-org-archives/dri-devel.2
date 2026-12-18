Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9A5608762E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=invZYvad
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6582A113AF4;
	Fri, 18 Dec 2026 23:12:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B496113AD3;
 Fri, 18 Dec 2026 23:12:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E70EB45F16;
 Fri, 18 Dec 2026 23:12:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635543;
 b=hoDfmFgUMIe9uvpNUziDor/qxGUPZfnPs+aXWcTs3OUuDh3rDGFTfQgCtxel+y/nEecQ
 HL9HdavWdWVTPTEXHLGac6UgePYxMSSUupGcpCNK96t0uog3RPB30WNBNZNaLYDY4ALRI
 sm2Ytu2XO3zuAc6lmqLmbSGPnt++twaJYyg9MDUYj+Upl7tf+KdidIEPmFwn55OvUegeP
 BgLGqK3QhkmDl5UFj9Ej/h69ogFWsSUVkouvyImdqyxNO0WGdD9vyf8MDOoGaUlKG7Nro
 DxbCONqTglgVK0aGVNMz4tBrf4ssWVyeE8wXBE8YmTmSFJ8Bys1GDjkjuEqCZ5wF3XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635543;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=oTJXjrkKqm6luUAoaMTgUEbNWLO2kbzKP+DRbCzjvwA=;
 b=0cmEqcBhPbfQrZzmrP3POyN0AeneSwOZVYHFBu5BA4xRX6gKzXmswuomNnVl+lCBpbj2
 M6eC0eDNuExRw7oB9+mczYDy9emxicDAhBKEU9VFboZGFKlNiiENfi4UbcAjpfa9COUgY
 l0TgntVWW16FtjHF+ad3wOptghxk00uuzydKYzb6XY4XwiFES9VcF+VOZwKIzhdRdCIvz
 QP8mVOz10h2LVVGuRZIy7rRjpyBQyIrWFbQbIJ/5wHCMxv0H+HvhNopVrHpXcMp9dae6a
 ptwxBzanY0mE5v72Cs9z0URpVbVR0k6v66qVWxmgdCYc9fVYH1hKGLLaY6jSw6TJuhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D9F0D1F000E4;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635543;
 bh=oTJXjrkKqm6luUAoaMTgUEbNWLO2kbzKP+DRbCzjvwA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=invZYvadm04KKCa7t8V60DOk9Cl5mSFSJZ3bf3HoxAuUAXyzLAaR50b9e+0PoqyX8
 Ts40wmO5pKwIra2o4gcV+eQMCOJ2V2qqVo6FeS0sXdxoznUflW+zYkJZ6pvDQv5Rl6
 9PwTyh2jdU1LjW+natuFR7tvAAADp9M9BWFod9pS5n+rrlrCIpNZLFOK+DtBxSq+fO
 nDHezlXBkvIvOZunZc/yXam1LiBeEhtuB/Row8uX/yBtaf9ppstyynXacA1IClb9Bn
 ScBP/+1cMOG/wTd78TUeeBJ/IAsW/04k4FqYaIs2hQItj/mLGaUW8cIqrIbtoB8uAe
 3uXUXe3b0fCpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6A8715556A;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:40 +0200
Subject: [PATCH v16 14/70] pmdomain: core: don't translate a dropped vote
 to the parent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-14-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xe8I6x62GaWhz5V5+Q8GYyqfzK5EJsiClfbsEHPov4k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2qhhaPuW0BVQippzJMLfXWOD8GlyM0NYnEa
 xbQ+Rk6ygaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9qgAKCRCLPIo+Aiko
 1VmLB/9UvrhP5lqGADwDjS2ptZNXMZWW9UmSCx3SJEOFQZ0hvQxS92kXvFqi/8snn66iNGP28/4
 x751UR5wqX+XSUeBpW0FCMr1bdirOxawjRuBfvCafyUuctM6khtAHnslJKk/VemqmJdtGlWgvz1
 +CSBNUiA+MNYrV1MgerVX6cv5vwHUuFiUzbQsw5sGQrADTVn3jj+I06r8Gd2dPyliO4Eb5oZnW0
 QgeR4bbbbgkAjrGV8uPfsj9GVd2lKbecnAABLBcrBPx5uQhScn7GjMp91o0hD1KEB40+xudqTEy
 UcdKQ3ub+kT+S4EiTMgXx5LeZ+ObpkMYDtxPKEUriDs/v/q6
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

When a subdomain whose OPP table has required-opps drops its vote,
genpd_xlate_performance_state() asks the OPP core to translate
performance state 0. Unless the subdomain has an OPP at level 0, there
is nothing to translate: the translation fails with -EINVAL and the
vote on the parent is never released.

State 0 then means no vote on the parent either, so return it directly.
Domains with a level 0 OPP keep translating it through its required-opps.

Fixes: a5663c9b1e31 ("opp: Allow opp-level to be set to 0")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 9c362b4faa43..0545d5c68e1d 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct generic_pm_domain *genpd,
 	if (!parent->set_performance_state)
 		return pstate;
 
+	/* Without an OPP at level 0, state 0 is no vote on the parent either */
+	if (!pstate) {
+		struct dev_pm_opp *opp __free(put_opp) =
+			dev_pm_opp_find_level_exact(&genpd->dev, 0);
+
+		if (IS_ERR(opp))
+			return 0;
+	}
+
 	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
 						  parent->opp_table,
 						  pstate);

-- 
2.47.3


