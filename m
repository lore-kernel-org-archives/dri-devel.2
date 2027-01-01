Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B801606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fgygt8IR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECDF210EAB9;
	Sat,  2 Jan 2027 10:50:08 +0000 (UTC)
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com
 [209.85.167.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3F9810E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:56:18 +0000 (UTC)
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5c773bbcfa3so723778e87.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790176; x=1799394976; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fbyTAsV5+oGs1zXeo8twlI52JEihtrJ4+fgAUd5hCJg=;
 b=Fgygt8IROf/0927UVbOnASE0qUP7gB/UXYuaHyN7Rr/0JgG4dLHhcgy0nAtBgI+KKB
 JtLa143bdjj3/8rDmlS87+CHahpdz4bal0W13xqJcHCVqOQAdpJn8JNuH0/5XaNF3Oys
 BJ1uMuc8tW3GWvhD2bG3T/6lXg4jPD5OisGaoBa7ZOWsaK/K944/+UDu18982CMyakIX
 Nz4SGTi853eXCHCSlCYqeuzWqrjLvFaGKzs7iYC55v0xnKnCxWUKyeLFIt4qPx2ByPU3
 rU5HjN6ncEEIuH2dKUkD+uu69j98yNkasTvk0CdNmMM4r/YiDylsfc/55kEa/kXin1TD
 55lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790176; x=1799394976;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fbyTAsV5+oGs1zXeo8twlI52JEihtrJ4+fgAUd5hCJg=;
 b=sjwe9lIwWWnLtEkNDmrswPc3s6GiaTOtXe3gbQjj+gwQfCoOVBsLLXT7xkxT/9mYuq
 FllT28Ilh2wsxgOOoNqTpvV5BqgKSiUDm8bxbICNfJL0e9KN4zHqMQ7vZBy/vYnBeetq
 /Oyv5v/myw7SIfhScWKaYnrzDzHxaaAlI+5zYRf1LQr3AjXXUDmMI0hHyfYXj7j0dtgT
 y6ymTFKrG0RpWyQqYCeAxudk+O6mh0jofqccyQA/zOntqGl90NmyOWPRmp7zyfqjiO9u
 1htb1ZggqvSABeDTis59qv+Md8gubv0vS/Av2u8WyZaymZHUPedI9HfuzgRvcvZBprk3
 r9QA==
X-Forwarded-Encrypted: i=1;
 AL+hErHmkVq/zshVPuUxrjvk8G4+9GD2+lizho3WBwReZi6jV8jcDDXrvWSSk9F4c+6HJCb2QoOSl/QYmgw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHo+1f1EXXBorD2jB5eEOnnds4JJjAdNg7riBokMH9el7RN0mVz
 MNqx01G9KW/lZwNPbmdP2wDHhwJSqlZGdzna/aCAruBDnSS3x8ygRNHq
X-Gm-Gg: AZFdTZeSnCtJF75hWiH9IpDq2ZT+pgHR2lCm/CVb256Z2d4VEFENSBPzO201RXOFIys
 bdRpd9E12op7MF/KycFs3YRibVPIsog2Vc6OVVUdv8TZzfUPUM6Iojb56zRyiuuaQb2frN5hrVU
 YMfkrF4RNSY34SXm3s4Hgi27Q4ZRk/+BIj69JgNOl8lOdWmYmMrzUlACE4taoETRRMOIb1LZYlM
 /WopGunszGufXEI3lkGmjVKemwZCLb8gizX68sb0qdNmaR4nhOJz/JjMWDn6Y/9y+FH3tbRn+fC
 TWdr4oGFTEVtUvZAL1szFo0IeotpMeYOLHdcV2P3bawczyACf/Y2ui7aKgiV4yPpGvL6dN78N+D
 NdemrVccBcDTLgy6MQ1ROz8haF7mbR8uOv51AxdQ6tK7Yt62BsTdaU2GE1jBIKFGAccFasfyzRm
 9eeKLQUsIhQHkB+azthFz1wP4CM8eE1TsMLoc+9Eb4fPb2XCZ2w1u6FBOBdIcDuKUoXBRd1JR6P
 hcq44gQW0FTkHXtGWhhUrDBkUlkH4GuhNTf0piITvPAsxIl0SJcs1flrAgNPlSS7h2Hw9bteNts
 15FUzrLog5+n6lWq39zFk4oVRDPbCsoiOjQAg80GFEO31J7f3NA=
X-Received: by 2002:a05:6512:39d1:b0:5c5:c74d:5d37 with SMTP id
 2adb3069b0e04-5c5c74d5dadmr4647321e87.62.1798790176389; 
 Thu, 31 Dec 2026 23:56:16 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:56:15 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org
Subject: [PATCH 1/2] drm/tegra: dpaux: publish AUX after bus population
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.132-2-liu1298662399@gmail.com>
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

tegra_dpaux_probe() links the DPAUX object before populating its AUX
bus. If population fails, probe leaves the entry linked; managed
cleanup then frees the object. A later drm_dp_aux_find_by_of_node()
can traverse the stale entry.

The lookup returns an AUX pointer without keeping the DPAUX allocation
alive. Publishing it during population also lets another probe obtain
the pointer before DPAUX probe has succeeded.

Add the entry only after AUX population succeeds. Failed probes never
publish the object; successful probes retain the existing remove path.

AI helped review and draft the changes. QEMU/KUnit injected
AUX-population failure and success, and checked lookup visibility during
and after population.

Fixes: 8913e1aea4b3 ("drm/tegra: dpaux: Populate AUX bus")
Cc: stable@vger.kernel.org
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 DPAUX object and Tegra124 Nyan Big DTB; QEMU/KUnit
checked failure and success with injected population results. No Tegra
board test or live concurrent probe was performed.

diff --git a/drivers/gpu/drm/tegra/dpaux.c b/drivers/gpu/drm/tegra/dpaux.c
index a61d153312f9..6050850ca9f2 100644
--- a/drivers/gpu/drm/tegra/dpaux.c
+++ b/drivers/gpu/drm/tegra/dpaux.c
@@ -560,16 +560,16 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 	tegra_dpaux_writel(dpaux, value, DPAUX_INTR_EN_AUX);
 	tegra_dpaux_writel(dpaux, value, DPAUX_INTR_AUX);
 
-	mutex_lock(&dpaux_lock);
-	list_add_tail(&dpaux->list, &dpaux_list);
-	mutex_unlock(&dpaux_lock);
-
 	err = devm_of_dp_aux_populate_ep_devices(&dpaux->aux);
 	if (err < 0) {
 		dev_err(dpaux->dev, "failed to populate AUX bus: %d\n", err);
 		goto err_pm_disable;
 	}
 
+	mutex_lock(&dpaux_lock);
+	list_add_tail(&dpaux->list, &dpaux_list);
+	mutex_unlock(&dpaux_lock);
+
 	return 0;
 
 err_pm_disable:

