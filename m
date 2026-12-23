Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD82606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYCOYJBG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B775510E963;
	Wed, 23 Dec 2026 02:29:35 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32D4C10E963
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:29:29 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1397a4855beso41131c88.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797992968; x=1798597768; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AZL+Mlod/M3LCyVrLlkCFKP3IRdhS+RCLuzibCM8leY=;
 b=rYCOYJBGd4c2N/kBvpu5uIxrvjnbY9LebYR7INcbhcf7G5hf03/7MqiDF6KsBnias8
 gNkwwedexaRfQ7U2yBsltdaxUwVEtQs/Uzj6QT9D3haTuNp7LkPwMj1+eKywNsXJra9I
 6mAxpTDsml48Dhhm3mRPMXD8Yj+jV4owOylH6o2hBMm+kgjJBQiLcfokUjrqcbLJKIus
 cBHcWvYxufAGkxYGo1uMfqasEDH5S6m1KIDeZ61Us9edr2dqyhXlwdr7f4gGvbjKqlbb
 bsAW75OekbEELpSOGgsWK2JyYnbRdumJdkmRGqO6tbdV/PifyxsW7aK+zhzw09YfvXpf
 JHfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797992968; x=1798597768;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AZL+Mlod/M3LCyVrLlkCFKP3IRdhS+RCLuzibCM8leY=;
 b=QIjO1LI9ZFx7s1im18d9x/JdhNBrg282sGL3+7isfoIoH0RzyF4G8MuW7MI+ywuiAK
 1WykFd0FvNouYrL7ZXqT2WOYYMfGQ5lJmsum2esYnkX7Pth97KmPHUjvQIcWorcBcq6+
 ileziwy63gBSLPYHg6e+4UxCDHMxsDr8jVcjhgVAc2dXlFuu3wtqxZCZZ60Wk9rVescP
 zkZ6J8JEoY+9h6h+XtLdPEMTC9UPZPeTmwmDrUGDGFdsQYQLnvJneEG7D43MaLqXNCyD
 Q/+X3HNA48xhBpJ/zG7FNAwTia/iKBLsaBX0dTMcJgUOzMFt11oqhfmDjEh93eNuXL4C
 xLfw==
X-Forwarded-Encrypted: i=1;
 AL+hErEqm3sMT6MjGk1G8Llmw1Zo9+RaBZiztFPc7SMVoHrSkVyDo8KF2EG0IwjT43yZqD98moAl6XvD5ZU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcSNJG7zVSEvS1vTMTkbkgKdDkkpZeM1JtGBNBCCTOHa8sYjj9
 aCWekcGFNo7y9WJDCZJ1RjFpWac7lIcpHHxCNkXRp+DhwXSgzIoj+Yqn
X-Gm-Gg: AZFdTZd3I3clj1eRQe0QLaYTYTrScfbkK+dYcfzQKsgxhicIOYGfveR/iGe7UXCewha
 Pe9M+jHXl5+7Vkv5USwncFHoJcs78G1XtIVXoVeyNmqpSCfGqCGUdhXuhBY3omrQO5ncR2lWlbg
 PO6y8wTDsfHKlbzrtY/zXm14GPhWPd6HXKoxXjD0OYKyP+1A9ptWfkHg5wH6dsyM/MYFsFVUDxY
 1pkliZeH7Yl7dlGpMDebe+YpH5BS+f7j6hitWAt6WCc+pA5cQIMmbpFC1GW/xFDkm2j1WAkTHdE
 KEyrtN5eURlSErh3U7RNkhArejL3oE1IJ8XR9h7DgZgSYoWkgKoDkHusnTfGzkAU5Jj8hHm2eYD
 9H4mfY93BNVvVXv8Glg1LjlqpotETxXh8tmJ+eHxIrvBqCJ+Ib6HI19CWhNb0KdkooytEtD6ECV
 0fiAJ961P+AmsfjvCoF5N3fMqhSm4r+2D3tJD9L0oXxbxzXnXMOVuZD7UKWjDBCJwNNpQ9rx/Jl
 GgXJTfs0gnuhuW8gskNbRJsjZI+NaPxKac/m3/FrcuQDa9UK3e1AXOvbx7BY+1GI7CNsg4rpyxo
 GbttPwpSGfZVu260RIJ7Xb/QbNN6pAiBUaJIfBCrcUxX4A==
X-Received: by 2002:a05:701a:6991:10b0:1c4:52cd:f659 with SMTP id
 a92af1059eb24-1c9b8c27386mr4910427c88.1.1797992968221; 
 Tue, 22 Dec 2026 18:29:28 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm41259513c88.8.2026.12.22.18.29.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 18:29:27 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Lizhi Hou <lizhi.hou@amd.com>, Min Ma <mamin506@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/amdxdna: Validate element_size in
 amdxdna_drm_get_bo_usage()
Date: Wed, 23 Dec 2026 10:29:19 +0800
Message-ID: <20261223022919.2928943-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdxdna_drm_get_bo_usage() copies min(args->element_size, sizeof(tmp))
bytes from userspace into an uninitialized stack variable tmp and then
reads tmp.pid. Because amdxdna_drm_get_array_ioctl() only rejects
args->element_size == 0, passing an element_size smaller than
sizeof(tmp.pid) leaves the remaining bytes of tmp.pid uninitialized.

Zero-initialize tmp and reject args->element_size < sizeof(tmp.pid)
with -EINVAL.

Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v1 -> v2:
- Drop Fixes and Cc: stable tags and drop the leak claim per Lizhi Hou's
  review.

v1: https://lore.kernel.org/dri-devel/20261212065048.366739-1-wirsbf@gmail.com/

Compile-tested drivers/accel/amdxdna/amdxdna_gem.o (x86_64 gcc, W=1);
not tested on AMD XDNA hardware.

 drivers/accel/amdxdna/amdxdna_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index 3de8e1b55..112aabfe6 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -1603,11 +1603,11 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
 	char __user *buf = u64_to_user_ptr(args->buffer);
 	struct amdxdna_dev *xdna = to_xdna_dev(dev);
 	struct amdxdna_client *tmp_client;
-	struct amdxdna_drm_bo_usage tmp;
+	struct amdxdna_drm_bo_usage tmp = {};
 
 	drm_WARN_ON(dev, !mutex_is_locked(&xdna->dev_lock));
 
-	if (args->num_element != 1)
+	if (args->num_element != 1 || args->element_size < sizeof(tmp.pid))
 		return -EINVAL;
 
 	if (copy_from_user(&tmp, buf, min_sz))

base-commit: a1759ac578acbc52d6ad1513bb5caee47387b114
-- 
2.56.1
