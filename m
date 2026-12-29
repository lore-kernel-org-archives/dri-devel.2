Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E66606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIE04a+a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9564210E7FE;
	Tue, 29 Dec 2026 01:32:29 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC84C10E7FE
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:32:03 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso2296459a91.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798507923; x=1799112723; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
 b=UIE04a+aLkgES2EDgxjTx/gIQ5nQXSQfEvAEAXjtDMGcpQNbT/Lb4xlnM8tgXhqC9F
 cM2h0WwLtgfonVazSHouwjcnyApde9laaC9Dfl7C79Aqh/fEDJHpJFGWArolw3/Mmjev
 ljXlLpP2vrPbbUnqpuh1BAAs0IxHiyIxPjsxmz5D3wvdarAW5HG0RscwPpE+qaYp7Umb
 LNrDmywzYjupiLkH5DXRC6frMwzDQPYTwjVxxi8PDiz9xfQUkIPMWReAWvLmGABQhV0E
 6U40szCvy1Ze3VUBBtoVYXHPnEKmmSYK+RDAt3M14+rfJ1v92OoFbJg+BJhY7Ptuse34
 aOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798507923; x=1799112723;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
 b=VAxg5BX4ImEpXrkxXJwCl56SO3sUmrTBq6dUSYzMab9evPbw9V5K4rB6oIgmbhBBX3
 /0YHbJywxPYJgW7tXSMtBFK+9IR4KrKpR1pUhCFiUt9d1wsx8uMsQ5TA4TTW68f3/bzW
 Ow/inQsvytjYmRtwErN+boEApQinjA3ml6iIPP3gKe6r0bMWFdBuojB8YApi9DnF3siy
 qDSd1G8hqW9bjSsRSJsMXU2F0HKu+F9Ff/eEGxdeyNixtcD0xwV87FrUWfJLP3ZyC0DU
 ixO4r/yDcDmSSNgs7iH2qp2w+2OTPKvaTH6LyPWvKbu1aIp9YGIu0aTDDIxpxAV/KOb+
 Z3fg==
X-Forwarded-Encrypted: i=1;
 AL+hErHndohM0GVU3nFls9+7B/8pBkpGHP+PLRKxzZTlqBVKYL6Q1OXgBNI3FgyT/zV8i9W0UwCUi7v797o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFShX2+chvB0eepSvx5apdusnz+xM89MWr3UyK0gAc2CN/SfNwe
 TcW4TnOgxyq0DmwNOqRgzbk/Mhpk7f4yhbMGUruoC19LkUZwVZMwFDaV
X-Gm-Gg: AZFdTZcgt3g6ixowUPsXmdHNG30TSANTasDFWWFauVTMMyTy0G7S1P2dKWYqV03vnjM
 2TfrnrhcMDz2YU18Ao4+cn00l5TLJonjDVKOU2rOo2aOEGG+ykFgfc7fsPncULdd9iJGd3p54z/
 nINCuYfXy8ddoA56bJquwj3mSIkoeKAyy05n2YnuVituX7WDUKZISuwNUO17KCDOS+7kSmeTqz7
 FWcKz/7ADioo/YGz6254X3/hl/Fx6Y96+QXQOyYUJQkUldNya+NnGwHHENXztYXltfYZkk+xyB0
 URhE3r5BVgdLdt9YFB9SxJyHQrSnKCyvfH8ya7Ey9/7sqVmEp5Inmq9pELMGVKAsSUoH+qbhPgo
 f8OsV9QsiCQLonvkkCz/slwGdzfbyhuS7TErTIBfhCQQfB32fKTCGiC5bEDQ9esSkEPqaRsDT4a
 AewJHjHxwq50CmHSy/SsP0+QGubGcpMVRrw1XrLGQw8R26nP3AdeBqFOmkz7681mXYy/yJuWLWz
 80qLQvXAMwZaPoRX+vykYlfairV0oWoq6f3aFjPqcd9PSH1rWxyI7P+t3XWPD6+AxlbOe2ka7bp
 1ye7T63rZ7f+JvvdMlA51Ks6ffg13gSeQkfQMAF562f2gOvPFb7tZjUOyz+TjvDZT+08dkXamTH
 Zj0wJaTHoztH1vycCQ3AbbUJIOSqJboRNRUw6yqqXFg==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3bbbb7d25aemr18065984a91.41.1798507922998; 
 Mon, 28 Dec 2026 17:32:02 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7c841951sm44145707a91.14.2026.12.28.17.32.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:32:02 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:39 -0800
Subject: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5463; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=0a7BW1k2as088lW4wGdpln85CmPWVbuWEsQCbhkIqMw=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH231ivo5Pw48Syo+PYsmfVuN2oe8+x9mrjlTsRJZ
 47T/k3CHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARf3FGhmt39s1c3jfDUSb9
 detUY/7Q8Ncuu17Nj+477eBRe1lceBUjw+2TOsdENWRSn7bs3ZsqsJq7NdQph+PatdbIE2b/+jh
 4uQE=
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

Make qcom_pas_ops.get_rsc_table optional and add
qcom_pas_is_get_rsc_table_available to check for it.

The callback is NULL when the SCM backend is active and lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. Because arm-smmu-qcom uses
qcom_scm directly, export qcom_scm_is_pas_get_rsc_table_available for
arm-smmu-qcom.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h       |  3 ++-
 drivers/firmware/qcom/qcom_scm.c       | 17 ++++++++++++++++-
 include/linux/firmware/qcom/qcom_pas.h |  1 +
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 5 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 7fb3eae7cedd6..ebf3df9821e72 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -178,6 +178,8 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 		return ERR_PTR(-ENODEV);
 	if (!ctx)
 		return ERR_PTR(-EINVAL);
+	if (!ops_ptr->get_rsc_table)
+		return ERR_PTR(-EOPNOTSUPP);
 
 	return ops_ptr->get_rsc_table(ops_ptr->dev, ctx, input_rt,
 				      input_rt_size, output_rt_size);
@@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
 }
 EXPORT_SYMBOL_GPL(qcom_pas_is_available);
 
+/**
+ * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
+ *					   retrieval is available
+ *
+ * Return: true if qcom_pas_get_rsc_table() is supported by the active PAS
+ * backend, otherwise false.
+ */
+bool qcom_pas_is_get_rsc_table_available(void)
+{
+	return ops_ptr && ops_ptr->get_rsc_table;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
+
 void qcom_pas_ops_register(struct qcom_pas_ops *ops)
 {
 	if (!qcom_pas_is_available())
diff --git a/drivers/firmware/qcom/qcom_pas.h b/drivers/firmware/qcom/qcom_pas.h
index 481343669e1da..12d535fd32179 100644
--- a/drivers/firmware/qcom/qcom_pas.h
+++ b/drivers/firmware/qcom/qcom_pas.h
@@ -15,7 +15,8 @@ struct device;
  * @supported:			Peripheral supported callback.
  * @init_image:			Peripheral image initialization callback.
  * @mem_setup:			Peripheral memory setup callback.
- * @get_rsc_table:		Peripheral get resource table callback.
+ * @get_rsc_table:		Optional peripheral get resource table callback.
+ *				Backends that do not support it leave it unset.
  * @prepare_and_auth_reset:	Peripheral prepare firmware authentication and
  *				reset callback.
  * @auth_and_reset:		Peripheral firmware authentication and reset
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..7771610401e6f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1014,7 +1014,7 @@ static struct qcom_pas_ops qcom_pas_ops_scm = {
 	.supported		= qcom_scm_pas_supported,
 	.init_image		= qcom_scm_pas_init_image,
 	.mem_setup		= qcom_scm_pas_mem_setup,
-	.get_rsc_table		= qcom_scm_pas_get_rsc_table,
+	.get_rsc_table		= NULL,
 	.auth_and_reset		= qcom_scm_pas_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_scm_pas_prepare_and_auth_reset,
 	.set_remote_state	= qcom_scm_pas_set_remote_state,
@@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
 	return true;
 }
 
+/**
+ * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource table
+ *					       retrieval is available via SCM
+ *
+ * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise false.
+ */
+bool qcom_scm_is_pas_get_rsc_table_available(void)
+{
+	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
+					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
+}
+EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
+
 static int __qcom_scm_pas_mss_reset(struct device *dev, bool reset)
 {
 	struct qcom_scm_desc desc = {
@@ -2846,6 +2859,8 @@ static int qcom_scm_probe(struct platform_device *pdev)
 
 	if (qcom_scm_is_pas_available()) {
 		qcom_pas_ops_scm.dev = scm->dev;
+		if (qcom_scm_is_pas_get_rsc_table_available())
+			qcom_pas_ops_scm.get_rsc_table = qcom_scm_pas_get_rsc_table;
 		qcom_pas_ops_register(&qcom_pas_ops_scm);
 	}
 
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index d80aa2b43def8..1d922826e612e 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,7 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+bool qcom_pas_is_get_rsc_table_available(void);
 void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
 			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e978..e1d08a062729a 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -60,6 +60,7 @@ enum qcom_scm_ice_cipher {
 #define QCOM_SCM_PERM_RWX (QCOM_SCM_PERM_RW | QCOM_SCM_PERM_EXEC)
 
 bool qcom_scm_is_available(void);
+bool qcom_scm_is_pas_get_rsc_table_available(void);
 
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);

-- 
2.98.0.rc2.307.g244b56dba8-goog

