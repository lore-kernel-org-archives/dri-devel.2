Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E420606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPsPJ3tN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B971010EB59;
	Tue, 29 Dec 2026 01:32:44 +0000 (UTC)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB90510F271
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:32:07 +0000 (UTC)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so2391062b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798507927; x=1799112727; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
 b=IPsPJ3tNwZUAGFpegvi1n/mknpNq6R+YZcJUYAqL6w8ITprexNHaGrJdPIdpirquwU
 4bW5J0xN1VvQruC1/8w9h2vrGA2dGKR9yig4xx1YBa3KKx0Y3z2t7uqXlFPMXniNzNkP
 wepyw9rfSSlyp92el9LFtMgQv4iXtErqdwUdc5uYa3vC2Q2Ig3D2Cd632kZslbbFawaQ
 rVRmxzQYYQXFTH7Ac9teQ641794f7AkyjFwVUd7cxcmO4wa/M5i4uIuYWv2Eiqpzo8qn
 x9icTFFIH+ZctocqfPdKYr6RRY8fpqTh/SdAf2o9UfNwEnBg+TO1iGhqVk/dpO1z8i7u
 C4IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798507927; x=1799112727;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
 b=Gsc993md1WbwhL78uAGWxy1+/DoalKF2Gjc6T3uF7mulwS7wQIbqLQ7L8G79XUt5jA
 Gxl11Wvhi/nLCuIe7dhfmP6oGBTqM6PbPtJ7xlvIRcVjGkfVj6AMIZxNFwajd4QWAYOQ
 jctNLwLAz+Q8UiB0DbDRnJijm2j7JAbICLsFvk5Mnlc1o/UUmsN5koO8sSVIQ3oMa2JY
 5dQ5w3f29ekCGHnoPr1/Mxou9IMGB4YBaeiS678UJPAmwl6SH23PxMxqyM6lupi+hDMG
 n/wAu7eGC1LZqzm3taRcYKJu5wtSmLYwe/QAaJIwvjaDk1qnfO+B0NwmpykIt3psO4I5
 Cr4g==
X-Forwarded-Encrypted: i=1;
 AL+hErEeJKeVQEOW3DljDNkyLiyDcWcy3QWLLdPOEhnoeGvADAmiA7/Oa6OXWwW9Yk2Tl5vOuvlsDxgMWXM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPu0azOPqmGzcVYC8dJVQ2qjxYC7gz/sbMFDWOW5bsIpXRNIVh
 DBlm1nnotxUrNRzUaQLfJOU7Tf3gQYqCmhbFM6yYN6zsvvYzptQqZFW3
X-Gm-Gg: AZFdTZeSERWoQdOj1JbdSd47BFCr5Y4iq6yPwM4FKo6cyIeqaFFhAE2371ha/cd2dZR
 vpo5VUOdWpRUKrXy/opc7yAPFHkwlYebb+TrncJT8LBfNerqxth6uGLMIQ2nJfT8VkMlzG2rWFd
 +I50UCca9X3cErHPB2MgKh5BJcz5pP5UbFeYJguaXucEXYr+J8Ow/UGqIs9FyxwWUj8n1scta8n
 eqXghnFurkb6lV9FGmHCMdBisuYZCL59fVu3Yd2YSGL2mUTSGYHrqke92EuNtEIzIAduev0UzvD
 od6UDu07+ZP9Iy5N5zcTkuYXnGUEZjL8QtrYtiMP4EmWg6hpj8Ok1zTfw+9Kvx7NCG2KO0UkquJ
 3V1vtKge8Slm9tKdjxLITuZ3ZGqyh/KhSxbio/L9qrU5MuCoM7+zeMR93tjWX+jtBfEx2h9Q8BB
 rj2sP0nLw8IlzhDDe+Ii27FR/VAuM+M+eYm/FYFjp4Thh32iHSKdQPLYXcUfcuWVEv+XHf+VPtq
 Mye3sj5fl8ZP14Pm/BPZ83solz5i/4MfYNK8D/S3u5n6xVoDjE9qwg4FEtfpZkriPT9H/GgaSxn
 xNLymJZStuoQ98C/Ds6adJbRP+/01zCV0VOz1cGzeVagmYinmWrw4SRURzernKbtRvwdLv2eJer
 NtZ248R54SlEdr+6vp6bQfH3kvN4Ctw7nuv4BXoPu
X-Received: by 2002:a05:6a00:9084:b0:8ef:1a72:f737 with SMTP id
 d2e1a72fcca58-8f274db100amr15085656b3a.54.1798507927066; 
 Mon, 28 Dec 2026 17:32:07 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm21647584b3a.35.2026.12.28.17.32.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:32:06 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:42 -0800
Subject: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1812; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=ydMuu/toVjPU9OZ3qu408Mit7uoP2WHEJ/hDYsMLarQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP3Xs9J+cr3qOKn3S61040OW1kdynZtleA7PYrnnV
 HtVRmRLRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzk2jRGhgkOB1YlTMzY8MJx
 ofjmfdySSo9dD55lz/jnmhd5UHrGKSGGP3w5k98p+TBnOiam6h4VdPvNlbzrqcq8pdc45zFvsZn
 fygYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When rproc->has_iommu is true, qcom_pas_parse_firmware requires PAS
get_rsc_table. Fail early when get_rsc_table is unavailable.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..50c454ba466f5 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		if (!qcom_pas_is_get_rsc_table_available()) {
+			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
+			return -EOPNOTSUPP;
+		}
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1034,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	qcom_add_ssr_subdev(rproc, &pas->ssr_subdev, desc->ssr_name);
 
-	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	pas->pas_ctx->use_tzmem = use_tzmem;
 	if (pas->dtb_pas_id)
-		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+		pas->dtb_pas_ctx->use_tzmem = use_tzmem;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.98.0.rc2.307.g244b56dba8-goog

