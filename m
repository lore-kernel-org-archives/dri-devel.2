Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B6B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcYwfL7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 675FC10EAC3;
	Sun, 27 Dec 2026 17:54:08 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0846B10E00E
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:54:53 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38d387cb0a3so1060621eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798376093; x=1798980893; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
 b=mcYwfL7VcBTjOxglFTex4J2PrRdYKdC6JsmfLIlkxV4OVsjYfH3lg+DTdG/PoJiKUQ
 Nc6uTEP+qTSiMgBrebve/3UWmvxh0uqNaguzB8N2Vi39INbJ+4TmbhYBBk8qFE1TzWC6
 tv50xJiVQa+zOVVMUo1q3EVCQnN9wAZ2Jj4MNVn57Id6pzuHnJKvXKP3MRW5hghmVeQi
 bXbZ4cU0WXR0DVymJFKGueF7Hu06pWRvKDVUUq9PC2YjymdfHIB1Vgzqssr9VVP5EQdk
 qX5tHxW3EshkDH8D0E7P6lgcAGzybwlu7QUpimNmwcrinScgPewTnGrZ+pKlUp6hLzYG
 2oKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798376093; x=1798980893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
 b=aZurKEPr7eAOTO0h63vZ3wHJXC++PM2JD95lEx9P6t8SNbC2y+031WXmqO54IS6APo
 8gINDwt1Lu672g+ahxwgsz8ZesgdHAJZc7vcz43/xSY6hAmAHkhbe/5lOzN7DNlnthfO
 vl1W3kGWhYfKAQi6VhwaxI97Mtu+w36R8Rvk2WfePyE5oVhs9RRQX/XmyBlULnnnh9pM
 VsysrkyjNQS6SiDJQvR/NljLyZeqiGzoSK5N7KY/BvPiCJkEYAFHlofl2uIvJe++suJG
 8+nzsHcPVTc5yVzw4NFh1MYJMA2NYl+zDc2fo1S2FBjv6YrnwIjiBnCCmItfJHp06wW/
 nC5w==
X-Forwarded-Encrypted: i=1;
 AL+hErHDmTnWJcG4skhn0ZM7asc3feWmkUtgLpcgVK1hDV63Rej2kDY/9JtCCbbw/4gEJA4t5h0stvLcb+0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFYQ2s/LDCCWQNNIrkRrDIeo7d58e+E0U+1//ZoUhEuXlDTJBTw
 XXI2o22fd9QS5WylDA+Rca+rFcLiJmuMSS1H+/j3lrE5h9gdysBZgalg
X-Gm-Gg: AZFdTZcFEufbsCM+Q7VKv+tNkYsBETCmIx6vAntdI8Cd5dv2kX2F904wIEqzs6ozGLe
 Yk0+M0BwgReKRiGir1M5ctTumuQHGkxAl29oKDpBKSvh3OhJCUQsZpNoQOFyQh7P31g2d9tG4tG
 tBmINL3ws4vI887uMwXiIun8U8OU3QF3/WgETdeJQy1ZwvkcqJOqvdBHPdg3etJeeQXiQGubFSb
 zlbWruUdh+siXlVcLexk7xld5gXpBN0mHK9M9/Sd1NngyGtQUdpJhcUrJ66sCXGQWtC/epQv6wB
 oysYEp2oxvzDizBYYpSNyDZBlOZNNrmc3DMhMdPV0YwWloN3tuYFhK7FE01Y1b7P9hUZo0EjfSF
 wdmIYgqUidoueWcN6ft/rEh9yDxyMr++kwBqWYLKqU93+35ycr7kiT0wKGWPMCQzXEpi2RHUEP/
 UopUiXUmexovJouj0R4MCAA90gBI+fSjRoqu2SeEOH4Y4dN4kJXkBu4N1YdSsL9jZPcU2jqk8op
 wt+Zgna2iyZucFmrNHO/W12das7FQax6aIkFc1A6Dh5FNxYpgG3ebHjhK2HJ3aqZltXW8RV6VCF
 t20ErD9XwTzTXFE8bsDIMbvtkna148jaM3yzwKNHuHp5d8J3Plr7xVIs8FXXz2WhteKrvENQscN
 /LwiYsUmtPg47pY81b0ivp4bsY7Ouf97UTrzLwer7oM6YxL0QItGLpG6oF4eCBjrA7ZQmWd8Gg7
 ZFhMXTPjg+mw==
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id
 5a478bee46e88-38b278ae184mr26821092eec.4.1798376093100; 
 Sun, 27 Dec 2026 04:54:53 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:54:52 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Douglas Anderson <dianders@chromium.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:30 +0530
Message-ID: <20261227125433.396-3-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HP OmniBook 5 16 keeps its EFI variables behind the UEFI secure
application, as the other Snapdragon X laptops do. Add it to the
QSEECOM allowlist so that efivarfs works.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b..1be4b6b829f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2240,6 +2240,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "hp,elitebook-6-g1q" },
 	{ .compatible = "hp,elitebook-ultra-g1q" },
 	{ .compatible = "hp,elitebook-x-g2q" },
+	{ .compatible = "hp,omnibook-5-16-bf1xxx" },
 	{ .compatible = "hp,omnibook-ultra-kg0xxx" },
 	{ .compatible = "hp,omnibook-x14" },
 	{ .compatible = "huawei,gaokun3" },
-- 
2.53.0

