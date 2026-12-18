Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EECD606B596
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anLiifFH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5D60113ADA;
	Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5627E113AC2;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 86ABF62230;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635536;
 b=oklJ5eM5aj4Y9DzZ11+8O8GMEsF/y6ay+GckRkDJPs4DBleVo4bVLywb8eoP5SzXoj1B
 iXGShpnb+eattKu/NmyYvvDGxOAuHRaiEXqqjHhEACbBjiUgFelds8q3X1a4oQlvL5KzC
 vKcCQ7x6XttQFBIRv77NilnAmRxPTW707JECMQ6fnyEFbk9I104eRwxpLIU2agfh5fvXe
 RhbZ/pnwU6+dZxzv1JWRE9kA751CUjSVXCV4d10/geeBClItJDGmgWmvAbj8iQ5CsTS2F
 gC2CqHWi3Kk7VsrQu9WjHf/4vK1Kkg2j0dMHzvz3ZPmofShKYiRVafI2zSZGu0T2/Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635536;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=KZ2X3qENhKF5+Ewyv0Yob0cPKoGncsQAWrC4hn8R+KY=;
 b=inxQzl8HUeb3BYJhKkiZytzWEt59Czc4s0CEJAFjABEWVRc3wHq0IJEVlIZ4u4gVIxMt
 rN50f0jJRyAoNePeyZm5TvwwZOADHUpfozujFxm6/3OTGgGf6YS5xbb3Ge6FwU47rvHPC
 zeG8EXaRLZTEagGh6ISAtm6YO1yMyuRNiS+3nN3Jp2X7GF7U3T9lQKjVB+U7oBoLliCzG
 DOyySasaMgk8jFmvmKwHD7Sp0/A/COipDm1aIltvmKTAmqWDDLS8+1qNsAZ5avrAZHuhH
 B8KUVVk/knshshAcMRjJ+Zfrp2NBJ7YOD4pWNh1s82AzAmLY8pqE7VyscK+pQ9vXRDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C96761F000DC;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635536;
 bh=KZ2X3qENhKF5+Ewyv0Yob0cPKoGncsQAWrC4hn8R+KY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=anLiifFHTWfHUCxenKwasD7EIqvrMelQAPMRW1sUoGD//ojuHn6D+mY378WDL/Opa
 XYJI5YnEB4lgCT/aqvFL+DvrS7A/fONZSJDstpZfWUCE4XqtntovlxI0eX2QclKALo
 OEEZGCNXpkZAVaaGIvdArK/ADkMekU21nPvrx12MMTsv3DB40KoPAXV+liPomZ/gf8
 pB0DpmzDGvXyCj3cSH20bYSBhpaqSezo8KmS+ODedK9BjB5Ss8X8+qnppx2h5k2b0+
 +GWVmHiZUoHwayX4Lhs2yZqh/PbysMe+vRXJ9R3zmJsNFQW8QhO/dvm6Wke8pnksFy
 c3mq3D+3+9f9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5127A55543;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:29 +0200
Subject: [PATCH v16 03/70] drm/msm/a5xx: support the GX and rail power domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-3-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4894;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wkZx0LCRpKnDMPE1sniD+Y7Gmv6TfL1AjxYdz0K5ziU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2l2D6f+FeN3wUzFosaVaVqjB2MbomH++iHS
 BqXvVN8dwSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pQAKCRCLPIo+Aiko
 1bGYCACWn0T318BGAW+G1ATaIXOz3M6mIXg7Tc0nWT9S9abihxWQXqJb5fiWO9Cn+BRf5cV+zEh
 jvE27/vyII9uFdo4c418qZRyLC7XDwOmq54Fo17r8U2bnbAbn1QIckQ8CWI7oanle4IGwtB5p9l
 +15l7iB2/y0hdG+lB48sj3PlZklxKxa/TL/oOLwrDpRMGvoseAXNUKNEEVX6X2JuyGGc7xDEBmm
 9P544mptBqQ5kG6cjTOmXYSCzSkFZ/+DswTOQFvbNYtnS+MdW7bb+1CMnN1mTfcAP9wCX/sLrJ1
 7ELOi4/du69mLo/MD4dwA8j6gP1QW/QGOUfmV5XFLcqCJMne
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

With voltage scaling the A5xx GPU needs three power domains: the GX
GDSC plus the performance domains of its rail and of MX that carry the
per-frequency level votes. The rail is the CPR domain on MSM8996 and
MSM8998 and the GFX memory accelerator one on SDM630/SDM660. When the DT
lists several power domains, the driver core attaches none of them, so
the GPU never powers up.

Attach the GX domain by name and control it manually around runtime
suspend and resume, and hand every other named domain to the OPP core
so that every frequency change votes the levels listed in the OPP
table's required-opps.

DTs with at most one power domain keep the current behaviour: the core
attaches GX as the device power domain and the new code stays inactive,
so older device trees continue to work unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 60 ++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/adreno/a5xx_gpu.h |  2 ++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 647628cc772e..d31d11ddd34a 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/cpumask.h>
 #include <linux/firmware/qcom/qcom_pas.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/slab.h>
@@ -1064,6 +1065,9 @@ static void a5xx_destroy(struct msm_gpu *gpu)
 
 	DBG("%s", gpu->name);
 
+	if (a5xx_gpu->gxpd)
+		dev_pm_domain_detach(a5xx_gpu->gxpd, true);
+
 	a5xx_preempt_fini(gpu);
 
 	if (a5xx_gpu->pm4_bo) {
@@ -1383,12 +1387,23 @@ static void a5xx_dump(struct msm_gpu *gpu)
 static int a5xx_pm_resume(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a5xx_gpu *a5xx_gpu = to_a5xx_gpu(adreno_gpu);
 	int ret;
 
+	/* Power the GX domain up first when it is under manual control */
+	if (a5xx_gpu->gxpd) {
+		ret = pm_runtime_resume_and_get(a5xx_gpu->gxpd);
+		if (ret < 0)
+			return ret;
+	}
+
 	/* Turn on the core power */
 	ret = msm_gpu_pm_resume(gpu);
-	if (ret)
+	if (ret) {
+		if (a5xx_gpu->gxpd)
+			pm_runtime_put_sync(a5xx_gpu->gxpd);
 		return ret;
+	}
 
 	/* Adreno 505, 506, 508, 509, 510, 512 needs manual RBBM sus/res control */
 	if (!(adreno_is_a530(adreno_gpu) || adreno_is_a540(adreno_gpu))) {
@@ -1429,6 +1444,8 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 
 err_suspend:
 	msm_gpu_pm_suspend(gpu);
+	if (a5xx_gpu->gxpd)
+		pm_runtime_put_sync(a5xx_gpu->gxpd);
 
 	return ret;
 }
@@ -1465,6 +1482,9 @@ static int a5xx_pm_suspend(struct msm_gpu *gpu)
 	if (ret)
 		return ret;
 
+	if (a5xx_gpu->gxpd)
+		pm_runtime_put_sync(a5xx_gpu->gxpd);
+
 	if (a5xx_gpu->has_whereami)
 		for (i = 0; i < gpu->nr_rings; i++)
 			a5xx_gpu->shadow[i] = 0;
@@ -1848,6 +1868,44 @@ static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
 	if (config->info->revn == 510)
 		nr_rings = 1;
 
+	/* With several power domains the core attaches none of them */
+	if (of_count_phandle_with_args(pdev->dev.of_node, "power-domains",
+				       "#power-domain-cells") > 1) {
+		const char *names[4], *perf_pds[3];
+		struct dev_pm_domain_attach_data perf_data = {
+			.pd_names = perf_pds,
+			.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+		};
+		struct device *pd;
+		int i, n;
+
+		/* Every domain but GX carries the rail levels of the OPPs */
+		n = of_property_read_string_array(pdev->dev.of_node,
+						  "power-domain-names",
+						  names, ARRAY_SIZE(names));
+		for (i = 0; i < n; i++) {
+			if (strcmp(names[i], "gx") &&
+			    perf_data.num_pd_names < ARRAY_SIZE(perf_pds))
+				perf_pds[perf_data.num_pd_names++] = names[i];
+		}
+
+		pd = dev_pm_domain_attach_by_name(&pdev->dev, "gx");
+		if (IS_ERR_OR_NULL(pd)) {
+			kfree(a5xx_gpu);
+			return pd ? ERR_CAST(pd) : ERR_PTR(-ENODEV);
+		}
+
+		a5xx_gpu->gxpd = pd;
+
+		ret = devm_pm_domain_attach_list(&pdev->dev, &perf_data,
+						 &a5xx_gpu->pd_list);
+		if (ret < 0) {
+			dev_pm_domain_detach(pd, true);
+			kfree(a5xx_gpu);
+			return ERR_PTR(ret);
+		}
+	}
+
 	ret = adreno_gpu_init(dev, pdev, adreno_gpu, config->info->funcs, nr_rings);
 	if (ret) {
 		a5xx_destroy(&(a5xx_gpu->base.base));
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
index fb05f1ca3e81..42dbcfdade46 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
@@ -14,6 +14,8 @@
 
 struct a5xx_gpu {
 	struct adreno_gpu base;
+	struct device *gxpd;
+	struct dev_pm_domain_list *pd_list;
 
 	struct drm_gem_object *pm4_bo;
 	uint64_t pm4_iova;

-- 
2.47.3


