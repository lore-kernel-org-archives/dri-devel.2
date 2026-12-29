Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77D2606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpF5tqV2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3384710F02A;
	Tue, 29 Dec 2026 01:32:15 +0000 (UTC)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA80510F282
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:32:08 +0000 (UTC)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso3902602b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798507928; x=1799112728; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
 b=qpF5tqV2vC0nH66dqQceWdDwEoMi8uhTfQ1TyUcYJEHtDjYv/XwuizTpp4wdEnh1x5
 Hi1n1VHEpOeyJFdAm+Wa389wBLXEl7nVuxjBMfT0Hvq1hwLBH1iMpUMbNvwtBLrdrfJ5
 HO11sVAHzTpvkgmMr1oHRnhhFJ53mQRWoY0PInXc0qXrbCLXY30tA3Hm73e2/HfnxWxn
 aQU7eBpdLL2JmUQpk4vRY8xY9P8EwkTxCvrFhUzHEeifkPtUlaH3aYWHC9emv034q288
 rMusHetAxqWMrNnMXyTN/+M0UbJvLfNUr9D+KHpgBUj5Xt+aCy9Y1PGjopSXlHBVI781
 6bIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798507928; x=1799112728;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
 b=lrTnaT5Eso1U4kwBdXD7QjJ7V25anXaScGjoD+RLvHZfBEl182UfoIVFV0i3Sttlu+
 YrpG1eorz5tHIXdPuMIREyuKqJMNEDdQa5GQBHo+JsGbIjKuGpOIUdaaMOqUaPswK50R
 Sp5maNcxLsk+ZXv1YscxrVNb+Z/lXk6S9UPcH1HOOKW9FnAZfrg1ujeviZGyOVOTOg6F
 f9T9gvZk5AtV8DxXv+ONjlb5139u8avtv/tBOSpOh7mfiSXfwnK+eG5q8NL4hzVHs4iC
 cxKebDEjU3ZxrymcWrs4QptUrImQLQalF7yIZyOjL1EyL2vPqCJT/qUSiyEJ7xP5tKq3
 9Sug==
X-Forwarded-Encrypted: i=1;
 AL+hErGH3LViIbs2VLY6CyPt7Tenza1BmoMxLuBOeCNxZrEanvpkt3OanJFXSVOxLKa48jl9euZTf7DC/I8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEY8cNs4ZXPlmJXic5YtghFc8Ou7Qy0ZzoiVqpcYLeIDc8aZB18
 OTHp25oGg/ffY20nLABy9yCuLjM301i1Y8d7JCJXWANGd7r8E8Ga5f2e
X-Gm-Gg: AZFdTZd8mG/R0AO03nSru2BSzMXWb3DW4Vj+Rafb99+uQApT9Bta12koTEvVfjAfo4j
 gn3tnntrwM3ua++QewvKiGAcPgGzyHp0XC30OUkEY/VzEcU5L9uvF8TRuUipN/a4uZGCbwKSMsb
 RyOhQ7CsGYNV4TgdmlPmCDDg6dTpvGoh/X0W2Dtb6VLmLMqN5NXTJg+YxuvjfnWFiFGyL0OJxh2
 qSt1Ark/Up4yzF0hW8rerV8N+zmXucYMnsImB7RVS0JFrcuFwsMmPhfncntaSBX6emgsnD6AxuW
 KLfi4dB7KgmgaOQpQGrEVNXKODAkFt3ajWgWytC61hMSRJS6bqaZfGm65t9t64vWYwFAF0cPlik
 ZjdP3XG0gD8HEmfF2muOkSBkuqoF4KNgdfy+24/EhmdMkugh+DW9BOlPZ7XEEGdsJXTPvwk7rti
 6rZyfcnS7sfuh0wQ9R4uiMRKy+YOW9CIadSW7IU6Ppwijt2fVnbjLLJd92wmeL/RHmtxpNULESC
 +Gmzv+rIczHVk/djMcaMl6EyE4yIg2M43x3W0L0foXVu6W8tzZAQ+WqS7Ww1a3Uf2tzT6p52wrE
 Zw6C46sKgEkoG2uWgesTAYW2TO6FQphF1beti+k1wTIg9F2Ys0pF8bsnHVn20VbFDAdMbjKL+o+
 n6PXFBTmZCJqTGHCeUZeslqWO3kcyzZx/iva/U1lY
X-Received: by 2002:a17:90b:2dd0:b0:3bb:7ff4:1e17 with SMTP id
 98e67ed59e1d1-3bbbb4c8c65mr17363794a91.38.1798507928053; 
 Mon, 28 Dec 2026 17:32:08 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm43685263a91.15.2026.12.28.17.32.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:32:07 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:43 -0800
Subject: [PATCH v2 5/5] remoteproc: qcom_q6v5_pas: get_rsc_table is
 optional with iommu passthrough
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=qAMM3umUTWSfeboUk81eSGO8Cxay6LlGHWcZAaTZaXQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2COyym2bde2yYzb5pFMe+Nd7rrQp8d/22w01B8P
 7f5+pznHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARxVBGhnXWF1fa1+/nOfHG
 TGfi3dvhNbmJ/s9YpTNucr2arVXH/oWRYUPKTel1Gkl930TnfbRYMEOzmHP1ymrmPYlKmqZ6Lx5
 pcwMA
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

When the iommu domain is IOMMU_DOMAIN_IDENTITY, q6v5 boots fine without
get_rsc_table. Clear rproc->has_iommu but keep use_tzmem.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 50c454ba466f5..a54a5fe11afad 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -953,8 +953,15 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	if (rproc->has_iommu) {
 		if (!qcom_pas_is_get_rsc_table_available()) {
-			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
-			return -EOPNOTSUPP;
+			const struct iommu_domain *domain =
+				iommu_get_domain_for_dev(&pdev->dev);
+
+			if (!domain || domain->type != IOMMU_DOMAIN_IDENTITY) {
+				dev_err(&pdev->dev, "PAS get_rsc_table required without iommu passthrough\n");
+				return -EOPNOTSUPP;
+			}
+
+			rproc->has_iommu = false;
 		}
 
 		use_tzmem = true;

-- 
2.98.0.rc2.307.g244b56dba8-goog

