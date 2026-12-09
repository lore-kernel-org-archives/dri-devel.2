Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5481B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGb7Q67/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18CB810E450;
	Wed,  9 Dec 2026 04:02:37 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45C3010E6CB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 04:02:29 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-cded3aee68bso269068a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 20:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796788949; x=1797393749; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
 b=JGb7Q67/XF8IvZbH1iA9YsfCFhOpDgc7EztNf35W0yIq0+2Wopm7LEPTAbE8BEsPvP
 n6kHz1FvtbyW3/a2ap7qPZTYHXoporcdLO1wOt9Frqb7S1tj9uKS6ENHBXcoOZxNCJaC
 EtEXu5Nmas9fsa6JkVCIc/TNBpjGTv7SfuCEWupTkhDv3LZEaphcjVg9Lnqg+jNNeG8+
 +CnbJWhHXPJG60rYgcfE7xUDlL4d22pN6KpMX0QqPerecBdsM4+43HOnZniiHvesMax3
 PpJ/dZ0AGQVRL8lVq8V1XcJtqLtRHowMRm4nC8DCH91IPXCrvS1b+eadT0pcT+aaGzZH
 TW2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796788949; x=1797393749;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
 b=mLJ1/IhWu/aZorSWunRXQ9vS55oIhaELvGHPn8Om5vFra/tCu6BKxE9ggXWqa7eXiz
 XKg+fvOuPAZjB7g2iI3MXsgBTZPFgHXUwO5ST3cP3YjPjpBbYVfGcI7SkdSirswMFYgK
 wn37/Woctr7xcB5u2SkRwJdK9mHEKYe3XOWsx96DqqUKX06C39ulA+kXVqpBcYehKOSk
 Z1ZVxnmAJKoKCZoPpv8s/AhiQ16/RriSoonP7Zs4JJp7EZOCJ+pAbYc/9VxWREjYa11A
 a9EiJMTAKQG4TviGSTVkiUk/7XgP7E95L3ZGq+P3hdeBTh02ga6eZHoiX8t+qu1S/7+p
 ZkoA==
X-Forwarded-Encrypted: i=1;
 AL+hErHOc4NYNWZnybtFQ32CS6BNecdXCGB3B9M9wBz9F4m1FduiHEPs80Uap0B3Fb1WobahrPXXtreiWPw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhhHvCTNTge3UtU4ifBjlIkI9BO1rzAC+28AmJtpaV7OExVaxP
 GtOQCUDZf8+Br3N7XalMH5GENuGew19IhMj98HCDaT9vj1cd9Xp0Vohl
X-Gm-Gg: AZFdTZcU4sjwmwtGJZow6KvXKNk0b2eZMTLx1oUc/VnFIoh83PG3vCoMwjyHXpjX+VX
 NlKK4ko5ykspfhrYxbSexfaxx1JcEOBLfQdeR6JrJvXiMi2Km5Kiu237UuL7H8HXVj2TVtUTs90
 i/ieN7wFrxXcis8AYy6Hk0/VgFveY5f/8pYBTeO9ztx4l+DWUAPm4aFYiynr1mrvZFhPEYywZFK
 yRKIXSNcPTiBL7AoStehQd3upwzJU1SQCBxfXBGavTjJAeTK/zB0cLPVP9UvKTrdZQsCbI7tvdo
 tbsmev2oVsLpD8K94P5QqOogqKZ5mQkJk0G7hj+IryXt+u9E+gGSp0Wl4hHVkp0xRjZNrd5/A0a
 E7xkSMGpqpKEdp1ccRwQDV5QJjOYMYeAP+Z5Lk3LoU2CAvjX1/lE8RBIGNaXSw4fuwmGGTYrk9A
 TGx6vc9QvPOmlwmKU/gRPKlYQxz/TOUgdDIykeMYLEmEDA0RVgEgF8z6JPkjNIQb1jzuCIndFq6
 +t1bBz3npT0gAS7TVhTpI6FvPcz98fc77WJqRDWwpZzDH+4FTHOIhCSd0SVHK7wIs99/050p8WD
 R3QcxgaS4KfInmpLKl2o9scWvkRzrRFfWvpgstW7WvL1Rz1TjYNlpx4Q1dOCj85xQq1YaUfoBYf
 6WwSMqLyuBH3nFtwZXkcftdXudu8iYJbdz88WpapQle/upRLaoQnys8mxii3jCrXjiVKZvEjYii
 sWMA==
X-Received: by 2002:a17:90b:5863:b0:3b1:bd6d:fcc2 with SMTP id
 98e67ed59e1d1-3b86f3a7f0fmr1182013a91.40.1796788948623; 
 Tue, 08 Dec 2026 20:02:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884cd9fedsm78063a91.16.2026.12.08.20.02.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 20:02:28 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH 2/2] drm/amdgpu: restore the HD audio function after the S3
 suspend abort reset
Date: Tue,  8 Dec 2026 20:01:58 -0800
Message-ID: <20261209040158.12894-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209040158.12894-1-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an aborted S3 suspend, soc15_common_resume() resets the ASIC after
the PCI core has restored the config space of the GPU's HD audio
function. The reset clears it again: on a Radeon VII the function comes
back with its command register and BAR0 at zero, every register read
returns all ones and HDMI/DP audio stays dead until a reboot:

  snd_hda_intel 0000:0b:00.1: CORB reset timeout#2, CORBRP = 65535

The device link from the audio function to the GPU makes its driver
resume after ours, so restore its saved state after the reset.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index 297cda6fc998..c64570a29b11 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1313,6 +1313,25 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 	return soc15_common_hw_fini(ip_block);
 }
 
+/*
+ * The ASIC reset also resets the HD audio function, after the PCI core
+ * restored its config space for this resume. Its driver resumes after
+ * ours because of the device link to the GPU, so put the state back
+ * before it does.
+ */
+static void soc15_restore_audio_state(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *audio;
+
+	audio = pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
+	if (!audio)
+		return;
+
+	pci_restore_state(audio);
+	pci_dev_put(audio);
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -1324,6 +1343,7 @@ static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else {
+			soc15_restore_audio_state(adev);
 			/*
 			 * amdgpu_device_resume() decided whether to post the
 			 * card before this reset, and the card had kept power,
-- 
2.56.1

