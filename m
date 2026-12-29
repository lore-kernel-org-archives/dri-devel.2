Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86BC606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lD1/o+Dl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7687F10F203;
	Tue, 29 Dec 2026 01:32:15 +0000 (UTC)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA8C610F203
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:32:06 +0000 (UTC)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b9b78c0fffso3662676a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798507926; x=1799112726; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
 b=lD1/o+DlRk6z2jvEtTAw0monIdMyuEa2g4y+twKA/M1z6OJJk2jAX1vsuPi6adtUUm
 5WJmbDDxq8rWSJM/m71twg6wlQyS/pS9OtrjaAcaKovaheBvBEap6xbGgI/v9YEsFugZ
 riJVjHz9qU7oz0U3JfH90u8gXf/IlTSYbdgOYOwnPu/p1U1+usIcqpKE6HHn4Vy0lZT8
 N+PFgObimdYPmu8UpIVto83jO/thOItwKPLjpux3ZLjZynGm3ii5ZDBFyFRlRKmQOV9z
 mJoXutO9YVDZ2wfUuDpggIho06lXzzpunbtDxRvJoGpugLkGeDxurHCaiyR4HZ4qns6M
 72Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798507926; x=1799112726;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
 b=MbjsPf3S7s9mn2QinjSEOsVjcSTGMt2vqeh1j1+QX6YzllRJjIeN4T1k9L4EcouYcL
 t6EjqO01inPIU8sF9Doz+iv82Ca8KHK3g1hmWfdHkwpgYil9lDoQzy6GEk//+ZXbbWeY
 72WM0vvQRLzJBO7ejJwnTrJmA4hGXU1mIUpQlsXG0Qdn81ykcHVqN8P1wNt7zGdnqf/N
 qv3klTMcVXuLCfLK7qY2W53lO9jeMiukYPffMF5ZCtFaFp/WezIyU9nXAHPeFhnducob
 almKihRou1BqobLqly2UCmGAXxykA+UPHFOr2r/FPo1X9O7EPWBpjaD6I4SbcXkk7xYQ
 WmQw==
X-Forwarded-Encrypted: i=1;
 AL+hErFaNId5AO3XX+PtK7KKNbJUqLz1ua/qQkQwEEK7kLfng2kPDBcJII8hl2f9XiRxTbvWMHcoJ3lDPMg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEg8YRpBx5G4vIHb+/6SI0G4EMZqUhtt2QKxxvvL8opqX0jk2af
 +7eBN+Ba7Ew+djwMJ3sDa98Lg1uczbcoLUtCnjozLBOyE6nYIFQ1gUiv
X-Gm-Gg: AZFdTZf2gc40yyKBzYM6LbC+qrpRZiBMQqXmoEF9/l363HNDs38/vTEXfzHXCnKVflC
 lDah2yk5mPFe+iAdszcPJUxgH6xxpATSBenLnmQmoYGAnBBM+BrYfcmJQZ8/hJ5fBbljpVbp8LT
 z8MxQmTc56HyRXv4SlR50ek7fIA9+QrQBp2RliQBSSZKBLeQzCmd5Plh1nQgy1/ry1sW7xAChqx
 BoqsyweHG1bmDhhWuGXMZUjvLvNg6ZJqhx16s9ILq94Br7knGEwphmba11YY6p0spxE8MSBgEPn
 hmp28fjiw98rOztFJ8fjyoOZ2gS6MU+dvlV3oZeaDPAzPT6dSOXmXHwITq1bgDnmaal5rlmZaHC
 G2BlNGi0VnN7SIGucrUdG0PLN6CpSb0Y8VDFujSwTXAMuXvpMd5hWcAkIKUiPTmZ1LQfnvewpZw
 +ZVJa0Tsjd3gOYJI5U8JOq+JlEQp4jispHMt7ii+RSHxFmy7qw4NHJXLLLDkvOylJozDS3NLAyi
 aA6uT83cZqlxA7vJJPhsRRiNy3KEoj5D5GW5yhz8leH720wYktGnktwYw3MZyEehWUS5BkUiewj
 iDb1M5gQ7pKl4G02Ut2wj32BDZCQZ5MKY7qH5urWlk7PG8gtKzIvZAR4XfOsExnA35mbb7wSF1+
 mRJfs1AiyVgXYNY7fgje/BWsOjuI48o90EFgTqrZP
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id
 98e67ed59e1d1-3bbbb8e34a0mr12578371a91.59.1798507926091; 
 Mon, 28 Dec 2026 17:32:06 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7aa48546sm24930622a91.0.2026.12.28.17.32.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:32:05 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:41 -0800
Subject: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu passthrough
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=EwhX6AbSkwP8Gzx/R/qQG6xo7pFLTwgCd1u34xm3enU=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2v8h7op3/7PrUi7PPTskklZo7vGPcFv6iJnlAQ0
 Lk2cWJORykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEwkVpiRYdO2ZVZ9e5a6ZS+M
 YN/226B+s5yIOQ+nv8zC79wvuOv/xTAy/Llk1/G5iSEvKLQm7BLb6l86viL/Op+K+cvccTx2xkm
 dEwA=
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

Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
fails with -EINVAL. Skip iommu_map/iommu_unmap instead.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/misc/fastrpc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa..f2d450e03c7e6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2694,6 +2694,11 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 		return -ENODEV;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return 0;
+	}
+
 	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
 	if (ret)
 		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
@@ -2731,6 +2736,11 @@ static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
 		return;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
 	unmapped = iommu_unmap(domain, addr, size);
 	if (unmapped != size)
 		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",

-- 
2.98.0.rc2.307.g244b56dba8-goog

