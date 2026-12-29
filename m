Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A54606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDcswRty
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B449C10E2E5;
	Tue, 29 Dec 2026 01:32:36 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2043310EB59
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:32:05 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8f22638ba4dso3930770b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798507924; x=1799112724; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
 b=XDcswRtyye7bYpN89FvTO3ffFUNE9lRxq30TbMI8Z+iC5SejB2qs5NrqI02gJDSn/B
 G5SVe0BDaT3wkf3NTjKPhHsH/plIQ1ZDMw8A2uwyIOIH8a31PU3Rm/wClAA6dPA3lm26
 D+RMIuy9yJZ7fq2KC3ovLsSxub0ikmvemfq/8uFhr2DNy8jqsfoSkyPfvGBi0VwHtBek
 o4bxKdvZwWe62OvceRRhdxGnsXUVPAdAPMSb3NbTmVJICIpDVKcLQIYGaQYh7Tbsiu13
 Tc0zBwawfJkLBGgZU5Lks1l19P3knGn7TOfYYly5tFUmzPzn2s2lvZNbvKraWEP8D7J2
 /jqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798507924; x=1799112724;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
 b=Y1VaUYl+yI7PTiG20WCpus1VhsRVhaoXNNZ5HIVPL/xucmJ8zMOkXVvtgl9BzgVrTi
 FzlALcgnfiQyEzTPmOscvp/zgzJp3kUaaIKANhmFTRq6hiN4aItsP8qPw8BvLDAqS3dY
 IQTFcqB9Z6L/nODr9qO/HASTFNNGUA4JQRdIvuk+ZrXyuw2BjgLM4FCYQfMdQEZ/9wFh
 lA14W5kC2bajC8ecSwpxs6y1aQePZkPQu31tJZyt6jig2lJvSUNaPy9MC7piCLmwMNkW
 de17IdME4oJ1y43gfmM61Cip2wIaHBmNmdTHKz6QYu26DxqvpcpapKdcNaxRPpEx3+uE
 3xtA==
X-Forwarded-Encrypted: i=1;
 AL+hErF5dLSPYa+4XkLVavFjML9LWCfl/mT0PRMjrpdqeeYkX9YVuR12LfJ8ZHqJ4m+hDzjmHnLi57Yc/MY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElgutZGPrJcgdi4sYvmpruEqMWZBKT8R557Es/r8xg7xvEQmAp
 Vnqs0K4B14ej2Eu+8WmQ8/lGESQ01C6zrktcH/AF1Ecmli1mXGgJoyHr
X-Gm-Gg: AZFdTZcwEzgMLjFUaTrWWXkaJ+VDL9mpZTE5SKnZT2oy6Sk7MbgBJvf03ggBCXx/9M6
 r4ak3V7wHRojBz44/OaPAcFFo2NIkBzNNaUc06Z9r8GcMuwptcp0EmpPZLu/SeuzEQ0dDOB4NRS
 eR9Y3n0biFyJuUMOV665DLHL00CH8nDcTPPX7m3KBbwpdts2fRLJLNnSIqZE4ecYqgBf2dKGIgm
 npGVoFSkNTz14ZW2PdtZfSjLpb8IFAz6JVAAXrgXz2zYBZ++xKs7Wo1rMGuDGDld5qjA607qcz0
 W5dpWvDG0YmpY03r/b29NvbNK+wVouEPULwO02C6vTl3Ah1iadRCkY9Nue/NDy435CeOBtJOh8W
 Jf8f4CgPEYQANg+ASnK/G1FGuZw/AT9rQ/vBNBos56msx3OPu14AkzjB1tLkZl3b6C7IBPwKoL/
 9u7wF7ibpiDhtGMqXW/m3bVuPXtNtqSBpFS3TLvOBvwC2w9uW/+cfrfoP0AKtvf7PLrDN76kso+
 hitZ/CAvyae0vJ+s/uOQ+QYwIPRwh06jG0VfbuHEp9S3JXxRVmM1QXtIkDOJiJlmeHFfh5Pi6CX
 jyzPZDk/ac1J7ydwMPIDn5EJ7W708rjyKMnL5aDANjcBzjZ9OINaI9uMtaxDkTamJ/7oQ6ojqPx
 xnclYz55RFOr4YWWw4wAwsuCV0YIKiO75IPyXPAgL
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id
 98e67ed59e1d1-3bbbb7c5becmr17001731a91.47.1798507924351; 
 Mon, 28 Dec 2026 17:32:04 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm45264810a91.5.2026.12.28.17.32.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:32:03 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:40 -0800
Subject: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH2npjcqlGlaZLUd/OttsjL+5s9zx8OfMf2Jl5dnX
 Mcb/HVyRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzEx4uRYXfDYq6jU0+ukVxl
 Ou2I9qol/c3yBt55Wc1yXTGZyyf4rGdkeDLZ5vn1dRsX7pZYG37Kf/uvU6G2B0Ik5hd+dxHc8G1
 eOjsA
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

When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
choice but to fall back to IOMMU_DOMAIN_IDENTITY.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c..3a743ce3d89ce 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ }
 };
 
+static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
+	{ .compatible = "qcom,x1e80100-adsp-pas" },
+	{ .compatible = "qcom,x1e80100-cdsp-pas" },
+	{ }
+};
+
 static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,eliza-smmu-500",
 	"qcom,glymur-smmu-500",
@@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
 
 static int qcom_smmu_def_domain_type(struct device *dev)
 {
-	const struct of_device_id *match =
-		of_match_device(qcom_smmu_client_of_match, dev);
+	if (of_match_device(qcom_smmu_client_of_match, dev))
+		return IOMMU_DOMAIN_IDENTITY;
+
+	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
+	    !qcom_scm_is_pas_get_rsc_table_available())
+		return IOMMU_DOMAIN_IDENTITY;
 
-	return match ? IOMMU_DOMAIN_IDENTITY : 0;
+	return 0;
 }
 
 static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)

-- 
2.98.0.rc2.307.g244b56dba8-goog

