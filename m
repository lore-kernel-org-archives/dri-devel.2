Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A865E606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM7XH4jv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F2DC10E7FC;
	Thu, 31 Dec 2026 20:31:29 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9183A10E7CD
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:31:22 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so19531494eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749082; x=1799353882; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
 b=JM7XH4jveOHgaPCs64qI+oCl+15incoyAZq2h2O76aalCGwW9DtlDKLq1lDgcVtu2R
 dUNPGpJg3hBCh6kPJ8VczKFTXsbe3ofW6IpVAbDqo52ynbBOipTZxUsz8vzhSqmLh2oU
 zvG40Mw7pX+N8P+3uxIeJqXHS7XuzfqMnY1Rf9XqR4Hm4dSi6Ip3B9t+gIt9ncGAbP+s
 NbZMpGdDLG6CjJNieX996v05f1BihX88aUpzq1N8gxicmTov8CAYC2sPUI1SgPZCin1K
 FVbiybaGpDwUiKLv395oNQoaU7mSaktTqAOpHNYLOYOpXA2wCGfeAyOLLZblqBv4XPvm
 XQRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749082; x=1799353882;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
 b=Pe/QduXBeknmMjvZGQ7qWu91SjeuDCuEbz6toHUz9h7shAbTRzt/L7dYYfgzUYwywT
 xBFdt5vmfCsNYmWokjh/c79sOHUZTxEIM20fSdK6cPEH9QnMWbN06OjDUCgcu1hQS6c8
 MXBlnHLek6cQzYFTekKmu92E48fyAHR/EgysOAqmwBuvn52rWHzFScwpgWxhTTY9+BuH
 ZgM50bgqFwAkExbJJ8dVKCQGNc0AQuCpzePN/YuloiOi6KEzXh5OY0r+NgHF1noZf8D8
 z1MgAmRF9RrYiHQQuro/OTIIfKaV77rWLA1oQ/5ddmqajFxTG93zalGfqK6aPR94/h0D
 w2bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFm6FJ58fkI9NXwwBeZ2kdTFmq0q/DavQ8DhrfFch24uRhTvSF8LRvgK/UbwGqIHeg9I0xKtePbZ9I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG8ltqOMODR9GOI7NO0nuS7o3fSiBSUoQDRoWfzDcDYpyLgnh3+
 x5HuJZgJ2v0BP2L2sNMk+61fEAabZVsKKtj7Xnmo5hnKgXa7nw3Ppo51
X-Gm-Gg: AZFdTZc/PYkPRtP11m6wZDcgeD1R3dnc595E9uZQbgY9ELZUS4zGTJxjqhsXkKKua9x
 s1QA6VLmFlcjWH3FXAq4KIVELCRuxAoQRMLNsd3vPSg9or8OrQITbylUB7QND4spM8vPJq8alnv
 wqJ+RDqqE6LFAj0AfttCxisilWMPKjoI9UsKDHf9SQKsAiWKJX1YorQZ/kB/YiiEV/mNsVFluJ4
 mzijJsWzGlZjQWeX8vx7wtm58M/bKa2sLAd9znnuqQQQZQ6LwZXQ6i/J5kOPYDyEsOalYhxMyyM
 4XCWnznWMRmK0rIVUE8k9YuBZoIM31WBcoU3vIAeVjBHcZU7lrDsd5Cm7SIK4XVriusaztP1f8X
 gpRce6oYL0EJiy+A0m0O6Itotj/jdBsIRnBXXnh2F7vq1iTf73RUjMrhlpTLH8noFVX3Fzecm/V
 0+7oRv8KqWSZaIlkbL8ZtpC+IaSZWs6xQ0v46ZbhiCJqV7cn5M7vvY8UZVfqFb6csH0hztKOgG2
 QIhx30xjQJSkZm7TDZV+n22ccsOOaJwr1RV8eo4TZVW4MEXH98/tsWC/oz17OWsnySGE9QpEhdV
 A37EzFGXMimnizU7DdGKjD5UWCUAI+WoQ5g=
X-Received: by 2002:a05:7022:28b:10b0:1c3:7255:fa9 with SMTP id
 a92af1059eb24-1c9b5de4075mr29883953c88.9.1798749081807; 
 Thu, 31 Dec 2026 12:31:21 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm107537226c88.9.2026.12.31.12.31.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:31:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH] drm/msm/hdmi: free the IRQ on unbind
Date: Fri,  1 Jan 2027 04:31:15 +0800
Message-ID: <20261231203115.3228281-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

The HDMI IRQ is registered against the aggregate DRM device during
component bind, but msm_hdmi_unbind() destroys the workqueue and I2C
adapter while the IRQ can still fire, and sub-device removal can free
the hdmi structure with the IRQ still requested.

Free the IRQ in msm_hdmi_unbind() before tearing down the HDMI state.

Fixes: 152d394842bb ("drm/msm/hdmi: fix IRQ lifetime")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d06..c476714 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -252,9 +252,12 @@ static void msm_hdmi_unbind(struct device *dev, struct device *master,
 		void *data)
 {
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
+	struct hdmi *hdmi = priv->kms->hdmi;
 
-	if (priv->kms->hdmi) {
-		msm_hdmi_destroy(priv->kms->hdmi);
+	if (hdmi) {
+		if (hdmi->dev)
+			devm_free_irq(master, hdmi->irq, hdmi);
+		msm_hdmi_destroy(hdmi);
 		priv->kms->hdmi = NULL;
 	}
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

