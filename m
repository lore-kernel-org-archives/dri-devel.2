Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B359606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z50Zsvq1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0740E10EB06;
	Sat,  2 Jan 2027 10:50:19 +0000 (UTC)
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com
 [209.85.208.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03B9A10E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:56:31 +0000 (UTC)
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3c50f9a4c51so41357201fa.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790189; x=1799394989; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LRSw36xwb5rQlfC3BEdj+ATx4EgGwjJyUAcwU8q2CbI=;
 b=z50Zsvq1qOXvbt0OhC5JEi51saH1HmITgFDQXMuv4nJcsmKs46X6HxOl/vE6E7CnLn
 4HTmYLWMn6honmz/goyuFH3DHQZOVZpGjOaDB6jknk8CC8Rfrz1RGUhF7JcMjnJBwz1c
 zhSydEtqNNvBYTwTU/3lhtcYjVGFUfaB2Zqt7dXLDwxJFU4ITpuLpMk6vcqpns7XJ9F4
 TDHBoUb0a2xbIRdQ4uUoFXxpuDXNw/ScHI80CmzSu0liiDdz/KSU4xsdkHoCjuwn5NOR
 TH4+PuPhXnkp+pvujGHYF4faWzWejfNrXSJj5zE8+KOLTHTtKuPXxaUzCTU8Q7vdH2aq
 S/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790189; x=1799394989;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LRSw36xwb5rQlfC3BEdj+ATx4EgGwjJyUAcwU8q2CbI=;
 b=tqocYk9pTUMkCDxBDq+QjhJ39gIsIYtTB+HFqaWofcoM+gMtguvF8ECYXzNjNLf+75
 okyHnOxluIuo2UGv4YdLITdcJ5YgK0ShM9w7j5RVZrGzwLjqlbOzdq2sUYCuFeygO88q
 AKqOAB4UN76N/iV4cGPT8EDMAgtX2U/tEcQZ0xxvr7LWTU7ZocfqO3xK8ZTRjhXIS8A3
 4DiL4/buqcAqoobmTC9yKbSFDNqc55ltabrtSgVvjZmnVVK7SERmcEENVhaBvGINwnXE
 TJyVRtSArnJivQJ5u5lWVaRFZhfhtXQ+HlkfDi0My+ddZhL/ChM7CrUfsbY7315gqqjH
 RUZg==
X-Forwarded-Encrypted: i=1;
 AL+hErHR7H8KkL7TvqnAnzr9crIY9TsY1G4vtPa0Sq7VaH9OvwOQF9hnIhFGh9vot3Xj1CXelVjiFp9R+0Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1xb0DnvGmjSc6XrSX+6/Z5Cr0lT4TKO67M/LqLWeCC6rMWBY5
 wYckKdyjTQJHEYYNImQJ01osdvOp7A+0kMgabz5jhvv16itY/aMDX7Dk
X-Gm-Gg: AZFdTZeFqccVzDC0pMm6iBLP8D58SBo4QaydqsN84QYePryx4NuLZ1uKjtUC66mo0nB
 sXI93DkKZf40oN7kNufdfw5VtjVytmKhhxgMLJGn3Bl9KZzsKKGtY/hKbTQRwbt1RJaM3DYFXpL
 RlqLUg0IWMPtx/BVyZkuEfPl/YfXx2Rpfd+nlPBPxSZXqVMiSeygHN82mrF+6oyf4FO9lO/CXF0
 jT5Z5YAHlscXcuuE2e/Tq9YuEwuLa4epermg2dUCJGX1xw+K5bVQr7+4Pu1hJa9h2KEznO72UkX
 z8alAmCphfv1t+NDdSXF/JexK5mTgpKaWH9sYC3hEAnurGKjZY/EKRkczdMMD/Clo24skAQcA82
 qOrmTcdidivEKn0crQ5q6DJSN4zZBKCcksb7648R5hPyV22HHqjpl7YtnBZE2qGpK7A76s0IKVO
 dqE8oI16eTvQ38bdLPHtDpkHpdBBF7fyz29xmsVYYhBGT12aQ8hINxc01EUXIvYP6Y04zCLnnaH
 vKQt4SWz7hXu8wt0Mqdqp0vw+Xa+zXfC5NxaEpzHZWaGTWoQk8j2Rg7j5yjUvtj12LohoxjJ1t0
 9/RZvIlCIsuo02m8PYtAdBYhooYjhUr8MZI57THC7Lt8ZVQ10+o=
X-Received: by 2002:a05:651c:1543:b0:3ae:6455:68e2 with SMTP id
 38308e7fff4ca-3c24ebfcc9emr65355851fa.0.1798790189119; 
 Thu, 31 Dec 2026 23:56:29 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:56:27 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org
Subject: [PATCH 2/2] drm/tegra: dpaux: stop probe on runtime resume failure
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.132-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.132-1-liu1298662399@gmail.com>
References: <20270101074555.132-1-liu1298662399@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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

tegra_dpaux_probe() ignores a failed runtime resume before it requests
the IRQ and configures AUX/I2C pads. A clock or reset setup failure can
therefore leave probe accessing a DPAUX controller whose resume did not
complete.

Use pm_runtime_resume_and_get() and return its error. Keep cleanup for
a failed resume separate from paths that acquired a PM reference.

AI helped review and draft the changes. QEMU/KUnit supplied a test clock
failure to resume and probe.

Fixes: 82b81b3ec1a7 ("drm/tegra: dpaux: Implement runtime PM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 DPAUX object and Tegra210 Smaug DTB; QEMU/KUnit test
clock failure through PM core. No Tegra board test.

diff --git a/drivers/gpu/drm/tegra/dpaux.c b/drivers/gpu/drm/tegra/dpaux.c
index 6050850ca9f2..ab6dd510bc35 100644
--- a/drivers/gpu/drm/tegra/dpaux.c
+++ b/drivers/gpu/drm/tegra/dpaux.c
@@ -510,14 +510,16 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dpaux);
 	pm_runtime_enable(&pdev->dev);
-	pm_runtime_get_sync(&pdev->dev);
+	err = pm_runtime_resume_and_get(&pdev->dev);
+	if (err < 0)
+		goto err_pm_disable;
 
 	err = devm_request_irq(dpaux->dev, dpaux->irq, tegra_dpaux_irq, 0,
 			       dev_name(dpaux->dev), dpaux);
 	if (err < 0) {
 		dev_err(dpaux->dev, "failed to request IRQ#%u: %d\n",
 			dpaux->irq, err);
-		goto err_pm_disable;
+		goto err_pm_put;
 	}
 
 	disable_irq(dpaux->irq);
@@ -537,7 +539,7 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 	 */
 	err = tegra_dpaux_pad_config(dpaux, DPAUX_PADCTL_FUNC_I2C);
 	if (err < 0)
-		goto err_pm_disable;
+		goto err_pm_put;
 
 #ifdef CONFIG_GENERIC_PINCONF
 	dpaux->desc.name = dev_name(&pdev->dev);
@@ -551,7 +553,7 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 	if (IS_ERR(dpaux->pinctrl)) {
 		dev_err(&pdev->dev, "failed to register pincontrol\n");
 		err = PTR_ERR(dpaux->pinctrl);
-		goto err_pm_disable;
+		goto err_pm_put;
 	}
 #endif
 	/* enable and clear all interrupts */
@@ -572,8 +574,9 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 
 	return 0;
 
-err_pm_disable:
+err_pm_put:
 	pm_runtime_put_sync(&pdev->dev);
+err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
 	return err;
 }

